import 'package:flutter/services.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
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
        'PINs do not match. Try again.',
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
        await triggerError('Current PIN is incorrect');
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
        'PINs do not match. Try again.',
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
      await triggerError('Incorrect PIN');
    }
  }

  void _finishSuccess(String pin) {
    HapticFeedback.mediumImpact();
    onSuccessCallback(pin);
  }

  String get stepTitle {
    final lengthLabel = SecurityConstants.pinLengthLabel(pinLength);
    return switch (mode) {
      PinScreenMode.createPin =>
        _currentStep == 0 ? 'Create $lengthLabel PIN' : 'Confirm Your PIN',
      PinScreenMode.changePin => switch (_currentStep) {
        0 => 'Enter Current PIN',
        1 => 'Enter New $lengthLabel PIN',
        _ => 'Confirm New PIN',
      },
      PinScreenMode.verifyPin => customTitle ?? 'Enter Your PIN',
    };
  }

  String get stepSubtitle {
    final lengthLabel = SecurityConstants.pinLengthLabel(pinLength);
    return switch (mode) {
      PinScreenMode.createPin =>
        _currentStep == 0
            ? 'Set a $lengthLabel PIN to secure your financial data'
            : 'Re-enter your $lengthLabel PIN to confirm',
      PinScreenMode.changePin => switch (_currentStep) {
        0 => 'Enter your existing $lengthLabel PIN to continue',
        1 => 'Choose a new $lengthLabel security PIN',
        _ => 'Re-enter your new $lengthLabel PIN to confirm',
      },
      PinScreenMode.verifyPin =>
        'Enter your $lengthLabel PIN to authorize this action',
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
