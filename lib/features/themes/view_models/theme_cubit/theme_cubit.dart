import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/themes/data/theme_color_helper.dart';
import 'package:money_flow/features/themes/data/theme_presets.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_state.dart';

/// Manages the application's primary theme color and persists it via Hive.
class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit({UserStorageService? userStorage})
    : userStorage = userStorage ?? HiveService.instance.userStorage,
      super(
        ThemeState(
          primaryColor: _readInitialColor(
            userStorage ?? HiveService.instance.userStorage,
          ),
        ),
      ) {
    AppColors.primary = state.primaryColor;
    _subscription = this.userStorage.watchThemePrimaryColor().listen((_) {
      if (isClosed) return;
      final nextColor = _readInitialColor(this.userStorage);
      AppColors.primary = nextColor;
      emit(ThemeState(primaryColor: nextColor));
    });
  }

  final UserStorageService userStorage;
  StreamSubscription? _subscription;

  static Color _readInitialColor(UserStorageService storage) {
    final storedValue = storage.themePrimaryColorValue;
    if (storedValue == null) return ThemePresets.defaultBlue;
    return ThemeColorHelper.normalizeForDarkTheme(Color(storedValue));
  }

  Future<void> selectColor(Color color) async {
    final normalized = ThemeColorHelper.normalizeForDarkTheme(color);
    AppColors.primary = normalized;
    emit(ThemeState(primaryColor: normalized));
    await userStorage.setThemePrimaryColorValue(normalized.toARGB32());
  }

  Future<void> resetToDefault() async {
    AppColors.primary = ThemePresets.defaultBlue;
    emit(const ThemeState(primaryColor: ThemePresets.defaultBlue));
    await userStorage.resetThemePrimaryColor();
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
