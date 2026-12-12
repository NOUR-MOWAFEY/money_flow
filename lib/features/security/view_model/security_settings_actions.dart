import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/utils/show_toastification.dart';
import 'package:money_flow/features/security/data/models/pin_screen_mode.dart';
import 'package:money_flow/features/security/data/security_constants.dart';
import 'package:money_flow/features/security/view_model/security_settings_cubit/security_settings_cubit.dart';
import 'package:money_flow/features/security/views/pin_view.dart';

/// Handles user actions and navigation for the Security Settings screen.
abstract final class SecuritySettingsActions {
  static Future<void> handleAppLockToggle(
    BuildContext context,
    bool enable,
  ) async {
    final cubit = context.read<SecuritySettingsCubit>();

    if (enable) {
      final pin = await _pushPinView(context, mode: PinScreenMode.createPin);
      if (pin != null && pin.length == SecurityConstants.pinLength) {
        await cubit.enableAppLock(pin);
        if (context.mounted) {
          ShowToastification.success(context, 'App Lock enabled successfully');
        }
      }
      return;
    }

    final verifiedPin = await _pushPinView(
      context,
      mode: PinScreenMode.verifyPin,
      title: 'Confirm PIN to Disable',
    );
    if (verifiedPin != null) {
      await cubit.disableAppLock();
      if (context.mounted) {
        ShowToastification.success(context, 'App Lock disabled');
      }
    }
  }

  static Future<void> handleBiometricToggle(
    BuildContext context,
    bool enable,
  ) async {
    final cubit = context.read<SecuritySettingsCubit>();
    final success = await cubit.toggleBiometric(enable);
    if (!context.mounted) return;

    if (success) {
      ShowToastification.success(
        context,
        enable ? 'Biometric unlock enabled' : 'Biometric unlock disabled',
      );
    } else {
      ShowToastification.failure(
        context,
        'Biometric authentication cancelled or unavailable',
      );
    }
  }

  static Future<void> handleChangePin(BuildContext context) async {
    final cubit = context.read<SecuritySettingsCubit>();
    final newPin = await _pushPinView(context, mode: PinScreenMode.changePin);

    if (newPin != null && newPin.length == SecurityConstants.pinLength) {
      await cubit.updatePin(newPin);
      if (context.mounted) {
        ShowToastification.success(context, 'PIN changed successfully');
      }
    }
  }

  static Future<String?> _pushPinView(
    BuildContext context, {
    required PinScreenMode mode,
    String? title,
  }) {
    return Navigator.of(context, rootNavigator: true).push<String>(
      MaterialPageRoute(
        builder: (_) => PinView(mode: mode, title: title),
      ),
    );
  }
}
