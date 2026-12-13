import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_flow/core/services/app_initializer.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/data_management/data/models/backup_type.dart';
import 'package:money_flow/features/data_management/data/models/restore_mode.dart';
import 'package:money_flow/features/data_management/data/services/backup_service.dart';
import 'package:money_flow/features/data_management/data/services/reset_service.dart';
import 'package:money_flow/features/data_management/data/services/restore_service.dart';
import 'package:money_flow/features/environments/data/models/environment_expense_model.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/home/view_models/balance_visibility_cubit/balance_visibility_cubit.dart';
import 'package:money_flow/features/security/data/services/app_lock_settings_service.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';
import 'package:money_flow/features/settings/data/models/app_language.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/pinned_category_ref.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/models/user_model.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/themes/data/theme_color_helper.dart';
import 'package:money_flow/features/themes/data/theme_presets.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';

class _FakePinService extends PinService {
  _FakePinService([this._pin]);
  String? _pin;

  @override
  Future<void> setPin(String pin) async => _pin = pin;

  @override
  Future<bool> hasPin() async => _pin != null;

  @override
  Future<bool> verifyPin(String pin) async => _pin == pin;

  @override
  Future<void> clearPin() async => _pin = null;
}

void main() {
  late Directory hiveDir;
  late Directory docsDir;
  late BackupService backupService;
  late RestoreService restoreService;
  late ResetService resetService;

  setUpAll(() {
    HiveService.registerAdapters();
  });

  setUp(() async {
    hiveDir = await Directory.systemTemp.createTemp('backup_restore_hive_');
    docsDir = await Directory.systemTemp.createTemp('backup_restore_docs_');
    Hive.init(hiveDir.path);
    await HiveService.openBoxes();

    restoreService = RestoreService(
      documentsDirectoryProvider: () async => docsDir,
    );
    backupService = BackupService(restoreService: restoreService);
    resetService = const ResetService();
  });

  tearDown(() async {
    await Hive.close();
    if (hiveDir.existsSync()) {
      await hiveDir.delete(recursive: true);
    }
    if (docsDir.existsSync()) {
      await docsDir.delete(recursive: true);
    }
  });

  group('Environments Backup, Restore & Reset', () {
    test('backs up and restores environments and their expenses in replace mode',
        () async {
      final env = EnvironmentModel(
        id: 'env_1',
        name: 'Alexandria Trip',
        description: 'Weekend getaway',
        initialAmount: 3000,
        currentBalance: 2200,
        isClosed: false,
        createdAt: DateTime(2026, 8, 1),
        colorValue: 0xFF123456,
        iconCodePoint: 0xe3ae,
        deductedFromMain: true,
      );
      final expense = EnvironmentExpenseModel(
        id: 'exp_1',
        environmentId: 'env_1',
        title: 'Hotel',
        amount: 800,
        date: DateTime(2026, 8, 2),
      );

      await HiveService.instance.addEnvironment(env);
      await HiveService.instance.addEnvironmentExpenses([expense]);

      final jsonStr = backupService.generateBackupJson({BackupType.environments});
      final decoded = jsonDecode(jsonStr) as Map<String, dynamic>;
      expect(decoded['version'], 2);

      // Clear local data to simulate a fresh device
      await HiveService.instance.clearEnvironments();
      expect(HiveService.instance.getEnvironments(), isEmpty);
      expect(HiveService.instance.getAllEnvironmentExpenses(), isEmpty);

      final payload = restoreService.parseBackupJson(jsonStr);
      expect(payload.availableTypes.contains(BackupType.environments), isTrue);
      expect(payload.countFor(BackupType.environments), 1);
      expect(payload.environmentExpenses.length, 1);

      await restoreService.restoreData(
        payload: payload,
        selectedTypes: {BackupType.environments},
        mode: RestoreMode.replace,
      );

      final restoredEnvs = HiveService.instance.getEnvironments();
      final restoredExps = HiveService.instance.getAllEnvironmentExpenses();
      expect(restoredEnvs.length, 1);
      expect(restoredEnvs.first.id, 'env_1');
      expect(restoredEnvs.first.name, 'Alexandria Trip');
      expect(restoredEnvs.first.currentBalance, 2200);
      expect(restoredExps.length, 1);
      expect(restoredExps.first.title, 'Hotel');
      expect(restoredExps.first.environmentId, 'env_1');
    });

    test('merge mode skips existing environments and their expenses while adding new ones',
        () async {
      final existingEnv = EnvironmentModel(
        id: 'env_1',
        name: 'Local Env',
        initialAmount: 1000,
        currentBalance: 900,
        createdAt: DateTime(2026, 8, 1),
      );
      await HiveService.instance.addEnvironment(existingEnv);

      final backupJson = jsonEncode({
        'appName': 'Money Flow',
        'version': 2,
        'data': {
          'environments': [
            {
              'id': 'env_1',
              'name': 'Backup Env 1',
              'initialAmount': 1000,
              'currentBalance': 500,
              'createdAt': '2026-08-01T00:00:00.000',
            },
            {
              'id': 'env_2',
              'name': 'Backup Env 2',
              'initialAmount': 2000,
              'currentBalance': 1500,
              'createdAt': '2026-08-05T00:00:00.000',
            },
          ],
          'environment_expenses': [
            {
              'id': 'exp_old',
              'environmentId': 'env_1',
              'title': 'Should not be added to existing env_1',
              'amount': 500,
              'date': '2026-08-02T00:00:00.000',
            },
            {
              'id': 'exp_new',
              'environmentId': 'env_2',
              'title': 'Dinner',
              'amount': 500,
              'date': '2026-08-06T00:00:00.000',
            },
          ],
        },
      });

      final payload = restoreService.parseBackupJson(backupJson);
      await restoreService.restoreData(
        payload: payload,
        selectedTypes: {BackupType.environments},
        mode: RestoreMode.merge,
      );

      final envs = HiveService.instance.getEnvironments();
      expect(envs.length, 2);
      expect(HiveService.instance.getEnvironment('env_1')?.currentBalance, 900);
      expect(HiveService.instance.getEnvironment('env_2')?.name, 'Backup Env 2');

      final exps = HiveService.instance.getAllEnvironmentExpenses();
      expect(exps.length, 1);
      expect(exps.first.id, 'exp_new');
    });

    test('ResetService clears environments and expenses', () async {
      await HiveService.instance.addEnvironment(
        EnvironmentModel(
          id: 'env_1',
          name: 'Trip',
          initialAmount: 500,
          currentBalance: 400,
          createdAt: DateTime(2026, 8, 1),
        ),
      );
      await HiveService.instance.addEnvironmentExpenses([
        EnvironmentExpenseModel(
          id: 'exp_1',
          environmentId: 'env_1',
          title: 'Taxi',
          amount: 100,
          date: DateTime(2026, 8, 2),
        ),
      ]);

      await resetService.resetData({BackupType.environments});
      expect(HiveService.instance.getEnvironments(), isEmpty);
      expect(HiveService.instance.getAllEnvironmentExpenses(), isEmpty);
    });
  });

  group('User Profile Image & Preferences Backup/Restore', () {
    test('backs up and restores profile image bytes and isBalanceHidden',
        () async {
      final originalImage = File('${docsDir.path}/source_avatar.png');
      final imageBytes = [137, 80, 78, 71, 1, 2, 3, 4];
      await originalImage.writeAsBytes(imageBytes);

      await HiveService.saveUserModel(
        UserModel(
          name: 'Nour',
          imagePath: originalImage.path,
          defaultCurrency: 'USD',
          isFirstTime: false,
        ),
      );
      await HiveService.instance.userStorage.setBalanceHidden(true);
      await HiveService.instance.userStorage.setAutoShowKeyboardEnabled(false);

      final jsonStr = backupService.generateBackupJson({BackupType.userProfile});

      // Remove original avatar and reset preferences to simulate a new device
      await originalImage.delete();
      await HiveService.deleteUserModel();
      await HiveService.instance.userStorage.setBalanceHidden(false);
      await HiveService.instance.userStorage.setAutoShowKeyboardEnabled(true);

      final visibilityCubit = BalanceVisibilityCubit();
      expect(visibilityCubit.state, isFalse);

      final payload = restoreService.parseBackupJson(jsonStr);
      expect(payload.isBalanceHidden, isTrue);
      expect(payload.isAutoShowKeyboardEnabled, isFalse);
      expect(payload.profileImageBase64, isNotNull);

      await restoreService.restoreData(
        payload: payload,
        selectedTypes: {BackupType.userProfile},
        mode: RestoreMode.replace,
      );

      final restoredUser = HiveService.getUserModel();
      expect(restoredUser?.name, 'Nour');
      expect(restoredUser?.defaultCurrency, 'USD');
      expect(restoredUser?.isFirstTime, isFalse);
      expect(restoredUser?.imagePath, isNotNull);
      expect(File(restoredUser!.imagePath!).existsSync(), isTrue);
      expect(File(restoredUser.imagePath!).readAsBytesSync(), imageBytes);
      expect(HiveService.instance.userStorage.isBalanceHidden, isTrue);
      expect(HiveService.instance.userStorage.isAutoShowKeyboardEnabled, isFalse);

      await Future<void>.delayed(Duration.zero);
      expect(visibilityCubit.state, isTrue);
      await visibilityCubit.close();
    });

    test('clears stale imagePath when backup has no imageBase64 and file is missing',
        () async {
      final v1Backup = jsonEncode({
        'appName': 'Money Flow',
        'version': 1,
        'data': {
          'user_profile': {
            'name': 'Old User',
            'imagePath': '/nonexistent/device/avatar.jpg',
            'defaultCurrency': 'EGP',
            'isFirstTime': true,
          },
        },
      });

      final payload = restoreService.parseBackupJson(v1Backup);
      await restoreService.restoreData(
        payload: payload,
        selectedTypes: {BackupType.userProfile},
        mode: RestoreMode.replace,
      );

      final restoredUser = HiveService.getUserModel();
      expect(restoredUser?.name, 'Old User');
      expect(restoredUser?.imagePath, isNull);
      expect(restoredUser?.isFirstTime, isFalse);
    });
  });

  group('Pinned Categories Backup, Restore & Reset', () {
    test('backs up and restores pinned categories and mode in replace mode',
        () async {
      final storage = HiveService.instance.pinnedCategoriesStorage;
      await storage.setMode(PinnedCategoriesMode.mostUsed);
      await storage.savePinnedRefs(const [
        PinnedCategoryRef(title: 'Food', categoryType: CategoryType.expenses),
        PinnedCategoryRef(title: 'Salary', categoryType: CategoryType.income),
      ]);

      final jsonStr = backupService.generateBackupJson({
        BackupType.pinnedCategories,
      });

      await resetService.resetData({BackupType.pinnedCategories});
      expect(storage.getMode(), PinnedCategoriesMode.pinned);
      expect(storage.getPinnedRefs(), isEmpty);

      final payload = restoreService.parseBackupJson(jsonStr);
      expect(
        payload.availableTypes.contains(BackupType.pinnedCategories),
        isTrue,
      );
      expect(payload.countFor(BackupType.pinnedCategories), 2);

      await restoreService.restoreData(
        payload: payload,
        selectedTypes: {BackupType.pinnedCategories},
        mode: RestoreMode.replace,
      );

      expect(storage.getMode(), PinnedCategoriesMode.mostUsed);
      expect(storage.getPinnedRefs(), const [
        PinnedCategoryRef(title: 'Food', categoryType: CategoryType.expenses),
        PinnedCategoryRef(title: 'Salary', categoryType: CategoryType.income),
      ]);
    });

    test('merge mode combines pinned categories and caps at 4', () async {
      final storage = HiveService.instance.pinnedCategoriesStorage;
      await storage.savePinnedRefs(const [
        PinnedCategoryRef(title: 'Food', categoryType: CategoryType.expenses),
        PinnedCategoryRef(
          title: 'Transport',
          categoryType: CategoryType.expenses,
        ),
      ]);

      final backupJson = jsonEncode({
        'appName': 'Money Flow',
        'version': 2,
        'data': {
          'pinned_categories': {
            'mode': 'pinned',
            'categories': [
              {'title': 'Food', 'isExpense': true},
              {'title': 'Salary', 'isExpense': false},
              {'title': 'Coffee', 'isExpense': true},
              {'title': 'Rent', 'isExpense': true},
            ],
          },
        },
      });

      final payload = restoreService.parseBackupJson(backupJson);
      await restoreService.restoreData(
        payload: payload,
        selectedTypes: {BackupType.pinnedCategories},
        mode: RestoreMode.merge,
      );

      final merged = storage.getPinnedRefs();
      expect(merged.length, 4);
      expect(merged.map((r) => r.title), [
        'Food',
        'Transport',
        'Salary',
        'Coffee',
      ]);
    });
  });

  group('Theme, Widget, Reminder & Security Settings Backup/Restore/Reset', () {
    test(
      'backs up, resets, and restores theme, home widget, and reminder settings',
      () async {
        final userStorage = HiveService.instance.userStorage;
        await HiveService.saveUserModel(
          UserModel(name: 'Nour', defaultCurrency: 'USD', isFirstTime: false),
        );
        await userStorage.setThemeStyle(AppThemeStyle.pureDark);
        await userStorage.setThemePrimaryColorValue(0xFF10B981);
        await userStorage.setAppLanguage(AppLanguage.arabic);
        await userStorage.saveHomeWidgetSettings(
          const HomeWidgetSettings(
            quickAmounts: [15, 30, 60, 120],
            amountMode: HomeWidgetAmountMode.exact,
          ),
        );
        await userStorage.saveReminderSettings(
          const ReminderSettings(
            isEnabled: true,
            mode: ReminderMode.manual,
            autoCount: 4,
            manualTimes: [
              ReminderTime(hour: 9, minute: 30),
              ReminderTime(hour: 20, minute: 15),
            ],
            pauseMode: ReminderPauseMode.cooldown,
          ),
        );

        final jsonStr = backupService.generateBackupJson({
          BackupType.userProfile,
        });

        await resetService.resetData({BackupType.userProfile});
        expect(userStorage.themeStyle, AppThemeStyle.dark);
        expect(userStorage.themePrimaryColorValue, isNull);
        expect(userStorage.appLanguage, AppLanguage.system);
        expect(
          userStorage.getHomeWidgetSettings().normalizedAmounts,
          HomeWidgetSettings.defaultQuickAmounts,
        );
        expect(
          userStorage.getHomeWidgetSettings().amountMode,
          HomeWidgetAmountMode.additive,
        );
        expect(userStorage.getReminderSettings().isEnabled, isFalse);
        expect(userStorage.getReminderSettings().mode, ReminderMode.auto);

        final themeCubit = ThemeCubit();
        addTearDown(themeCubit.close);
        expect(themeCubit.state.style, AppThemeStyle.dark);
        expect(themeCubit.state.primaryColor, ThemePresets.defaultBlue);

        final payload = restoreService.parseBackupJson(jsonStr);
        expect(payload.themeStyle, AppThemeStyle.pureDark);
        expect(payload.themePrimaryColorValue, 0xFF10B981);
        expect(payload.appLanguage, AppLanguage.arabic);
        expect(payload.homeWidgetSettings?.normalizedAmounts, [15, 30, 60, 120]);
        expect(
          payload.homeWidgetSettings?.amountMode,
          HomeWidgetAmountMode.exact,
        );
        expect(payload.reminderSettings?.isEnabled, isTrue);
        expect(payload.reminderSettings?.mode, ReminderMode.manual);
        expect(payload.reminderSettings?.manualTimes, const [
          ReminderTime(hour: 9, minute: 30),
          ReminderTime(hour: 20, minute: 15),
        ]);
        expect(
          payload.reminderSettings?.pauseMode,
          ReminderPauseMode.cooldown,
        );

        await restoreService.restoreData(
          payload: payload,
          selectedTypes: {BackupType.userProfile},
          mode: RestoreMode.replace,
        );
        await Future<void>.delayed(Duration.zero);

        expect(userStorage.themeStyle, AppThemeStyle.pureDark);
        expect(userStorage.themePrimaryColorValue, 0xFF10B981);
        expect(userStorage.appLanguage, AppLanguage.arabic);
        expect(themeCubit.state.style, AppThemeStyle.pureDark);
        expect(
          themeCubit.state.primaryColor,
          ThemeColorHelper.normalizeForTheme(
            const Color(0xFF10B981),
            AppThemeStyle.pureDark.brightness,
          ),
        );
        expect(
          userStorage.getHomeWidgetSettings().normalizedAmounts,
          [15, 30, 60, 120],
        );
        expect(
          userStorage.getHomeWidgetSettings().amountMode,
          HomeWidgetAmountMode.exact,
        );
        final restoredReminders = userStorage.getReminderSettings();
        expect(restoredReminders.isEnabled, isTrue);
        expect(restoredReminders.mode, ReminderMode.manual);
        expect(restoredReminders.manualTimes, const [
          ReminderTime(hour: 9, minute: 30),
          ReminderTime(hour: 20, minute: 15),
        ]);
        expect(restoredReminders.pauseMode, ReminderPauseMode.cooldown);
      },
    );

    test(
      'resetting userProfile clears PIN and app lock settings',
      () async {
        await AppLockSettingsService.init();
        final lockSettings = AppLockSettingsService();
        final fakePinService = _FakePinService('1234');
        await lockSettings.setAppLockEnabled(true);
        await lockSettings.setBiometricEnabled(true);
        await lockSettings.setPinLength(4);
        await HiveService.saveUserModel(
          UserModel(name: 'Nour', isFirstTime: false),
        );

        final customReset = ResetService(
          pinService: fakePinService,
          appLockSettingsService: lockSettings,
        );
        await customReset.resetData({BackupType.userProfile});

        expect(HiveService.isFirstTime, isTrue);
        expect(await fakePinService.hasPin(), isFalse);
        expect(lockSettings.isAppLockEnabled(), isFalse);
        expect(lockSettings.isBiometricEnabled(), isFalse);
        expect(lockSettings.getPinLength(), 6);
      },
    );

    test(
      'AppInitializer.clearAppLockIfFirstTime clears stale PIN only when isFirstTime is true',
      () async {
        await AppLockSettingsService.init();
        final lockSettings = AppLockSettingsService();
        final fakePinService = _FakePinService('654321');
        await lockSettings.setAppLockEnabled(true);
        await lockSettings.setBiometricEnabled(true);

        // When user has completed onboarding, lock & PIN stay intact.
        await HiveService.saveUserModel(
          UserModel(name: 'Nour', isFirstTime: false),
        );
        await AppInitializer.clearAppLockIfFirstTime(
          pinService: fakePinService,
          settingsService: lockSettings,
        );
        expect(await fakePinService.hasPin(), isTrue);
        expect(lockSettings.isAppLockEnabled(), isTrue);

        // When isFirstTime is true (e.g. fresh install / iOS reinstall / reset), clear them.
        await HiveService.deleteUserModel();
        await AppInitializer.clearAppLockIfFirstTime(
          pinService: fakePinService,
          settingsService: lockSettings,
        );
        expect(await fakePinService.hasPin(), isFalse);
        expect(lockSettings.isAppLockEnabled(), isFalse);
        expect(lockSettings.isBiometricEnabled(), isFalse);
      },
    );
  });
}
