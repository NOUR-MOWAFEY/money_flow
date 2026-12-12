import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/constants/app_theme.dart';
import 'package:money_flow/core/services/storage/user_storage_service.dart';
import 'package:money_flow/core/widgets/custom_settings_tile.dart';
import 'package:money_flow/features/settings/views/widgets/settings_section.dart';
import 'package:money_flow/features/settings/views/widgets/themes_settings_item.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/themes/data/theme_color_helper.dart';
import 'package:money_flow/features/themes/data/theme_presets.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_state.dart';
import 'package:money_flow/features/themes/views/themes_view.dart';
import 'package:money_flow/features/themes/views/widgets/theme_color_picker_dialog.dart';
import 'package:money_flow/features/themes/views/widgets/theme_preview_card.dart';

class FakeUserStorageService extends UserStorageService {
  int? storedColorValue;
  String? storedStyleId;
  final _colorController = StreamController<BoxEvent>.broadcast();
  final _styleController = StreamController<BoxEvent>.broadcast();

  @override
  int? get themePrimaryColorValue => storedColorValue;

  @override
  Future<void> setThemePrimaryColorValue(int colorValue) async {
    storedColorValue = colorValue;
    _colorController.add(BoxEvent('themePrimaryColor', colorValue, false));
  }

  @override
  Future<void> resetThemePrimaryColor() async {
    storedColorValue = null;
    _colorController.add(BoxEvent('themePrimaryColor', null, true));
  }

  @override
  Stream<BoxEvent> watchThemePrimaryColor() => _colorController.stream;

  @override
  AppThemeStyle get themeStyle => AppThemeStyle.fromStorage(storedStyleId);

  @override
  Future<void> setThemeStyle(AppThemeStyle style) async {
    storedStyleId = style.id;
    _styleController.add(BoxEvent('themeStyle', style.id, false));
  }

  @override
  Future<void> resetThemeStyle() async {
    storedStyleId = null;
    _styleController.add(BoxEvent('themeStyle', null, true));
  }

  @override
  Stream<BoxEvent> watchThemeStyle() => _styleController.stream;

  void dispose() {
    _colorController.close();
    _styleController.close();
  }
}

