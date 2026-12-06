import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/home_widget_service.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/view_model/home_widget_settings_cubit/home_widget_settings_state.dart';

class HomeWidgetSettingsCubit extends Cubit<HomeWidgetSettingsState> {
  HomeWidgetSettingsCubit([HiveService? hiveService])
    : _hive = hiveService ?? HiveService.instance,
      super(_buildState(hiveService ?? HiveService.instance)) {
    _subscriptions.addAll([
      _hive.pinnedCategoriesStorage.watchMode().listen((_) => reload()),
      _hive.pinnedCategoriesStorage.watchPinnedRefs().listen((_) => reload()),
      _hive.watchCategories().listen((_) => reload()),
      _hive.watchTransactions().listen((_) => reload()),
      HiveService.watchUserModel().listen((_) => reload()),
    ]);
  }

  final HiveService _hive;
  final List<StreamSubscription<dynamic>> _subscriptions = [];

  static HomeWidgetSettingsState _buildState(HiveService hive) {
    final snapshot = HomeWidgetService.instance.computeSnapshot(hive);
    return HomeWidgetSettingsState(
      settings: snapshot.settings,
      quickCategories: snapshot.quickCategories,
      pinnedMode: snapshot.pinnedMode,
      currency: snapshot.currency,
    );
  }

  void reload() {
    if (isClosed) return;
    emit(_buildState(_hive));
  }

  Future<void> updateQuickAmount(int index, double value) async {
    if (index < 0 || index >= HomeWidgetSettings.quickAmountsCount) return;
    if (value <= 0) return;

    final updatedAmounts = List<double>.from(state.settings.normalizedAmounts);
    updatedAmounts[index] = value;

    await _saveAndSync(state.settings.copyWith(quickAmounts: updatedAmounts));
  }

  Future<void> resetQuickAmounts() async {
    await _saveAndSync(
      state.settings.copyWith(
        quickAmounts: HomeWidgetSettings.defaultQuickAmounts,
      ),
    );
  }

  Future<void> setAmountMode(HomeWidgetAmountMode mode) async {
    if (state.settings.amountMode == mode) return;
    await _saveAndSync(state.settings.copyWith(amountMode: mode));
  }

  Future<void> _saveAndSync(HomeWidgetSettings updated) async {
    if (!isClosed) {
      emit(state.copyWith(settings: updated));
    }
    await _hive.userStorage.saveHomeWidgetSettings(updated);
    await HomeWidgetService.instance.syncWidgets();
  }

  @override
  Future<void> close() async {
    for (final sub in _subscriptions) {
      await sub.cancel();
    }
    return super.close();
  }
}
