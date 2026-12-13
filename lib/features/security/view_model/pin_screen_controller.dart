import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/security/data/models/pin_screen_mode.dart';
import 'package:money_flow/features/security/data/security_constants.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';
import 'package:money_flow/features/security/view_model/pin_input_controller.dart';

/// Multi-step PIN controller for creating, changing, or verifying a PIN.
class PinScreenController extends PinInputController {
  PinScreenController({
    required super.vsync,
    required this.mode,
    this.customTitle,
    super.pinLength = SecurityConstants.defaultPinLength,
    int? targetPinLength,
    required this.onSuccessCallback,
    PinService? pinService,
  }) : _targetPinLength = targetPinLength ?? pinLength,
       _pinService = pinService ?? PinService();

  final PinScreenMode mode;
  final String? customTitle;
  final int _targetPinLength;
  final ValueChanged<String> onSuccessCallback;
  final PinService _pinService;

  int _currentStep = 0;
  int get currentStep => _currentStep;

  String _firstNewPin = '';

  @override
  Future<void> handlePinCompleted(String pin) async {
    switch (mode) {
      case PinScreenMode.createPin:
        await _handleCreatePin(pin);
      case PinScreenMode.changePin:
        await _handleChangePin(pin);
      case PinScreenMode.verifyPin:
        await _handleVerifyPin(pin);
    }
  }

  Future<void> _handleCreatePin(String pin) async {
    if (_currentStep == 0) {
      _firstNewPin = pin;
      _currentStep = 1;
      resetPin();
      return;
    }

    if (pin == _firstNewPin) {
      _finishSuccess(pin);
    } else {
      await triggerError(
        currentAppLocalizations().secPinsDoNotMatchError,
        onCleared: () {
          _firstNewPin = '';
          _currentStep = 0;
        },
      );
    }
  }

  Future<void> _handleChangePin(String pin) async {
    if (_currentStep == 0) {
      final isCorrect = await _pinService.verifyPin(pin);
      if (isCorrect) {
        _currentStep = 1;
        updatePinLength(_targetPinLength);
        resetPin();
      } else {
        await triggerError(currentAppLocalizations().secCurrentPinIncorrectError);
      }
      return;
    }

    if (_currentStep == 1) {
      _firstNewPin = pin;
      _currentStep = 2;
      resetPin();
      return;
    }

    if (pin == _firstNewPin) {
      _finishSuccess(pin);
    } else {
      await triggerError(
        currentAppLocalizations().secPinsDoNotMatchError,
        onCleared: () {
          _firstNewPin = '';
          _currentStep = 1;
        },
      );
    }
  }

  Future<void> _handleVerifyPin(String pin) async {
    final isCorrect = await _pinService.verifyPin(pin);
    if (isCorrect) {
      _finishSuccess(pin);
    } else {
      await triggerError(currentAppLocalizations().secIncorrectPinError);
    }
  }

  void _finishSuccess(String pin) {
    HapticFeedback.mediumImpact();
    onSuccessCallback(pin);
  }

  String get stepTitle {
    final l10n = currentAppLocalizations();
    final lengthLabel = l10n.secDigitsShort(pinLength);
    return switch (mode) {
      PinScreenMode.createPin =>
        _currentStep == 0
            ? l10n.secCreatePinStepTitle(lengthLabel)
            : l10n.secConfirmYourPinTitle,
      PinScreenMode.changePin => switch (_currentStep) {
        0 => l10n.secEnterCurrentPinTitle,
        1 => l10n.secEnterNewPinTitle(lengthLabel),
        _ => l10n.secConfirmNewPinTitle,
      },
      PinScreenMode.verifyPin => customTitle ?? l10n.secEnterYourPinTitle,
    };
  }

  String get stepSubtitle {
    final l10n = currentAppLocalizations();
    final lengthLabel = l10n.secDigitsShort(pinLength);
    return switch (mode) {
      PinScreenMode.createPin =>
        _currentStep == 0
            ? l10n.secCreatePinStepSubtitle(lengthLabel)
            : l10n.secConfirmPinStepSubtitle(lengthLabel),
      PinScreenMode.changePin => switch (_currentStep) {
        0 => l10n.secEnterCurrentPinSubtitle(lengthLabel),
        1 => l10n.secEnterNewPinSubtitle(lengthLabel),
        _ => l10n.secConfirmNewPinSubtitle(lengthLabel),
      },
      PinScreenMode.verifyPin => l10n.secVerifyPinSubtitle(lengthLabel),
    };
  }

  FaIconData get stepIcon => switch (mode) {
    PinScreenMode.createPin =>
      _currentStep == 0
          ? FontAwesomeIcons.shieldHalved
          : FontAwesomeIcons.circleCheck,
    PinScreenMode.changePin => switch (_currentStep) {
      0 => FontAwesomeIcons.lock,
      1 => FontAwesomeIcons.key,
      _ => FontAwesomeIcons.circleCheck,
    },
    PinScreenMode.verifyPin => FontAwesomeIcons.shieldHalved,
  };
}
