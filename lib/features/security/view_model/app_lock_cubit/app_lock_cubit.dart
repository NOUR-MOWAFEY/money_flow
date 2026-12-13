import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/security/data/services/app_lock_settings_service.dart';
import 'package:money_flow/features/security/data/services/biometric_service.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';

part 'app_lock_state.dart';

/// Coordinates app lock gate state and PIN/biometric unlock attempts.
class AppLockCubit extends Cubit<AppLockState> {
  AppLockCubit({
    required this.pinService,
    required this.biometricService,
    required this.settingsService,
  }) : super(
         settingsService.isAppLockEnabled()
             ? AppLockLocked()
             : AppLockUnlocked(),
       );

  final PinService pinService;
  final BiometricService biometricService;
  final AppLockSettingsService settingsService;

  bool _isAuthenticatingWithBiometrics = false;

  bool get isBiometricEnabled => settingsService.isBiometricEnabled();
  int get pinLength => settingsService.getPinLength();

  /// Attempts biometric unlock if no biometric prompt is already active.
  Future<void> unlockWithBiometrics() async {
    if (_isAuthenticatingWithBiometrics) return;
    _isAuthenticatingWithBiometrics = true;

    try {
      final success = await biometricService.authenticate();
      if (success && !isClosed) {
        emit(AppLockUnlocked());
      }
    } catch (_) {
      // Fall back silently to PIN entry when biometric prompt fails or cancels.
    } finally {
      _isAuthenticatingWithBiometrics = false;
    }
  }

  /// Attempts PIN unlock — the fallback path, always available.
  Future<void> unlockWithPin(String pin) async {
    final isCorrect = await pinService.verifyPin(pin);
    if (isClosed) return;

    if (isCorrect) {
      emit(AppLockUnlocked());
    } else {
      emit(AppLockError(currentAppLocalizations().secIncorrectPinError));
      emit(AppLockLocked());
    }
  }
}
