import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/constants/app_theme.dart';
import 'package:money_flow/core/navigation/add_transaction_launch_listener.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/home_widget_service.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/features/home/view_models/balance_visibility_cubit/balance_visibility_cubit.dart';
import 'package:money_flow/features/security/data/services/app_lock_settings_service.dart';
import 'package:money_flow/features/security/data/services/biometric_service.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';
import 'package:money_flow/features/security/view_model/app_lock_cubit/app_lock_cubit.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';
import 'package:money_flow/features/transactions/view_models/transactions_cubit/transactions_cubit.dart';
import 'package:money_flow/features/transactions/views/add_transaction_view.dart';
import 'package:money_flow/main_nav_view.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class _FakeNotificationService implements NotificationService {
  final StreamController<void> _controller = StreamController<void>.broadcast();
  bool hasPendingAddTransaction = false;

  @override
  Stream<void> get onOpenAddTransaction => _controller.stream;

  @override
  bool consumePendingAddTransaction() {
    if (!hasPendingAddTransaction) return false;
    hasPendingAddTransaction = false;
    return true;
  }

  void emitOpenAddTransaction({bool markPending = true}) {
    if (markPending) hasPendingAddTransaction = true;
    _controller.add(null);
  }

  Future<void> dispose() => _controller.close();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeHomeWidgetService implements HomeWidgetService {
  final StreamController<WidgetLaunchRequest> _controller =
      StreamController<WidgetLaunchRequest>.broadcast();
  WidgetLaunchRequest? pendingRequest;
  int drainCalls = 0;

  @override
  Stream<WidgetLaunchRequest> get onLaunchAddTransaction => _controller.stream;

  @override
  WidgetLaunchRequest? consumePendingLaunchRequest() {
    final request = pendingRequest;
    pendingRequest = null;
    return request;
  }

  @override
  Future<int> drainPendingTransactions() async {
    drainCalls++;
    return 0;
  }

  void emitLaunchRequest(WidgetLaunchRequest request) {
    pendingRequest = request;
    _controller.add(request);
  }

  Future<void> dispose() => _controller.close();

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakePinService extends PinService {
  @override
  Future<bool> verifyPin(String pin) async => pin == '123456';
}

class _FakeBiometricService extends BiometricService {
  @override
  Future<bool> authenticate() async => true;
}

class _FakeAppLockSettingsService extends AppLockSettingsService {
  _FakeAppLockSettingsService({required this.locked});

  final bool locked;

  @override
  bool isAppLockEnabled() => locked;

  @override
  bool isBiometricEnabled() => false;

  @override
  int getPinLength() => 6;
}

void main() {
  late Directory tempDir;

  setUpAll(() {
    HiveService.registerAdapters();
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('main_nav_view_test_');
    Hive.init(tempDir.path);
    await HiveService.openBoxes();
  });

  tearDown(() async {
    await Hive.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  AppLockCubit createAppLockCubit({required bool locked}) {
    return AppLockCubit(
      pinService: _FakePinService(),
      biometricService: _FakeBiometricService(),
      settingsService: _FakeAppLockSettingsService(locked: locked),
    );
  }

  Widget wrapWithProviders({
    required AppLockCubit appLockCubit,
    required Widget child,
  }) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AppLockCubit>.value(value: appLockCubit),
        BlocProvider(
          create: (_) =>
              TransactionsCubit(HiveService.instance)..getAllTransactions(),
        ),
        BlocProvider(create: (_) => BalanceVisibilityCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: MaterialApp(
        theme: AppTheme.buildTheme(
          style: AppThemeStyle.dark,
          primaryColor: const Color(0xFF007AFF),
        ),
        home: child,
      ),
    );
  }

  testWidgets('MainNavView renders all five navigation tabs', (tester) async {
    final appLockCubit = createAppLockCubit(locked: false);
    final notificationService = _FakeNotificationService();
    final homeWidgetService = _FakeHomeWidgetService();
    addTearDown(() async {
      await appLockCubit.close();
      await notificationService.dispose();
      await homeWidgetService.dispose();
    });

    await tester.pumpWidget(
      wrapWithProviders(
        appLockCubit: appLockCubit,
        child: MainNavView(
          notificationService: notificationService,
          homeWidgetService: homeWidgetService,
        ),
      ),
    );
    await tester.pump();

    expect(find.byType(PersistentTabView), findsOneWidget);
    expect(find.byType(Style9BottomNavBar), findsOneWidget);
    expect(find.bySemanticsLabel('Home'), findsOneWidget);
    expect(find.bySemanticsLabel('Charts'), findsOneWidget);
    expect(find.bySemanticsLabel('Budget'), findsOneWidget);
    expect(find.bySemanticsLabel('History'), findsOneWidget);
    expect(find.bySemanticsLabel('Settings'), findsOneWidget);
  });

  testWidgets(
    'AddTransactionLaunchListener waits for unlock then opens widget request',
    (tester) async {
      final appLockCubit = createAppLockCubit(locked: true);
      final notificationService = _FakeNotificationService();
      final homeWidgetService = _FakeHomeWidgetService();
      final category = AppCategories.expenseCategories.first;
      homeWidgetService.pendingRequest = WidgetLaunchRequest(
        categoryTitle: category.title,
        isExpense: true,
        initialAmount: 75,
      );
      addTearDown(() async {
        await appLockCubit.close();
        await notificationService.dispose();
        await homeWidgetService.dispose();
      });

      await tester.pumpWidget(
        wrapWithProviders(
          appLockCubit: appLockCubit,
          child: AddTransactionLaunchListener(
            notificationService: notificationService,
            homeWidgetService: homeWidgetService,
            child: const Scaffold(body: Text('Root Shell')),
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(AddTransactionView), findsNothing);
      expect(homeWidgetService.pendingRequest, isNotNull);

      await appLockCubit.unlockWithPin('123456');
      await tester.pumpAndSettle();

      expect(find.byType(AddTransactionView), findsOneWidget);
      expect(find.text('75'), findsOneWidget);
      expect(homeWidgetService.pendingRequest, isNull);
    },
  );

  testWidgets(
    'AddTransactionLaunchListener opens AddTransactionView from notification stream when unlocked',
    (tester) async {
      final appLockCubit = createAppLockCubit(locked: false);
      final notificationService = _FakeNotificationService();
      final homeWidgetService = _FakeHomeWidgetService();
      addTearDown(() async {
        await appLockCubit.close();
        await notificationService.dispose();
        await homeWidgetService.dispose();
      });

      await tester.pumpWidget(
        wrapWithProviders(
          appLockCubit: appLockCubit,
          child: AddTransactionLaunchListener(
            notificationService: notificationService,
            homeWidgetService: homeWidgetService,
            child: const Scaffold(body: Text('Root Shell')),
          ),
        ),
      );
      await tester.pump();

      expect(find.byType(AddTransactionView), findsNothing);

      notificationService.emitOpenAddTransaction();
      await tester.pumpAndSettle();

      expect(find.byType(AddTransactionView), findsOneWidget);
      expect(notificationService.hasPendingAddTransaction, isFalse);
    },
  );

  testWidgets(
    'AddTransactionLaunchListener drains widget transactions and consumes launch on resume',
    (tester) async {
      final appLockCubit = createAppLockCubit(locked: false);
      final notificationService = _FakeNotificationService();
      final homeWidgetService = _FakeHomeWidgetService();
      addTearDown(() async {
        await appLockCubit.close();
        await notificationService.dispose();
        await homeWidgetService.dispose();
      });

      await tester.pumpWidget(
        wrapWithProviders(
          appLockCubit: appLockCubit,
          child: AddTransactionLaunchListener(
            notificationService: notificationService,
            homeWidgetService: homeWidgetService,
            child: const Scaffold(body: Text('Root Shell')),
          ),
        ),
      );
      await tester.pump();

      homeWidgetService.pendingRequest = const WidgetLaunchRequest(
        initialAmount: 42,
      );
      tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
      await tester.pumpAndSettle();

      expect(homeWidgetService.drainCalls, 1);
      expect(find.byType(AddTransactionView), findsOneWidget);
      expect(find.text('42'), findsOneWidget);
    },
  );
}
