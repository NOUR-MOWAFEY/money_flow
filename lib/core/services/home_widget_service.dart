import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/home_widget/home_widget_icon_renderer.dart';
import 'package:money_flow/core/services/home_widget/home_widget_models.dart';
import 'package:money_flow/core/services/home_widget/home_widget_snapshot_builder.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/pinned_categories_resolver.dart';
import 'package:money_flow/features/settings/data/services/reminder_schedule_helper.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

export 'package:money_flow/core/services/home_widget/home_widget_models.dart';

/// Coordinates data sync, quick-add queue draining, and launch routing for home screen widgets.
class HomeWidgetService {
  HomeWidgetService._();

  static final HomeWidgetService instance = HomeWidgetService._();

  static const MethodChannel _channel = MethodChannel(
    'com.money_flow.money_flow/home_widget',
  );

  final StreamController<WidgetLaunchRequest> _launchController =
      StreamController<WidgetLaunchRequest>.broadcast();

  final List<StreamSubscription<dynamic>> _subscriptions = [];
  Timer? _syncDebounce;
  bool _isInitialized = false;
  Future<int>? _activeDrain;
  WidgetLaunchRequest? _pendingLaunchRequest;

  Stream<WidgetLaunchRequest> get onLaunchAddTransaction =>
      _launchController.stream;

  bool get isSupportedPlatform =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.android;

  /// Initializes watchers, drains offline widget transactions, and pushes fresh widget state.
  Future<void> init() async {
    if (_isInitialized) return;
    _isInitialized = true;

    _attachHiveWatchers();
    if (!isSupportedPlatform) return;

    _channel.setMethodCallHandler(_handlePlatformCall);
    await drainPendingTransactions();
    await _loadInitialLaunchRequest();
    await syncWidgets();
  }

  WidgetLaunchRequest? consumePendingLaunchRequest() {
    final request = _pendingLaunchRequest;
    _pendingLaunchRequest = null;
    return request;
  }

  /// Drains transactions created natively from the Quick Add home widget into Hive.
  Future<int> drainPendingTransactions() {
    if (!isSupportedPlatform) return Future.value(0);
    final ongoing = _activeDrain;
    if (ongoing != null) return ongoing;

    final drain = _drainInternal().whenComplete(() => _activeDrain = null);
    _activeDrain = drain;
    return drain;
  }

  /// Pushes current balance, monthly stats, pinned categories, and widget settings to native storage.
  Future<void> syncWidgets() async {
    if (!isSupportedPlatform) return;

    try {
      final snapshot = computeSnapshot(HiveService.instance);
      final iconPaths = await HomeWidgetIconRenderer.renderCategoryIcons(
        snapshot.quickCategories
            .take(PinnedCategoriesResolver.maxQuickCategories)
            .toList(),
        isDark: snapshot.isDark,
        fallbackIconColor: Color(snapshot.textColorValue),
      );
      await _channel.invokeMethod<void>(
        'syncWidgetData',
        snapshot.toPayload(iconPaths: iconPaths),
      );
    } on MissingPluginException {
      // Ignored in tests / unsupported targets.
    } catch (_) {
      // Never crash main UI if widget broadcast fails.
    }
  }

