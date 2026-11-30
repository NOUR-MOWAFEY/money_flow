import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/services/hive_service.dart';

/// Manages balance visibility / privacy toggle state across the application.
class BalanceVisibilityCubit extends Cubit<bool> {
  final UserStorageService userStorage;
  StreamSubscription? _subscription;

  BalanceVisibilityCubit({UserStorageService? userStorage})
      : userStorage = userStorage ?? HiveService.instance.userStorage,
        super(
          (userStorage ?? HiveService.instance.userStorage).isBalanceHidden,
        ) {
    _subscription = this.userStorage.watchBalanceHidden().listen((_) {
      if (!isClosed) {
        emit(this.userStorage.isBalanceHidden);
      }
    });
  }

  /// Toggles visibility and persists user preference.
  Future<void> toggle() async {
    final next = !state;
    emit(next);
    await userStorage.setBalanceHidden(next);
  }

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
