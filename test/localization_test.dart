import 'dart:io';

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:money_flow/core/constants/app_theme.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/utils/date_formatter.dart';
import 'package:money_flow/core/utils/validator.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/custom_text_form_field.dart';
import 'package:money_flow/features/budget/views/widgets/history/budget_history_chart_legend.dart';
import 'package:money_flow/features/categories/views/widgets/category_type_dropdown.dart';
import 'package:money_flow/features/environments/views/widgets/environments_empty_state.dart';
import 'package:money_flow/features/home/view_models/balance_visibility_cubit/balance_visibility_cubit.dart';
import 'package:money_flow/features/home/views/widgets/current_balance_text.dart';
import 'package:money_flow/features/home/views/widgets/home_view_app_bar.dart';
import 'package:money_flow/features/onboarding/views/widgets/onboarding_header.dart';
import 'package:money_flow/features/profile/views/widgets/profile_overview_card.dart';
import 'package:money_flow/features/reports/data/models/pie_chart_item.dart';
import 'package:money_flow/features/reports/views/widgets/reports_pie_chart.dart';
import 'package:money_flow/features/settings/data/models/app_language.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/services/reminder_schedule_helper.dart';
import 'package:money_flow/features/settings/view_model/locale_cubit/locale_cubit.dart';
import 'package:money_flow/features/settings/views/widgets/recurring/recurring_transactions_empty_list_view.dart';
import 'package:money_flow/features/settings/views/widgets/settings_view_body.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';
import 'package:money_flow/features/transactions/view_models/transactions_cubit/transactions_cubit.dart';
import 'package:money_flow/features/transactions/views/widgets/custom_slidable.dart';
import 'package:money_flow/l10n/app_localizations.dart';
import 'package:money_flow/l10n/app_localizations_ar.dart';
import 'package:money_flow/l10n/app_localizations_en.dart';

