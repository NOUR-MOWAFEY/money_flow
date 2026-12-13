import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_flow/core/constants/app_currencies.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/settings/data/models/user_model.dart';
import 'package:money_flow/features/settings/view_model/currency_picker_cubit/currency_picker_cubit.dart';
import 'package:money_flow/features/settings/views/currency_view.dart';
import 'package:money_flow/l10n/app_localizations.dart';
import 'package:money_flow/l10n/app_localizations_ar.dart';
import 'package:money_flow/l10n/app_localizations_en.dart';

void main() {
  late Directory tempDir;
  late CurrencyPickerCubit cubit;

  setUpAll(() {
    if (!Hive.isAdapterRegistered(10)) {
      Hive.registerAdapter(UserModelAdapter());
    }
  });

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('currency_test_');
    Hive.init(tempDir.path);
    await Hive.openBox('user');

    cubit = CurrencyPickerCubit();
  });

  tearDown(() async {
    await cubit.close();
    await Hive.close();
    if (tempDir.existsSync()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('Initial state loads currencies and sets selected currency from user model', () {
    expect(cubit.state.currencies.length, AppCurrencies.currencies.length);
    expect(cubit.state.selectedCurrency?.code, 'EGP');
  });

  test('searchCurrencies filters currencies by name and code', () {
    cubit.searchCurrencies('dollar');
    expect(
      cubit.state.currencies.any((c) => c.name.toLowerCase().contains('dollar')),
      true,
    );

    cubit.searchCurrencies('EUR');
    expect(cubit.state.currencies.length, 1);
    expect(cubit.state.currencies.first.code, 'EUR');

    cubit.searchCurrencies('');
    expect(cubit.state.currencies.length, AppCurrencies.currencies.length);
  });

  test('selectCurrency updates state and persists to Hive', () async {
    final usd = AppCurrencies.currencies.firstWhere((c) => c.code == 'USD');
    await cubit.selectCurrency(usd);

    expect(cubit.state.selectedCurrency?.code, 'USD');
    final savedUser = HiveService.getUserModel();
    expect(savedUser?.defaultCurrency, 'USD');
  });

  test('All currencies define Arabic names and symbols and search supports Arabic', () {
    final en = AppLocalizationsEn();
    final ar = AppLocalizationsAr();

    expect(
      AppCurrencies.currencies.every(
        (c) => c.nameAr.trim().isNotEmpty && c.symbolAr.trim().isNotEmpty,
      ),
      isTrue,
    );

    final egp = AppCurrencies.findByCode('EGP');
    expect(egp.localizedName(en), 'Egyptian Pound');
    expect(egp.localizedName(ar), 'جنيه مصري');
    expect(egp.localizedSymbol(en), 'EGP');
    expect(egp.localizedSymbol(ar), 'ج.م');

    final sar = AppCurrencies.findByCode('SAR');
    expect(sar.localizedSymbol(en), 'SAR');
    expect(sar.localizedSymbol(ar), 'ر.س');
    expect(AppCurrencies.localizedSymbolByCode('USD', ar), '\$');

    cubit.searchCurrencies('جنية مصري');
    expect(cubit.state.currencies.any((c) => c.code == 'EGP'), isTrue);

    cubit.searchCurrencies('اماراتي');
    expect(cubit.state.currencies.any((c) => c.code == 'AED'), isTrue);
  });

  testWidgets('CurrencyView renders and searches localized Arabic currency names and symbols', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        locale: Locale('ar'),
        supportedLocales: AppLocalizations.supportedLocales,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        home: CurrencyView(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('العملة'), findsOneWidget);
    expect(find.text('دينار جزائري'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'مصري');
    await tester.pumpAndSettle();

    expect(find.text('جنيه مصري'), findsOneWidget);
    expect(find.text('ج.م'), findsWidgets);
  });
}
