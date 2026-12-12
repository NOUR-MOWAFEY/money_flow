import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:money_flow/features/security/data/security_constants.dart';
import 'package:money_flow/features/security/view_model/lock_shake_animation.dart';

/// Shared PIN-entry controller managing digit input, haptics, error message
/// display, and the wrong-attempt shake animation.
///
/// Subclasses can override [handlePinCompleted] for multi-step flows, or callers
/// can provide [onPinCompleted] directly for single-step verification.
class PinInputController extends ChangeNotifier {
  PinInputController({
    required TickerProvider vsync,
    int pinLength = SecurityConstants.defaultPinLength,
    this.onPinCompleted,
  }) : _pinLength = SecurityConstants.normalizePinLength(pinLength),
       _shakeController = AnimationController(
         duration: const Duration(milliseconds: 400),
         vsync: vsync,
       ) {
    _shakeAnimation = buildShakeAnimation(_shakeController);
  }

  int _pinLength;
  int get pinLength => _pinLength;
  final FutureOr<void> Function(String pin)? onPinCompleted;

  final AnimationController _shakeController;
  late final Animation<double> _shakeAnimation;
  Animation<double> get shakeAnimation => _shakeAnimation;

  String _pin = '';
  String get pin => _pin;

  String _errorMessage = '';
  String get errorMessage => _errorMessage;

  bool _isSubmitting = false;
  bool _isHandlingError = false;
  bool _isDisposed = false;

  bool get _isInputLocked => _isDisposed || _isSubmitting || _isHandlingError;

  /// Appends [digit] and triggers [handlePinCompleted] once [pinLength] is reached.
  void onDigit(String digit) {
    if (_isInputLocked || _pin.length >= pinLength) return;

    HapticFeedback.lightImpact();
    _errorMessage = '';
    _pin += digit;
    notifyListeners();

    if (_pin.length == pinLength) {
      _submitPin(_pin);
    }
  }

  /// Removes the last entered digit.
  void onBackspace() {
    if (_isInputLocked || _pin.isEmpty) return;

    HapticFeedback.selectionClick();
    _errorMessage = '';
    _pin = _pin.substring(0, _pin.length - 1);
    notifyListeners();
  }

  /// Clears all entered digits.
  void onClear() {
    if (_isInputLocked || _pin.isEmpty) return;

    HapticFeedback.selectionClick();
    _errorMessage = '';
    _pin = '';
    notifyListeners();
  }

  /// Clears entered digits immediately without animation (e.g. advancing steps).
  @protected
  void resetPin() {
    if (_isDisposed) return;
    _pin = '';
    _errorMessage = '';
    notifyListeners();
  }

  /// Updates the active PIN digit count (e.g. switching from current to new
  /// PIN length inside [PinScreenMode.changePin]).
  @protected
  void updatePinLength(int length) {
    _pinLength = length;
  }

  /// Hook invoked when [pinLength] digits have been entered.
  @protected
  Future<void> handlePinCompleted(String pin) async {
    await onPinCompleted?.call(pin);
  }

  Future<void> _submitPin(String pin) async {
    _isSubmitting = true;
    try {
      await handlePinCompleted(pin);
    } finally {
      _isSubmitting = false;
    }
  }

  /// Displays [message], plays the shake animation, and clears the PIN after a
  /// brief pause. Optional [onCleared] runs right before notifying listeners.
  Future<void> triggerError(String message, {VoidCallback? onCleared}) async {
    if (_isDisposed) return;

    _isHandlingError = true;
    HapticFeedback.vibrate();
    _errorMessage = message;
    notifyListeners();

    try {
      await _shakeController.forward(from: 0.0);
      await Future.delayed(const Duration(milliseconds: 300));
    } catch (_) {
      // Animation controller may be disposed mid-flight if the route pops.
    }

    if (_isDisposed) return;

    _pin = '';
    _errorMessage = '';
    _isHandlingError = false;
    onCleared?.call();
    notifyListeners();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _shakeController.dispose();
    super.dispose();
  }
}
