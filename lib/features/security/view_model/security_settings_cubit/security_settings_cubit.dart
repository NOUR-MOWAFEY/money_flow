import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/features/security/data/security_constants.dart';
import 'package:money_flow/features/security/data/services/app_lock_settings_service.dart';
import 'package:money_flow/features/security/data/services/biometric_service.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';
import 'package:money_flow/features/security/view_model/security_settings_cubit/security_settings_state.dart';

class SecuritySettingsCubit extends Cubit<SecuritySettingsState> {
  SecuritySettingsCubit({
    required this.pinService,
    required this.biometricService,
    required this.settingsService,
  }) : super(const SecuritySettingsState()) {
    loadSettings(showLoading: true);
  }

  final PinService pinService;
  final BiometricService biometricService;
  final AppLockSettingsService settingsService;

  Future<void> loadSettings({bool showLoading = false}) async {
    if (showLoading) {
      emit(state.copyWith(isLoading: true));
    }

    final isLockEnabled = settingsService.isAppLockEnabled();
    final isBioEnabled = settingsService.isBiometricEnabled();
    final pinLength = settingsService.getPinLength();
    final isBioSupported = await biometricService.isDeviceSupported();
    final hasPin = await pinService.hasPin();
    if (isClosed) return;

    emit(
      state.copyWith(
        isAppLockEnabled: isLockEnabled,
        isBiometricEnabled: isBioEnabled,
        isBiometricSupported: isBioSupported,
        hasPin: hasPin,
        pinLength: pinLength,
        isLoading: false,
      ),
    );
  }

  Future<void> setPinLength(int length) async {
    await settingsService.setPinLength(
      SecurityConstants.normalizePinLength(length),
    );
    await loadSettings();
  }

  Future<void> enableAppLock(String pin, {int? pinLength}) async {
    await pinService.setPin(pin);
    await settingsService.setPinLength(pinLength ?? pin.length);
    await settingsService.setAppLockEnabled(true);
    await loadSettings();
  }

  Future<void> updatePin(String newPin, {int? pinLength}) async {
    await pinService.setPin(newPin);
    if (pinLength != null) {
      await settingsService.setPinLength(pinLength);
    }
    await loadSettings();
  }

  Future<void> disableAppLock() async {
    await pinService.clearPin();
    await settingsService.setAppLockEnabled(false);
    await settingsService.setBiometricEnabled(false);
    await loadSettings();
  }

  Future<bool> toggleBiometric(bool enable) async {
    if (enable) {
      final authenticated = await biometricService.authenticate();
      if (!authenticated) {
        return false;
      }
    }
    await settingsService.setBiometricEnabled(enable);
    await loadSettings();
    return true;
  }
}
