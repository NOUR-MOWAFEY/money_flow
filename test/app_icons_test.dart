import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:money_flow/core/constants/app_icons.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_cubit.dart';
import 'package:money_flow/features/categories/views/widgets/category_icon_picker_dialog.dart';
import 'package:money_flow/l10n/app_localizations.dart';
import 'package:money_flow/l10n/app_localizations_ar.dart';
import 'package:money_flow/l10n/app_localizations_en.dart';

void main() {
  group('AppIcons.searchIcons tests', () {
    test('Empty query returns all icons', () {
      final results = AppIcons.searchIcons('');
      expect(results.length, AppIcons.icons.length);
    });

    test('All icons define non-empty Arabic names with no Latin letters', () {
      final en = AppLocalizationsEn();
      final ar = AppLocalizationsAr();
      final latinRegex = RegExp(r'[A-Za-z]');

      for (final item in AppIcons.icons) {
        expect(item.nameAr.trim().isNotEmpty, isTrue, reason: item.name);
        expect(latinRegex.hasMatch(item.nameAr), isFalse, reason: item.nameAr);
        for (final kw in item.keywordsAr) {
          expect(latinRegex.hasMatch(kw), isFalse, reason: kw);
        }
        expect(item.localizedName(en), item.name);
        expect(item.localizedName(ar), item.nameAr);
      }
    });

    test('Query matches only relevant icons', () {
      final results = AppIcons.searchIcons('fast food');
      expect(results.any((icon) => icon.name == 'Fast Food'), isTrue);
      expect(results.any((icon) => icon.name == 'WiFi'), isFalse);
    });

    test('Arabic search supports nameAr, synonyms, and letter normalization', () {
      final breakfast = AppIcons.searchIcons('افطار');
      expect(breakfast.any((icon) => icon.name == 'Breakfast'), isTrue);

      final carBySynonym = AppIcons.searchIcons('عربيه');
      expect(carBySynonym.any((icon) => icon.name == 'Car'), isTrue);

      final foodByKeyword = AppIcons.searchIcons('أكل');
      expect(foodByKeyword.any((icon) => icon.name == 'Restaurant'), isTrue);

      final startsWithArabic = AppIcons.searchIcons('سيار');
      expect(startsWithArabic.first.nameAr.startsWith('سيار'), isTrue);
    });

    test('Sorting prioritizes startsWith matches over contains matches', () {
      // Searching for "f"
      // "Fast Food", "Food & Beverage", "Flight", "Family", etc. starts with "f"
      // "Coffee", "WiFi", "Trophy", etc. contains "f" but doesn't start with "f"
      final results = AppIcons.searchIcons('f');

      // Verify that all results contain 'f'
      for (final result in results) {
        expect(result.name.toLowerCase().contains('f'), isTrue);
      }

      // Find the index of the first item that does NOT start with 'f'
      int? firstNonPrefixIndex;
      for (int i = 0; i < results.length; i++) {
        if (!results[i].name.toLowerCase().startsWith('f')) {
          firstNonPrefixIndex = i;
          break;
        }
      }

      // If we found a non-prefix match, assert that no subsequent matches start with 'f'
      if (firstNonPrefixIndex != null) {
        for (int i = firstNonPrefixIndex; i < results.length; i++) {
          expect(
            results[i].name.toLowerCase().startsWith('f'),
            isFalse,
            reason:
                'Icon "${results[i].name}" starts with "f" but was sorted after non-prefix match "${results[firstNonPrefixIndex].name}" at index $firstNonPrefixIndex',
          );
        }
      }
    });
  });

  group('CategoryIconPickerDialog Arabic UI tests', () {
    late Directory tempDir;

    setUpAll(() {
      HiveService.registerAdapters();
    });

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('app_icons_dialog_test_');
      Hive.init(tempDir.path);
      await HiveService.openBoxes();
    });

    tearDown(() async {
      await Hive.close();
      if (tempDir.existsSync()) {
        await tempDir.delete(recursive: true);
      }
    });

    testWidgets('Displays Arabic icon labels and filters on Arabic search query', (
      tester,
    ) async {
      final cubit = NewCategoryCubit(HiveService.instance);
      addTearDown(cubit.close);

      await tester.pumpWidget(
        BlocProvider<NewCategoryCubit>.value(
          value: cubit,
          child: const MaterialApp(
            locale: Locale('ar'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            home: Scaffold(body: CategoryIconPickerDialog()),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('وجبات سريعة'), findsOneWidget);
      expect(find.text('مطعم'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'عربيه');
      await tester.pumpAndSettle();

      expect(find.text('سيارة'), findsOneWidget);
      expect(find.text('وجبات سريعة'), findsNothing);
    });
  });
}
