import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/features/settings/data/models/app_language.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/models/user_model.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';

/// Storage service dedicated to user profile and onboarding settings.
class UserStorageService {
  const UserStorageService();

  static const String boxName = 'user';
  static const String _userModelKey = 'userModel';

  Box get _box => Hive.box(boxName);

  /// Convenience getter for current user.
  UserModel? get currentUser => getUserModel();

  /// Returns true if user hasn't completed onboarding yet.
  bool get isFirstTime => getUserModel()?.isFirstTime ?? true;

  /// Sets the onboarding completion flag.
  Future<void> setIsFirstTime(bool value) async {
    final user = getUserModel();
    if (user != null) {
      user.isFirstTime = value;
      await user.save();
    } else {
      await saveUserModel(UserModel(name: 'User', isFirstTime: value));
    }
  }

  /// Marks onboarding as completed.
  Future<void> setNotFirstTime() async {
    await setIsFirstTime(false);
  }

  /// Persists [UserModel] in Hive.
  Future<void> saveUserModel(UserModel user) async {
    await _box.put(_userModelKey, user);
  }

  /// Returns the current [UserModel], or null if not yet created.
  UserModel? getUserModel() {
    return _box.get(_userModelKey) as UserModel?;
  }

  /// Updates specific fields on the current [UserModel].
  Future<void> updateUserModel({
    String? name,
    String? imagePath,
    String? defaultCurrency,
    bool? isFirstTime,
  }) async {
    final existing = getUserModel();
    if (existing == null) return;
    final updated = existing.copyWith(
      name: name,
      imagePath: imagePath,
      defaultCurrency: defaultCurrency,
      isFirstTime: isFirstTime,
    );
    await saveUserModel(updated);
  }

  /// Real-time stream of user profile changes.
  Stream<BoxEvent> watchUserModel() => _box.watch(key: _userModelKey);

  /// Deletes the current [UserModel].
  Future<void> deleteUserModel() async {
    await _box.delete(_userModelKey);
  }

  static const String _balanceHiddenKey = 'isBalanceHidden';

  /// Returns true if the user chose to hide their balance.
  bool get isBalanceHidden => (_box.get(_balanceHiddenKey) as bool?) ?? false;

  /// Persists balance hidden preference.
  Future<void> setBalanceHidden(bool hidden) async {
    await _box.put(_balanceHiddenKey, hidden);
  }

  /// Real-time stream of balance hidden preference changes.
  Stream<BoxEvent> watchBalanceHidden() => _box.watch(key: _balanceHiddenKey);

  static const String _autoShowKeyboardKey = 'autoShowKeyboardInAddTransaction';

  /// Returns true if Add Transaction should automatically focus the amount field.
  bool get isAutoShowKeyboardEnabled =>
      (_box.get(_autoShowKeyboardKey) as bool?) ?? true;

  /// Persists the auto-show keyboard preference for Add Transaction.
  Future<void> setAutoShowKeyboardEnabled(bool enabled) async {
    await _box.put(_autoShowKeyboardKey, enabled);
  }

  /// Real-time stream of auto-show keyboard preference changes.
  Stream<BoxEvent> watchAutoShowKeyboard() =>
      _box.watch(key: _autoShowKeyboardKey);

  static const String _themePrimaryColorKey = 'themePrimaryColor';
  static const String _themeStyleKey = 'themeStyle';

  /// Returns the persisted primary color ARGB value, or null if using default.
  int? get themePrimaryColorValue {
    if (!Hive.isBoxOpen(boxName)) return null;
    return _box.get(_themePrimaryColorKey) as int?;
  }

  /// Persists the chosen primary color ARGB value.
  Future<void> setThemePrimaryColorValue(int colorValue) async {
    await _box.put(_themePrimaryColorKey, colorValue);
  }

  /// Clears the persisted primary color so the app falls back to default.
  Future<void> resetThemePrimaryColor() async {
    await _box.delete(_themePrimaryColorKey);
  }