  /// Requests the Android launcher (API 26+) to pin the Quick Add home screen widget.
  Future<bool> requestPinWidget() async {
    if (!isSupportedPlatform) return false;
    try {
      await syncWidgets();
      final result = await _channel.invokeMethod<bool>('requestPinWidget');
      return result ?? false;
    } on MissingPluginException {
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Builds a pure serializable payload from Hive state (also useful for unit testing).
  Map<String, dynamic> buildSyncPayload(HiveService hive) {
    return computeSnapshot(hive).toPayload();
  }

  /// Computes a unified [HomeWidgetSnapshot] from Hive for native sync and live UI previews.
  HomeWidgetSnapshot computeSnapshot(HiveService hive) {
    return HomeWidgetSnapshotBuilder.build(hive);
  }

  Future<void> _loadInitialLaunchRequest() async {
    try {
      final initial = await _channel.invokeMapMethod<dynamic, dynamic>(
        'getInitialLaunchAction',
      );
      final request = WidgetLaunchRequest.fromMap(initial);
      if (request != null) {
        _pendingLaunchRequest = request;
      }
    } on MissingPluginException {
      // Ignored on platforms/tests without native registration.
    } catch (_) {
      // Non-fatal: app should still launch normally.
    }
  }

  Future<dynamic> _handlePlatformCall(MethodCall call) async {
    if (call.method == 'onLaunchAction') {
      final request = WidgetLaunchRequest.fromMap(
        call.arguments as Map<dynamic, dynamic>?,
      );
      if (request != null) {
        _pendingLaunchRequest = request;
        _launchController.add(request);
      }
    }
  }

  Future<int> _drainInternal() async {
    try {
      final rawList = await _channel.invokeListMethod<dynamic>(
        'consumePendingTransactions',
      );
      if (rawList == null || rawList.isEmpty) return 0;

      final hive = HiveService.instance;
      final existingIds = hive
          .getTransactionsUnsorted()
          .map((t) => t.id)
          .toSet();

      var addedCount = 0;
      DateTime? latestTodayLog;
      final now = DateTime.now();

      for (final item in rawList) {
        if (item is! Map) continue;
        final title = (item['title'] as String?)?.trim() ?? '';
        final amount = (item['amount'] as num?)?.toDouble() ?? 0.0;
        final isExpense = (item['isExpense'] as bool?) ?? true;
        final id = (item['id'] as String?)?.trim();
        final dateIso = item['dateIso'] as String?;

        if (title.isEmpty || amount <= 0) continue;
        if (id != null && id.isNotEmpty && existingIds.contains(id)) continue;

        final parsedDate = dateIso != null
            ? DateTime.tryParse(dateIso) ?? now
            : now;

        final tx = TransactionModel(
          title: title,
          amount: amount,
          date: parsedDate,
          isExpense: isExpense,
          id: id != null && id.isNotEmpty ? id : null,
        );
        await hive.addTransaction(tx);
        existingIds.add(tx.id);
        addedCount += 1;

        if (ReminderScheduleHelper.isSameCalendarDay(parsedDate, now)) {
          latestTodayLog = now;
        }
      }

      if (latestTodayLog != null) {
        await _updateReminderLogTimestamp(hive, latestTodayLog);
      }

      if (addedCount > 0) {
        await syncWidgets();
      }
      return addedCount;
    } on MissingPluginException {
      return 0;
    } catch (_) {
      return 0;
    }
  }

  Future<void> _updateReminderLogTimestamp(
    HiveService hive,
    DateTime loggedAt,
  ) async {
    await hive.userStorage.saveLastTransactionLoggedAt(loggedAt);
    final reminderSettings = hive.userStorage.getReminderSettings();
    if (reminderSettings.isEnabled &&
        reminderSettings.pauseMode != ReminderPauseMode.off) {
      unawaited(
        NotificationService.instance.syncSchedule(
          reminderSettings,
          lastLoggedAt: loggedAt,
        ),
      );
    }
  }

  void _attachHiveWatchers() {
    final hive = HiveService.instance;
    void scheduleSync(dynamic _) {
      _syncDebounce?.cancel();
      _syncDebounce = Timer(const Duration(milliseconds: 80), () {
        unawaited(syncWidgets());
      });
    }

    _subscriptions.addAll([
      hive.watchTransactions().listen(scheduleSync),
      hive.watchCategories().listen(scheduleSync),
      HiveService.watchUserModel().listen(scheduleSync),
      hive.pinnedCategoriesStorage.watchMode().listen(scheduleSync),
      hive.pinnedCategoriesStorage.watchPinnedRefs().listen(scheduleSync),
      hive.userStorage.watchThemePrimaryColor().listen(scheduleSync),
      hive.userStorage.watchThemeStyle().listen(scheduleSync),
      hive.userStorage.watchHomeWidgetSettings().listen(scheduleSync),
      hive.userStorage.watchAppLanguage().listen(scheduleSync),
    ]);
  }
}
