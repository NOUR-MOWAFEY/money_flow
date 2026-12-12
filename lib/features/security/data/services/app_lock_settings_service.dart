import 'package:hive/hive.dart';
import 'package:money_flow/features/security/data/security_constants.dart';

/// Preferences for the app lock feature, stored in their own Hive box.
/// Separate from PinService (which stores the actual PIN hash in
/// flutter_secure_storage) since these are non-sensitive preferences.
class AppLockSettingsService {
  static const String boxName = 'app_lock_settings';
  static const String _appLockEnabledKey = 'appLockEnabled';
  static const String _biometricEnabledKey = 'biometricEnabled';
  static const String _pinLengthKey = 'pinLength';

  /// Call once during app startup before accessing settings.
  static Future<void> init() async {
    await Hive.openBox<dynamic>(boxName);
  }

  Box<dynamic> get _box => Hive.box<dynamic>(boxName);

  bool isAppLockEnabled() {
    return (_box.get(_appLockEnabledKey, defaultValue: false) as bool?) ??
        false;
  }

  Future<void> setAppLockEnabled(bool value) async {
    await _box.put(_appLockEnabledKey, value);
  }

  bool isBiometricEnabled() {
    return (_box.get(_biometricEnabledKey, defaultValue: false) as bool?) ??
        false;
  }

  Future<void> setBiometricEnabled(bool value) async {
    await _box.put(_biometricEnabledKey, value);
  }

  int getPinLength() {
    final stored = _box.get(_pinLengthKey);
    return SecurityConstants.normalizePinLength(stored is int ? stored : null);
  }

  Future<void> setPinLength(int length) async {
    await _box.put(
      _pinLengthKey,
      SecurityConstants.normalizePinLength(length),
    );
  }

  /// Resets all app lock preferences back to their defaults.
  Future<void> reset() async {
    if (!Hive.isBoxOpen(boxName)) return;
    await _box.clear();
  }
}