  /// Real-time stream of theme primary color changes.
  Stream<BoxEvent> watchThemePrimaryColor() =>
      _box.watch(key: _themePrimaryColorKey);

  /// Returns the persisted appearance style, defaulting to [AppThemeStyle.dark].
  AppThemeStyle get themeStyle {
    if (!Hive.isBoxOpen(boxName)) return AppThemeStyle.dark;
    return AppThemeStyle.fromStorage(_box.get(_themeStyleKey) as String?);
  }

  /// Persists the chosen appearance style.
  Future<void> setThemeStyle(AppThemeStyle style) async {
    await _box.put(_themeStyleKey, style.id);
  }

  /// Clears the persisted appearance style so the app falls back to default dark.
  Future<void> resetThemeStyle() async {
    await _box.delete(_themeStyleKey);
  }

  /// Real-time stream of theme style changes.
  Stream<BoxEvent> watchThemeStyle() => _box.watch(key: _themeStyleKey);

  static const String _reminderEnabledKey = 'reminderEnabled';
  static const String _reminderModeKey = 'reminderMode';
  static const String _reminderAutoCountKey = 'reminderAutoCount';
  static const String _reminderManualTimesKey = 'reminderManualTimes';
  static const String _reminderPauseModeKey = 'reminderPauseMode';
  static const String _lastTransactionLoggedAtKey = 'lastTransactionLoggedAt';

  ReminderSettings getReminderSettings() {
    if (!Hive.isBoxOpen(boxName)) return const ReminderSettings();

    final isEnabled = (_box.get(_reminderEnabledKey) as bool?) ?? false;
    final modeName = _box.get(_reminderModeKey) as String?;
    final mode = ReminderMode.values.firstWhere(
      (m) => m.name == modeName,
      orElse: () => ReminderMode.auto,
    );
    final rawAutoCount = (_box.get(_reminderAutoCountKey) as int?) ?? 3;
    final autoCount = rawAutoCount.clamp(
      ReminderSettings.minCount,
      ReminderSettings.maxCount,
    );

    final rawTimes = _box.get(_reminderManualTimesKey) as List?;
    final parsedTimes = rawTimes
            ?.whereType<String>()
            .map(ReminderTime.tryParse)
            .whereType<ReminderTime>()
            .toList() ??
        <ReminderTime>[];
    final manualTimes = parsedTimes.isEmpty
        ? const [ReminderTime(hour: 21, minute: 0)]
        : (parsedTimes..sort());

    final pauseModeName = _box.get(_reminderPauseModeKey) as String?;
    final pauseMode = ReminderPauseMode.values.firstWhere(
      (m) => m.name == pauseModeName,
      orElse: () => ReminderPauseMode.off,
    );

    return ReminderSettings(
      isEnabled: isEnabled,
      mode: mode,
      autoCount: autoCount,
      manualTimes: manualTimes.take(ReminderSettings.maxCount).toList(),
      pauseMode: pauseMode,
    );
  }

  Future<void> saveReminderSettings(ReminderSettings settings) async {
    await Future.wait([
      _box.put(_reminderEnabledKey, settings.isEnabled),
      _box.put(_reminderModeKey, settings.mode.name),
      _box.put(
        _reminderAutoCountKey,
        settings.autoCount.clamp(
          ReminderSettings.minCount,
          ReminderSettings.maxCount,
        ),
      ),
      _box.put(
        _reminderManualTimesKey,
        settings.manualTimes
            .take(ReminderSettings.maxCount)
            .map((t) => t.toStorageString())
            .toList(),
      ),
      _box.put(_reminderPauseModeKey, settings.pauseMode.name),
    ]);
  }

  DateTime? getLastTransactionLoggedAt() {
    if (!Hive.isBoxOpen(boxName)) return null;
    final millis = _box.get(_lastTransactionLoggedAtKey) as int?;
    return millis == null
        ? null
        : DateTime.fromMillisecondsSinceEpoch(millis);
  }

