import 'package:money_flow/features/security/data/security_constants.dart';

class SecuritySettingsState {
  const SecuritySettingsState({
    this.isAppLockEnabled = false,
    this.isBiometricEnabled = false,
    this.isBiometricSupported = false,
    this.hasPin = false,
    this.pinLength = SecurityConstants.defaultPinLength,
    this.isLoading = false,
  });

  final bool isAppLockEnabled;
  final bool isBiometricEnabled;
  final bool isBiometricSupported;
  final bool hasPin;
  final int pinLength;
  final bool isLoading;

  SecuritySettingsState copyWith({
    bool? isAppLockEnabled,
    bool? isBiometricEnabled,
    bool? isBiometricSupported,
    bool? hasPin,
    int? pinLength,
    bool? isLoading,
  }) {
    return SecuritySettingsState(
      isAppLockEnabled: isAppLockEnabled ?? this.isAppLockEnabled,
      isBiometricEnabled: isBiometricEnabled ?? this.isBiometricEnabled,
      isBiometricSupported: isBiometricSupported ?? this.isBiometricSupported,
      hasPin: hasPin ?? this.hasPin,
      pinLength: pinLength ?? this.pinLength,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