void main() {
  tearDown(() {
    AppColors.applyPalette(
      AppPalette.from(
        style: AppThemeStyle.dark,
        primaryColor: ThemePresets.defaultBlue,
      ),
    );
  });

  group('ThemePresets & ThemeColorHelper', () {
    test('defaultBlue is first preset and matches original app blue', () {
      expect(
        ThemePresets.defaultBlue,
        const Color.fromARGB(255, 11, 96, 152),
      );
      expect(ThemePresets.options.first.isDefault, isTrue);
      expect(ThemePresets.options.first.color, ThemePresets.defaultBlue);
      expect(ThemePresets.isDefaultColor(ThemePresets.defaultBlue), isTrue);
    });

    test('labelForColor identifies default, presets, and custom colors', () {
      expect(
        ThemePresets.labelForColor(ThemePresets.defaultBlue),
        'Ocean Blue (Default)',
      );
      expect(
        ThemePresets.labelForColor(const Color(0xFF059669)),
        'Emerald',
      );
      expect(
        ThemePresets.labelForColor(const Color(0xFF123456)),
        'Custom',
      );
    });

    test('normalizeForDarkTheme darkens overly bright colors and preserves presets', () {
      for (final option in ThemePresets.options) {
        expect(
          ThemeColorHelper.normalizeForDarkTheme(option.color).toARGB32(),
          option.color.toARGB32(),
        );
      }

      for (final bright in const [
        Color(0xFFFFFFFF),
        Color(0xFFFFFF00),
        Color(0xFF00FFFF),
        Color(0xFF00FF00),
        Color(0xFFFFD1DC),
      ]) {
        final adjusted = ThemeColorHelper.normalizeForDarkTheme(bright);
        expect(
          adjusted.computeLuminance(),
          lessThanOrEqualTo(ThemeColorHelper.maxPrimaryLuminance),
        );
        expect(
          ThemeColorHelper.wasAdjustedForDarkTheme(bright, adjusted),
          isTrue,
        );
      }
    });

    test('ThemeColorHelper derives transparent and loading colors', () {
      const base = ThemePresets.defaultBlue;
      expect(ThemeColorHelper.transparentFor(base).a, closeTo(160 / 255, 0.01));
      final loading = ThemeColorHelper.loadingIndicatorFor(base);
      expect(
        HSLColor.fromColor(loading).lightness,
        greaterThan(HSLColor.fromColor(base).lightness),
      );
    });
  });

  group('AppThemeStyle & AppPalette', () {
    test('AppThemeStyle.dark is default and fromStorage falls back to dark', () {
      expect(AppThemeStyle.dark.isDefault, isTrue);
      expect(AppThemeStyle.fromStorage(null), AppThemeStyle.dark);
      expect(AppThemeStyle.fromStorage('unknown'), AppThemeStyle.dark);
      expect(AppThemeStyle.fromStorage('light'), AppThemeStyle.light);
      expect(AppThemeStyle.fromStorage('pure_dark'), AppThemeStyle.pureDark);
      expect(AppThemeStyle.fromStorage('tinted'), AppThemeStyle.tinted);
    });

    test('AppPalette builds distinct light, dark, pureDark, and tinted palettes', () {
      const emerald = Color(0xFF059669);
      const rose = Color(0xFFE11D48);

      final light = AppPalette.from(
        style: AppThemeStyle.light,
        primaryColor: emerald,
      );
      final dark = AppPalette.from(
        style: AppThemeStyle.dark,
        primaryColor: emerald,
      );
      final pureDark = AppPalette.from(
        style: AppThemeStyle.pureDark,
        primaryColor: emerald,
      );
      final tintedEmerald = AppPalette.from(
        style: AppThemeStyle.tinted,
        primaryColor: emerald,
      );
      final tintedRose = AppPalette.from(
        style: AppThemeStyle.tinted,
        primaryColor: rose,
      );

      expect(light.brightness, Brightness.light);
      expect(light.bg.computeLuminance(), greaterThan(0.7));
      expect(light.text.computeLuminance(), lessThan(0.1));

      expect(dark.brightness, Brightness.dark);
      expect(dark.bg, const Color(0xFF191919));

      expect(pureDark.brightness, Brightness.dark);
      expect(pureDark.bg, const Color(0xFF000000));

      expect(tintedEmerald.brightness, Brightness.dark);
      expect(tintedEmerald.bg, isNot(dark.bg));
      expect(tintedEmerald.bg, isNot(tintedRose.bg));
    });
  });

  group('ThemeCubit', () {
    late FakeUserStorageService storage;
    late ThemeCubit cubit;

    setUp(() {
      storage = FakeUserStorageService();
    });

    tearDown(() async {
      await cubit.close();
      storage.dispose();
    });

    test('defaults to Dark style and Ocean Blue when nothing is persisted', () {
      cubit = ThemeCubit(userStorage: storage);
      expect(cubit.state.style, AppThemeStyle.dark);
      expect(cubit.state.primaryColor, ThemePresets.defaultBlue);
      expect(cubit.state.isDefault, isTrue);
      expect(AppColors.primary, ThemePresets.defaultBlue);
      expect(AppColors.bg, const Color(0xFF191919));
    });

    test('restores persisted style and color on initialization', () {
      const emerald = Color(0xFF059669);
      storage.storedColorValue = emerald.toARGB32();
      storage.storedStyleId = AppThemeStyle.pureDark.id;

      cubit = ThemeCubit(userStorage: storage);
      expect(cubit.state.style, AppThemeStyle.pureDark);
      expect(cubit.state.primaryColor, emerald);
      expect(cubit.state.isDefault, isFalse);
      expect(AppColors.primary, emerald);
      expect(AppColors.bg, const Color(0xFF000000));
    });

    test('selectColor darkens bright colors and persists normalized color', () async {
      cubit = ThemeCubit(userStorage: storage);
      const brightYellow = Color(0xFFFFFF00);

      await cubit.selectColor(brightYellow);
      expect(
        cubit.state.primaryColor.computeLuminance(),
        lessThanOrEqualTo(ThemeColorHelper.maxPrimaryLuminance),
      );
      expect(cubit.state.primaryColor.toARGB32(), isNot(brightYellow.toARGB32()));
      expect(storage.storedColorValue, cubit.state.primaryColor.toARGB32());
    });

    test('selectStyle updates theme style and resetToDefault restores Dark + Ocean Blue', () async {
      cubit = ThemeCubit(userStorage: storage);
      const violet = Color(0xFF7C3AED);

      await cubit.selectStyle(AppThemeStyle.light);
      expect(cubit.state.style, AppThemeStyle.light);
      expect(storage.storedStyleId, 'light');
      expect(cubit.state.isDefault, isFalse);
      expect(AppColors.palette.brightness, Brightness.light);

      await cubit.selectColor(violet);
      await cubit.selectStyle(AppThemeStyle.tinted);
      expect(cubit.state.primaryColor, violet);
      expect(cubit.state.style, AppThemeStyle.tinted);
      expect(storage.storedColorValue, violet.toARGB32());
      expect(storage.storedStyleId, 'tinted');

      await cubit.resetToDefault();
      expect(cubit.state.style, AppThemeStyle.dark);
      expect(cubit.state.primaryColor, ThemePresets.defaultBlue);
      expect(cubit.state.isDefault, isTrue);
      expect(storage.storedColorValue, isNull);
      expect(storage.storedStyleId, isNull);
      expect(AppColors.primary, ThemePresets.defaultBlue);
      expect(AppColors.bg, const Color(0xFF191919));
    });
  });

  group('Themes UI', () {
    late FakeUserStorageService storage;
    late ThemeCubit cubit;

    setUp(() {
      storage = FakeUserStorageService();
      cubit = ThemeCubit(userStorage: storage);
    });

    tearDown(() async {
      await cubit.close();
      storage.dispose();
    });

    Widget wrapWithTheme(Widget child) {
      return BlocProvider.value(
        value: cubit,
        child: BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, state) {
            return MaterialApp(
              theme: AppTheme.buildTheme(
                style: state.style,
                primaryColor: state.primaryColor,
              ),
              home: child,
            );
          },
        ),
      );
    }

    testWidgets('ThemesSettingsItem displays current theme and navigates to ThemesView', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(const Scaffold(body: ThemesSettingsItem())),
      );

      expect(find.text('Themes'), findsOneWidget);
      expect(find.text('Dark · Ocean Blue (Default)'), findsOneWidget);

      await tester.tap(find.text('Themes'));
      await tester.pumpAndSettle();

      expect(find.byType(ThemesView), findsOneWidget);
      expect(find.text('Appearance'), findsOneWidget);
      expect(find.text('Light'), findsOneWidget);
      expect(find.text('Pure Dark'), findsOneWidget);
      expect(find.text('Tinted'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Primary Color'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(find.text('Primary Color'), findsOneWidget);
      expect(find.text('Ocean Blue'), findsOneWidget);
      expect(find.text('Default'), findsOneWidget);
    });

    testWidgets('selecting style, preset, and resetting updates state and preview', (tester) async {
      await tester.pumpWidget(wrapWithTheme(const ThemesView()));

      expect(find.byTooltip('Reset to Default'), findsNothing);

      await tester.tap(find.text('Pure Dark'));
      await tester.pumpAndSettle();
      expect(cubit.state.style, AppThemeStyle.pureDark);
      expect(find.byTooltip('Reset to Default'), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(ThemePreviewCard),
          matching: find.text('Pure Dark'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.text('Light'));
      await tester.pumpAndSettle();
      expect(cubit.state.style, AppThemeStyle.light);

      await tester.tap(find.text('Tinted'));
      await tester.pumpAndSettle();
      expect(cubit.state.style, AppThemeStyle.tinted);

      await tester.scrollUntilVisible(
        find.text('Emerald'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Emerald'));
      await tester.pumpAndSettle();

      expect(cubit.state.primaryColor, const Color(0xFF059669));
      expect(cubit.state.selectedLabel, 'Emerald');
      expect(find.byTooltip('Reset to Default'), findsOneWidget);

      await tester.scrollUntilVisible(
        find.text('Preview'),
        -150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();
      expect(
        find.descendant(
          of: find.byType(ThemePreviewCard),
          matching: find.text('Emerald'),
        ),
        findsOneWidget,
      );

      await tester.tap(find.byTooltip('Reset to Default'));
      await tester.pumpAndSettle();

      expect(cubit.state.style, AppThemeStyle.dark);
      expect(cubit.state.primaryColor, ThemePresets.defaultBlue);
      expect(find.byTooltip('Reset to Default'), findsNothing);
    });

    testWidgets('Custom Color opens picker dialog and applies custom color', (tester) async {
      await tester.pumpWidget(wrapWithTheme(const ThemesView()));

      await tester.scrollUntilVisible(
        find.text('Custom Color'),
        150,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('Custom Color'));
      await tester.pumpAndSettle();

      expect(find.byType(ThemeColorPickerDialog), findsOneWidget);

      await tester.tap(find.text('Apply'));
      await tester.pumpAndSettle();

      expect(find.byType(ThemeColorPickerDialog), findsNothing);
    });

    testWidgets('const Settings sections update live when theme style changes', (tester) async {
      await tester.pumpWidget(
        wrapWithTheme(
          const Scaffold(
            body: SingleChildScrollView(
              child: Column(
                children: [
                  SettingsSection(
                    title: 'Personalization',
                    child: CustomSettingsTile(
                      icon: FontAwesomeIcons.palette,
                      title: 'Pinned Categories',
                      subtitle: 'Quick picks',
                    ),
                  ),
                  SettingsSection(
                    title: 'Security & Data',
                    child: CustomSettingsTile(
                      icon: FontAwesomeIcons.lock,
                      title: 'Security',
                      subtitle: 'PIN lock',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );

      Color sectionBg(String title) {
        final sectionFinder = find.ancestor(
          of: find.text(title),
          matching: find.byType(SettingsSection),
        );
        final container = tester.widget<Container>(
          find.descendant(
            of: sectionFinder,
            matching: find.byType(Container),
          ).first,
        );
        return (container.decoration! as BoxDecoration).color!;
      }

      expect(sectionBg('Personalization'), const Color.fromARGB(255, 48, 48, 48));
      expect(sectionBg('Security & Data'), const Color.fromARGB(255, 48, 48, 48));

      await cubit.selectStyle(AppThemeStyle.light);
      await tester.pumpAndSettle();

      expect(sectionBg('Personalization'), const Color(0xFFFFFFFF));
      expect(sectionBg('Security & Data'), const Color(0xFFFFFFFF));

      await cubit.selectStyle(AppThemeStyle.pureDark);
      await tester.pumpAndSettle();

      expect(sectionBg('Personalization'), const Color(0xFF0E0E0E));
      expect(sectionBg('Security & Data'), const Color(0xFF0E0E0E));
    });
  });
}