  Future<void> saveLastTransactionLoggedAt(DateTime timestamp) async {
    await _box.put(_lastTransactionLoggedAtKey, timestamp.millisecondsSinceEpoch);
  }

  static const Set<String> _reminderKeys = {
    _reminderEnabledKey,
    _reminderModeKey,
    _reminderAutoCountKey,
    _reminderManualTimesKey,
    _reminderPauseModeKey,
  };

  Stream<BoxEvent> watchReminderSettings() =>
      _box.watch().where((event) => _reminderKeys.contains(event.key));

  static const String _widgetQuickAmountsKey = 'homeWidgetQuickAmounts';
  static const String _widgetAmountModeKey = 'homeWidgetAmountMode';

  /// Reads persisted home screen widget customization settings.
  HomeWidgetSettings getHomeWidgetSettings() {
    if (!Hive.isBoxOpen(boxName)) return const HomeWidgetSettings();

    final rawAmounts = _box.get(_widgetQuickAmountsKey) as List?;
    final parsedAmounts = <double>[];
    if (rawAmounts != null) {
      for (final item in rawAmounts) {
        if (item is num && item.toDouble() > 0) {
          parsedAmounts.add(item.toDouble());
        }
      }
    }

    final normalized = List<double>.generate(
      HomeWidgetSettings.quickAmountsCount,
      (index) => index < parsedAmounts.length
          ? parsedAmounts[index]
          : HomeWidgetSettings.defaultQuickAmounts[index],
    );

    final modeName = _box.get(_widgetAmountModeKey) as String?;
    final amountMode = HomeWidgetAmountMode.values.firstWhere(
      (mode) => mode.name == modeName,
      orElse: () => HomeWidgetAmountMode.additive,
    );

    return HomeWidgetSettings(
      quickAmounts: normalized,
      amountMode: amountMode,
    );
  }

  /// Persists home screen widget customization settings.
  Future<void> saveHomeWidgetSettings(HomeWidgetSettings settings) async {
    await _box.putAll(<String, dynamic>{
      _widgetQuickAmountsKey: settings.normalizedAmounts,
      _widgetAmountModeKey: settings.amountMode.name,
    });
  }

  static const Set<String> _homeWidgetKeys = {
    _widgetQuickAmountsKey,
    _widgetAmountModeKey,
  };

  /// Stream emitting whenever home screen widget customization changes.
  Stream<BoxEvent> watchHomeWidgetSettings() =>
      _box.watch().where((event) => _homeWidgetKeys.contains(event.key));

  /// Clears home screen widget customization back to defaults.
  Future<void> resetHomeWidgetSettings() async {
    await _box.deleteAll(_homeWidgetKeys);
  }

  /// Clears daily reminder settings and last-logged timestamp back to defaults.
  Future<void> resetReminderSettings() async {
    await _box.deleteAll([
      ..._reminderKeys,
      _lastTransactionLoggedAtKey,
    ]);
  }

  static const String _appLanguageKey = 'appLanguage';

  /// Returns the persisted language preference, defaulting to [AppLanguage.system].
  AppLanguage get appLanguage {
    if (!Hive.isBoxOpen(boxName)) return AppLanguage.system;
    return AppLanguage.fromStorage(_box.get(_appLanguageKey) as String?);
  }

  /// Persists the selected application language preference.
  Future<void> setAppLanguage(AppLanguage language) async {
    await _box.put(_appLanguageKey, language.storageCode);
  }

  /// Clears the persisted language preference back to system default.
  Future<void> resetAppLanguage() async {
    await _box.delete(_appLanguageKey);
  }

  /// Real-time stream of language preference changes.
  Stream<BoxEvent> watchAppLanguage() => _box.watch(key: _appLanguageKey);
}
