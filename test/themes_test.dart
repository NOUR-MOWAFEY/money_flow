import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_theme.dart';
import 'package:money_flow/core/services/storage/user_storage_service.dart';
import 'package:money_flow/features/settings/views/widgets/themes_settings_item.dart';
import 'package:money_flow/features/themes/data/theme_color_helper.dart';
import 'package:money_flow/features/themes/data/theme_presets.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_state.dart';
import 'package:money_flow/features/themes/views/themes_view.dart';
import 'package:money_flow/features/themes/views/widgets/theme_color_picker_dialog.dart';
import 'package:money_flow/features/themes/views/widgets/theme_preview_card.dart';

class FakeUserStorageService extends UserStorageService {
  int? storedColorValue;
  final _controller = StreamController<BoxEvent>.broadcast();

  @override
  int? get themePrimaryColorValue => storedColorValue;

  @override
  Future<void> setThemePrimaryColorValue(int colorValue) async {
    storedColorValue = colorValue;
    _controller.add(BoxEvent('themePrimaryColor', colorValue, false));
  }

  @override
  Future<void> resetThemePrimaryColor() async {
    storedColorValue = null;
    _controller.add(BoxEvent('themePrimaryColor', null, true));
  }

  @override
  Stream<BoxEvent> watchThemePrimaryColor() => _controller.stream;

  void dispose() {
    _controller.close();
  }
}

void main() {
  tearDown(() {
    AppColors.primary = ThemePresets.defaultBlue;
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

    test('defaults to Ocean Blue when no color is persisted', () {
      cubit = ThemeCubit(userStorage: storage);
      expect(cubit.state.primaryColor, ThemePresets.defaultBlue);
      expect(cubit.state.isDefault, isTrue);
      expect(AppColors.primary, ThemePresets.defaultBlue);
    });

    test('restores persisted color on initialization', () {
      const emerald = Color(0xFF059669);
      storage.storedColorValue = emerald.toARGB32();

      cubit = ThemeCubit(userStorage: storage);
      expect(cubit.state.primaryColor, emerald);
      expect(cubit.state.isDefault, isFalse);
      expect(AppColors.primary, emerald);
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

    test('selectColor persists color and resetToDefault clears it', () async {
      cubit = ThemeCubit(userStorage: storage);
      const violet = Color(0xFF7C3AED);

      await cubit.selectColor(violet);
      expect(cubit.state.primaryColor, violet);
      expect(storage.storedColorValue, violet.toARGB32());
      expect(AppColors.primary, violet);

      await cubit.resetToDefault();
      expect(cubit.state.primaryColor, ThemePresets.defaultBlue);
      expect(storage.storedColorValue, isNull);
      expect(AppColors.primary, ThemePresets.defaultBlue);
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
              theme: AppTheme.mainTheme(primaryColor: state.primaryColor),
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
      expect(find.text('Ocean Blue (Default)'), findsOneWidget);

      await tester.tap(find.text('Themes'));
      await tester.pumpAndSettle();

      expect(find.byType(ThemesView), findsOneWidget);
      expect(find.text('Primary Color'), findsOneWidget);
      expect(find.text('Ocean Blue'), findsOneWidget);
      expect(find.text('Default'), findsOneWidget);
    });

    testWidgets('selecting preset and resetting updates state and preview', (tester) async {
      await tester.pumpWidget(wrapWithTheme(const ThemesView()));

      expect(find.byTooltip('Reset to Default'), findsNothing);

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
  });
}
