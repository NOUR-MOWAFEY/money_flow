import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:money_flow/core/constants/app_categories.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/home_widget_service.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/app_language.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/pinned_category_ref.dart';
import 'package:money_flow/features/settings/data/models/user_model.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_cubit.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_state.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets/home_widget_preview_section.dart';
import 'package:money_flow/features/settings/views/widgets/home_widgets/widget_quick_amounts_section.dart';
import 'package:money_flow/features/transactions/view_models/transactions_cubit/transactions_cubit.dart';
import 'package:money_flow/features/transactions/views/add_transaction_view.dart';
import 'package:money_flow/l10n/app_localizations.dart';

void main() {
  late Directory tempDir;

  setUpAll(() {
    HiveService.registerAdapters();
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('home_widget_test_');
    Hive.init(tempDir.path);
    await HiveService.openBoxes();
  });

  tearDown(() async {
    await Hive.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  group('HomeWidgetSettings & HomeWidgetService', () {
    test('defaults and formatting work as expected', () {
      const defaults = HomeWidgetSettings();
      expect(defaults.normalizedAmounts, [5, 10, 20, 50]);
      expect(defaults.amountMode, HomeWidgetAmountMode.additive);
      expect(HomeWidgetAmountMode.values.first, HomeWidgetAmountMode.additive);
      expect(HomeWidgetSettings.formatChipAmount(50.0), '50');
      expect(HomeWidgetSettings.formatChipAmount(12.5), '12.5');
      expect(HomeWidgetSettings.formatChipAmount(12.50), '12.5');
    });

    test('HomeWidgetSettingsCubit persists quick amounts and mode', () async {
      final cubit = HomeWidgetSettingsCubit(HiveService.instance);
      addTearDown(cubit.close);

      await cubit.updateQuickAmount(1, 75.5);
      await cubit.setAmountMode(HomeWidgetAmountMode.exact);

      final saved = HiveService.instance.userStorage.getHomeWidgetSettings();
      expect(saved.normalizedAmounts, [5, 75.5, 20, 50]);
      expect(saved.amountMode, HomeWidgetAmountMode.exact);

      await cubit.resetQuickAmounts();
      final afterReset = HiveService.instance.userStorage
          .getHomeWidgetSettings();
      expect(afterReset.normalizedAmounts, [5, 10, 20, 50]);
    });

    test('buildSyncPayload serializes currency, amounts, mode, and pinned categories', () async {
      final hive = HiveService.instance;

      await HiveService.saveUserModel(
        UserModel(name: 'Test', defaultCurrency: 'USD', isFirstTime: false),
      );
      await hive.pinnedCategoriesStorage.savePinnedRefs([
        PinnedCategoryRef(
          title: AppCategories.expenseCategories[0].title,
          categoryType: CategoryType.expenses,
        ),
        PinnedCategoryRef(
          title: AppCategories.incomeCategories[0].title,
          categoryType: CategoryType.income,
        ),
      ]);

      final payload = HomeWidgetService.instance.buildSyncPayload(hive);
      expect(payload['currency'], 'USD');
      expect(payload['quickAmounts'], [5.0, 10.0, 20.0, 50.0]);
      expect(payload['amountMode'], 'additive');

      final categories = payload['categories'] as List<dynamic>;
      expect(categories.length, 2);
      expect(
        (categories[0] as Map)['title'],
        AppCategories.expenseCategories[0].title,
      );
      expect((categories[1] as Map)['isExpense'], isFalse);
    });

    test('buildSyncPayload resolves palette colors for all 4 theme styles', () async {
      final hive = HiveService.instance;
      const customPrimary = Color(0xFF00C2A8);
      await hive.userStorage.setThemePrimaryColorValue(
        customPrimary.toARGB32(),
      );

      final payloads = <AppThemeStyle, Map<String, dynamic>>{};
      for (final style in AppThemeStyle.values) {
        await hive.userStorage.setThemeStyle(style);
        final payload = HomeWidgetService.instance.buildSyncPayload(hive);
        payloads[style] = payload;

        final expected = AppPalette.from(
          style: style,
          primaryColor: customPrimary,
        );
        expect(payload['primaryColor'], expected.primary.toARGB32());
        expect(payload['surfaceColor'], expected.surface.toARGB32());
        expect(
          payload['surfaceElevatedColor'],
          expected.surfaceElevated.toARGB32(),
        );
        expect(payload['textColor'], expected.text.toARGB32());
        expect(payload['onPrimaryColor'], expected.onPrimary.toARGB32());
        expect(payload['isDark'], expected.isDark);
        expect(
          payload['borderColor'],
          Color.alphaBlend(expected.subtleBorder, expected.surface).toARGB32(),
        );
      }

      // Every style must produce a distinct surface/container look.
      final surfaces = payloads.values
          .map((p) => p['surfaceColor'] as int)
          .toSet();
      expect(surfaces.length, AppThemeStyle.values.length);
      expect(payloads[AppThemeStyle.light]!['isDark'], isFalse);
      expect(payloads[AppThemeStyle.pureDark]!['surfaceColor'], 0xFF0E0E0E);
    });

    test('buildSyncPayload includes Arabic labels, currency symbol, and displayTitle while keeping raw title', () async {
      final hive = HiveService.instance;
      await HiveService.saveUserModel(
        UserModel(name: 'Nour', defaultCurrency: 'EGP', isFirstTime: false),
      );
      await hive.userStorage.setAppLanguage(AppLanguage.arabic);

      final payload = HomeWidgetService.instance.buildSyncPayload(hive);
      expect(payload['localeCode'], 'ar');
      expect(payload['currency'], 'EGP');
      expect(payload['currencyLabel'], 'ج.م');
      expect(payload['openAppLabel'], 'فتح ماني فلو');
      expect(payload['addLabelTemplate'], 'إضافة {category}');
      expect(payload['addedToastTemplate'], 'تمت إضافة {category} {amount} ✓');
      expect(payload['pinCategoriesToast'], 'ثبّت الفئات من إعدادات ماني فلو أولاً.');
      expect(payload['selectAmountToast'], 'اختر مبلغاً أولاً.');
      expect(payload['resetSelectionDesc'], 'إعادة تعيين التحديد');

      final categories = payload['categories'] as List<dynamic>;
      expect(categories.isNotEmpty, isTrue);
      final first = categories.first as Map;
      expect(first['title'], AppCategories.expenseCategories.first.title);
      expect(first['displayTitle'], 'طعام');
    });
  });

  testWidgets('AddTransactionView preselects initial category and amount', (
    tester,
  ) async {
    final category = AppCategories.expenseCategories.first;

    await tester.pumpWidget(
      BlocProvider(
        create: (_) =>
            TransactionsCubit(HiveService.instance)..getAllTransactions(),
        child: MaterialApp(
          home: AddTransactionView(
            initialCategoryTitle: category.title,
            initialIsExpense: true,
            initialAmount: 150,
          ),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('150'), findsOneWidget);
    expect(find.text(category.title), findsWidgets);
  });

  testWidgets('HomeWidgetPreviewSection renders Quick Add with reset button and updates selection', (
    tester,
  ) async {
    final previewState = HomeWidgetSettingsState(
      settings: const HomeWidgetSettings(),
      quickCategories: AppCategories.expenseCategories.take(4).toList(),
      pinnedMode: PinnedCategoriesMode.pinned,
      currency: 'EGP',
    );

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: HomeWidgetPreviewSection(state: previewState),
          ),
        ),
      ),
    );

    expect(find.text('Open Money Flow'), findsOneWidget);
    expect(find.byIcon(Icons.replay_rounded), findsOneWidget);

    await tester.tap(find.text('+20'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('+50'));
    await tester.pumpAndSettle();
    expect(
      find.text('Add ${AppCategories.expenseCategories.first.title}'),
      findsOneWidget,
    );
    expect(find.text('-70 EGP'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.replay_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Open Money Flow'), findsOneWidget);
  });

  testWidgets('HomeWidgetPreviewSection in Arabic places label on right and amount on left', (
    tester,
  ) async {
    final previewState = HomeWidgetSettingsState(
      settings: const HomeWidgetSettings(quickAmounts: [5, 12.5, 20, 50]),
      quickCategories: AppCategories.expenseCategories.take(4).toList(),
      pinnedMode: PinnedCategoriesMode.pinned,
      currency: 'EGP',
    );

    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: Scaffold(
          body: SingleChildScrollView(
            child: HomeWidgetPreviewSection(state: previewState),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('فتح ماني فلو'), findsOneWidget);
    expect(find.text('١٢,٥ +'), findsOneWidget);

    await tester.tap(find.text('١٢,٥ +'));
    await tester.pumpAndSettle();

    final labelFinder = find.text('إضافة طعام');
    final amountFinder = find.text('١٢,٥ -');
    final currencyFinder = find.text('ج.م');
    expect(labelFinder, findsOneWidget);
    expect(amountFinder, findsOneWidget);
    expect(currencyFinder, findsOneWidget);
    expect(
      tester.getCenter(labelFinder).dx,
      greaterThan(tester.getCenter(amountFinder).dx),
    );
    expect(
      tester.getCenter(amountFinder).dx,
      greaterThan(tester.getCenter(currencyFinder).dx),
    );
  });

  testWidgets('WidgetQuickAmountsSection edits quick amount without controller disposal error', (
    tester,
  ) async {
    final cubit = _InMemoryHomeWidgetSettingsCubit();
    addTearDown(cubit.close);

    await tester.pumpWidget(
      BlocProvider<HomeWidgetSettingsCubit>.value(
        value: cubit,
        child: MaterialApp(
          home: Scaffold(
            body: BlocBuilder<HomeWidgetSettingsCubit, HomeWidgetSettingsState>(
              builder: (context, state) {
                return WidgetQuickAmountsSection(
                  settings: state.settings,
                  currency: state.currency,
                );
              },
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('+10'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField), '25');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(find.text('+25'), findsOneWidget);
    expect(cubit.state.settings.normalizedAmounts, [5, 25, 20, 50]);
  });
}

class _InMemoryHomeWidgetSettingsCubit extends Cubit<HomeWidgetSettingsState>
    implements HomeWidgetSettingsCubit {
  _InMemoryHomeWidgetSettingsCubit()
    : super(
        HomeWidgetSettingsState(
          settings: const HomeWidgetSettings(),
          quickCategories: AppCategories.expenseCategories.take(4).toList(),
          pinnedMode: PinnedCategoriesMode.pinned,
          currency: 'EGP',
        ),
      );

  @override
  Future<void> updateQuickAmount(int index, double value) async {
    final updated = List<double>.from(state.settings.normalizedAmounts);
    updated[index] = value;
    emit(state.copyWith(settings: state.settings.copyWith(quickAmounts: updated)));
  }

  @override
  Future<void> resetQuickAmounts() async {}

  @override
  Future<void> setAmountMode(HomeWidgetAmountMode mode) async {}

  @override
  void reload() {}
}
