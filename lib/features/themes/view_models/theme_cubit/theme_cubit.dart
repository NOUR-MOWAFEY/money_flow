import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/themes/data/theme_color_helper.dart';
import 'package:money_flow/features/themes/data/theme_presets.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_state.dart';

/// Manages the application's theme style and primary color, persisted via Hive.
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit({UserStorageService? userStorage})
    : userStorage = userStorage ?? HiveService.instance.userStorage,
      super(_readInitialState(userStorage ?? HiveService.instance.userStorage)) {
    _syncGlobalColors(state);
    _colorSubscription = this.userStorage.watchThemePrimaryColor().listen((_) {
      _reloadFromStorage();
    });
    _styleSubscription = this.userStorage.watchThemeStyle().listen((_) {
      _reloadFromStorage();
    });
  }

  final UserStorageService userStorage;
  StreamSubscription? _colorSubscription;
  StreamSubscription? _styleSubscription;

  static ThemeState _readInitialState(UserStorageService storage) {
    final style = storage.themeStyle;
    final storedValue = storage.themePrimaryColorValue;
    final color = storedValue == null
        ? ThemePresets.defaultBlue
        : ThemeColorHelper.normalizeForTheme(Color(storedValue), style.brightness);
    return ThemeState(primaryColor: color, style: style);
  }

  void _reloadFromStorage() {
    if (isClosed) return;
    final nextState = _readInitialState(userStorage);
    _syncGlobalColors(nextState);
    emit(nextState);
  }

  void _syncGlobalColors(ThemeState nextState) {
    AppColors.applyPalette(
      AppPalette.from(
        style: nextState.style,
        primaryColor: nextState.primaryColor,
      ),
    );
  }

  Future<void> selectColor(Color color) async {
    final normalized = ThemeColorHelper.normalizeForTheme(
      color,
      state.style.brightness,
    );
    final nextState = state.copyWith(primaryColor: normalized);
    _syncGlobalColors(nextState);
    emit(nextState);
    await userStorage.setThemePrimaryColorValue(normalized.toARGB32());
  }

  Future<void> selectStyle(AppThemeStyle style) async {
    if (state.style == style) return;
    final nextState = state.copyWith(style: style);
    _syncGlobalColors(nextState);
    emit(nextState);
    await userStorage.setThemeStyle(style);
  }

  Future<void> resetToDefault() async {
    const nextState = ThemeState(
      primaryColor: ThemePresets.defaultBlue,
      style: AppThemeStyle.dark,
    );
    _syncGlobalColors(nextState);
    emit(nextState);
    await Future.wait([
      userStorage.resetThemePrimaryColor(),
      userStorage.resetThemeStyle(),
    ]);
  }

  @override
  Future<void> close() {
    _colorSubscription?.cancel();
    _styleSubscription?.cancel();
    return super.close();
  }
}