void main() {
  late Directory tempDir;

  setUpAll(() async {
    await initializeDateFormatting('ar');
    await initializeDateFormatting('en');
    HiveService.registerAdapters();
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('money_flow_l10n_test_');
    Hive.init(tempDir.path);
    await HiveService.openBoxes();
  });

  tearDown(() async {
    await Hive.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('LocaleCubit defaults to system and persists language changes', () async {
    final cubit = LocaleCubit();
    addTearDown(cubit.close);

    expect(cubit.state, AppLanguage.system);
    expect(cubit.state.locale, isNull);

    await cubit.setLanguage(AppLanguage.arabic);
    expect(cubit.state, AppLanguage.arabic);
    expect(HiveService.instance.userStorage.appLanguage, AppLanguage.arabic);

    await cubit.resetToSystem();
    expect(cubit.state, AppLanguage.system);
    expect(HiveService.instance.userStorage.appLanguage, AppLanguage.system);
  });

  test('CategoryLocalizationHelper localizes built-in categories only', () {
    final en = AppLocalizationsEn();
    final ar = AppLocalizationsAr();

    expect(CategoryLocalizationHelper.localize('Food', en), 'Food');
    expect(CategoryLocalizationHelper.localize('Food', ar), 'طعام');
    expect(CategoryLocalizationHelper.localize('Salary', ar), 'راتب');
    expect(
      CategoryLocalizationHelper.localize('Custom Side Project', ar),
      'Custom Side Project',
    );
  });

  testWidgets(
    'LanguageSettingsItem switches SettingsViewBody from English to Arabic RTL',
    (tester) async {
      await tester.runAsync(
        () => HiveService.instance.userStorage.setAppLanguage(
          AppLanguage.english,
        ),
      );
      final localeCubit = LocaleCubit();
      final themeCubit = ThemeCubit();
      addTearDown(() async {
        await localeCubit.close();
        await themeCubit.close();
      });

      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<LocaleCubit>.value(value: localeCubit),
            BlocProvider<ThemeCubit>.value(value: themeCubit),
          ],
          child: BlocBuilder<LocaleCubit, AppLanguage>(
            builder: (context, language) {
              return MaterialApp(
                locale: language.locale,
                supportedLocales: AppLocalizations.supportedLocales,
                localizationsDelegates: AppLocalizations.localizationsDelegates,
                theme: AppTheme.buildTheme(
                  style: AppThemeStyle.dark,
                  primaryColor: const Color(0xFF007AFF),
                ),
                home: const Scaffold(body: SettingsViewBody()),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Settings'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Language'),
        200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('Language'), findsOneWidget);

      await tester.tap(find.text('Language'));
      await tester.pumpAndSettle();

      await tester.runAsync(() async {
        await tester.tap(find.text('العربية'));
      });
      await tester.pumpAndSettle();

      expect(localeCubit.state, AppLanguage.arabic);
      expect(find.text('التخصيص'), findsOneWidget);
      expect(find.text('اللغة'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('الإعدادات'),
        -200,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('الإعدادات'), findsOneWidget);

      final directionality = Directionality.of(
        tester.element(find.byType(SettingsViewBody)),
      );
      expect(directionality, TextDirection.rtl);

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    },
  );

  test('currentAppLocalizations follows persisted AppLanguage and Validator uses l10n', () async {
    await HiveService.instance.userStorage.setAppLanguage(AppLanguage.arabic);
    expect(currentAppLocalizations().localeName, 'ar');
    expect(Validator.categoryNameValidator(''), AppLocalizationsAr().valRequiredField);

    await HiveService.instance.userStorage.setAppLanguage(AppLanguage.english);
    expect(currentAppLocalizations().localeName, 'en');
    expect(Validator.categoryNameValidator(''), 'Required Field');
  });

  testWidgets(
    'Remaining features render Arabic strings cleanly under Locale(ar)',
    (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          theme: AppTheme.buildTheme(
            style: AppThemeStyle.dark,
            primaryColor: const Color(0xFF007AFF),
          ),
          home: Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  OnboardingHeader(isLastPage: false, onSkip: () {}),
                  const ProfileOverviewCard(),
                  CategoryTypeDropdown(selectedType: null, onSelected: (_) {}),
                  const BudgetHistoryChartLegend(limitColor: Colors.blue),
                  const EnvironmentsEmptyState(),
                  const RecurringTransactionsEmptyListView(),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('تخطي'), findsOneWidget);
      expect(find.text('الحساب والتخزين'), findsOneWidget);
      expect(find.text('نوع الفئة'), findsOneWidget);
      expect(find.text('حد الميزانية'), findsOneWidget);
      expect(find.text('لا توجد بيئات بعد'), findsOneWidget);
      expect(find.text('لا توجد معاملات متكررة'), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    },
  );

  test(
    'formatLocalizedDigits and DateFormatter use Eastern Arabic digits for ar',
    () {
      final en = AppLocalizationsEn();
      final ar = AppLocalizationsAr();

      expect(formatDigitsForLocale('1234.50 EGP', en), '1234.50 EGP');
      expect(formatDigitsForLocale('1234.50 ج.م', ar), '١٢٣٤,٥٠ ج.م');
      expect(formatDigitsForLocale('backup.json 12.5%', ar), 'backup.json ١٢,٥%');

      final date = DateTime(2026, 4, 15, 9, 5);
      expect(DateFormatter.dmy(date, locale: 'en'), '15-04-2026');
      expect(DateFormatter.dmy(date, locale: 'ar'), '١٥-٠٤-٢٠٢٦');

      expect(ar.appTitle, 'ماني فلو');
      expect(ar.onboardingBrandName, 'ماني فلو');
      expect(ar.widgetOpenAppAction, 'فتح ماني فلو');
    },
  );

  testWidgets(
    'CustomText, CurrentBalanceText, and ReportsPieChart render Arabic digits and currency symbol in ar',
    (tester) async {
      await tester.pumpWidget(
        BlocProvider(
          create: (_) => BalanceVisibilityCubit(),
          child: MaterialApp(
            locale: const Locale('ar'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            theme: AppTheme.buildTheme(
              style: AppThemeStyle.dark,
              primaryColor: const Color(0xFF007AFF),
            ),
            home: Scaffold(
              body: SingleChildScrollView(
                child: Column(
                  children: [
                    const CustomText('Count: 42'),
                    const CurrentBalanceText(balance: 1500),
                    ReportsPieChart(
                      items: const [
                        PieChartItem(
                          title: 'طعام',
                          value: 60,
                          color: Colors.orange,
                        ),
                        PieChartItem(
                          title: 'سفر',
                          value: 40,
                          color: Colors.blue,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Count: ٤٢'), findsOneWidget);
      expect(find.text('١٥٠٠,٠٠ ج.م'), findsOneWidget);

      // Verify visual RTL placement: currency on the left, value + sign on the right.
      final formattedNegative = formatCurrencyAmount(
        'EGP',
        '1500.00',
        sign: '-',
        l10n: AppLocalizationsAr(),
      );
      expect(formattedNegative, '-١٥٠٠,٠٠ ج.م');
      expect(
        formatCurrencyRange('EGP', '200', '500', l10n: AppLocalizationsAr()),
        '٢٠٠ / ٥٠٠ ج.م',
      );
      expect(
        formatCurrencyAmount('EGP', '1500.00', sign: '-', l10n: AppLocalizationsEn()),
        '-EGP 1500.00',
      );

      final tp = TextPainter(
        text: TextSpan(
          text: formattedNegative,
          style: const TextStyle(fontSize: 16),
        ),
        textDirection: TextDirection.rtl,
      )..layout();
      final signBox = tp
          .getBoxesForSelection(const TextSelection(baseOffset: 0, extentOffset: 1))
          .first;
      final digitsBox = tp
          .getBoxesForSelection(const TextSelection(baseOffset: 1, extentOffset: 8))
          .first;
      final currencyBox = tp
          .getBoxesForSelection(
            TextSelection(
              baseOffset: 9,
              extentOffset: formattedNegative.length,
            ),
          )
          .first;
      expect(currencyBox.right, lessThan(digitsBox.left));
      expect(digitsBox.right, lessThanOrEqualTo(signBox.left));

      final pieChart = tester.widget<PieChart>(find.byType(PieChart));
      expect(pieChart.data.sections[0].title, '٦٠%');
      expect(pieChart.data.sections[1].title, '٤٠%');

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    },
  );

  testWidgets(
    'RTL fixes: HomeViewAppBar arrow, CustomTextFormFiled padding, and CustomSlidable radius',
    (tester) async {
      final txCubit = TransactionsCubit(HiveService.instance);
      final balanceVisibilityCubit = BalanceVisibilityCubit();
      addTearDown(() async {
        await txCubit.close();
        await balanceVisibilityCubit.close();
      });

      await tester.pumpWidget(
        MultiBlocProvider(
          providers: [
            BlocProvider<TransactionsCubit>.value(value: txCubit),
            BlocProvider<BalanceVisibilityCubit>.value(
              value: balanceVisibilityCubit,
            ),
          ],
          child: MaterialApp(
            locale: const Locale('ar'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            theme: AppTheme.buildTheme(
              style: AppThemeStyle.dark,
              primaryColor: const Color(0xFF007AFF),
            ),
            home: Scaffold(
              body: Column(
                children: [
                  const HomeViewAppBar(),
                  const CustomTextFormFiled(
                    icon: Icons.edit,
                    hintText: 'الاسم',
                  ),
                  CustomSlidable(
                    onDelete: () {},
                    onEdit: () {},
                    child: const ListTile(title: Text('معاملة تجريبية')),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // 1. Chevron uses matchTextDirection: true so Flutter auto-mirrors once.
      expect(
        find.descendant(
          of: find.byType(HomeViewAppBar),
          matching: find.byIcon(Icons.chevron_right_rounded),
        ),
        findsOneWidget,
      );
      expect(
        find.descendant(
          of: find.byType(HomeViewAppBar),
          matching: find.byIcon(Icons.chevron_left_rounded),
        ),
        findsNothing,
      );

      // 2. Prefix icon uses directional padding (16px on start/right in RTL).
      final iconContainer = tester.widget<Container>(
        find
            .ancestor(
              of: find.byIcon(Icons.edit),
              matching: find.byType(Container),
            )
            .first,
      );
      final resolvedPadding = (iconContainer.padding! as EdgeInsetsDirectional)
          .resolve(TextDirection.rtl);
      expect(resolvedPadding, const EdgeInsets.only(right: 20, left: 8));

      // 3. Slidable action border radii flip cleanly in RTL startActionPane.
      await tester.drag(find.text('معاملة تجريبية'), const Offset(-200, 0));
      await tester.pumpAndSettle();

      final actions = tester
          .widgetList<SlidableAction>(find.byType(SlidableAction))
          .toList();
      expect(actions.length, 2);
      expect(
        actions[0].borderRadius,
        const BorderRadius.only(
          topRight: Radius.circular(16),
          bottomRight: Radius.circular(16),
        ),
      );
      expect(
        actions[1].borderRadius,
        const BorderRadius.only(
          topLeft: Radius.circular(16),
          bottomLeft: Radius.circular(16),
        ),
      );

      await tester.pumpWidget(const SizedBox());
      await tester.runAsync(() => Future<void>.delayed(Duration.zero));
    },
  );

  test(
    'LocaleCubit resyncs scheduled notifications and home widget immediately when language changes',
    () async {
      final syncedLocales = <String>[];
      final syncedTitles = <String>[];
      final syncedWidgetLocales = <String>[];
      final cubit = LocaleCubit(
        syncNotifications: (settings) async {
          syncedLocales.add(currentAppLocalizations().localeName);
          final message = ReminderScheduleHelper.messageForSlot(
            slotIndex: 0,
            time: settings.activeTimes.first,
          );
          syncedTitles.add(message.title);
        },
        syncWidgets: () async {
          syncedWidgetLocales.add(currentAppLocalizations().localeName);
        },
      );
      addTearDown(cubit.close);

      // Reminders disabled: changing language should still sync widget, not notifications.
      await cubit.setLanguage(AppLanguage.arabic);
      expect(syncedLocales, isEmpty);
      expect(syncedWidgetLocales, ['ar']);

      // Enable reminders and switch languages.
      const enabledSettings = ReminderSettings(isEnabled: true);
      final firstSlot = enabledSettings.activeTimes.first;
      await HiveService.instance.userStorage.saveReminderSettings(
        enabledSettings,
      );
      await cubit.setLanguage(AppLanguage.english);
      expect(syncedLocales.last, 'en');
      expect(
        syncedTitles.last,
        ReminderScheduleHelper.messageForSlot(
          slotIndex: 0,
          time: firstSlot,
          l10n: AppLocalizationsEn(),
        ).title,
      );

      await cubit.setLanguage(AppLanguage.arabic);
      expect(syncedLocales.last, 'ar');
      expect(
        syncedTitles.last,
        ReminderScheduleHelper.messageForSlot(
          slotIndex: 0,
          time: firstSlot,
          l10n: AppLocalizationsAr(),
        ).title,
      );

      await cubit.resetToSystem();
      expect(syncedLocales.length, 3);
    },
  );
}
