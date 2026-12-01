import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/services/hive_service.dart';

/// Manages the preference for automatically showing the keyboard on Add Transaction.
class AutoKeyboardCubit extends Cubit<bool> {
  final UserStorageService userStorage;
  StreamSubscription? _subscription;

  AutoKeyboardCubit({UserStorageService? userStorage})
      : userStorage = userStorage ?? HiveService.instance.userStorage,
        super(
          (userStorage ?? HiveService.instance.userStorage)
              .isAutoShowKeyboardEnabled,
        ) {
    _subscription = this.userStorage.watchAutoShowKeyboard().listen((_) {
      if (!isClosed) {
        emit(this.userStorage.isAutoShowKeyboardEnabled);
      }
    });
  }

  Future<void> setEnabled(bool enabled) async {
    emit(enabled);
    await userStorage.setAutoShowKeyboardEnabled(enabled);
  }

  Future<void> toggle() => setEnabled(!state);

  @override
  Future<void> close() {
    _subscription?.cancel();
    return super.close();
  }
}
