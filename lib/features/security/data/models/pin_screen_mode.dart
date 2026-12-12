/// Supported flows for the PIN setup/verification screen.
enum PinScreenMode {
  createPin,
  changePin,
  verifyPin;

  /// Default app bar title for this PIN flow.
  String get appBarTitle => switch (this) {
    PinScreenMode.createPin => 'Set Up PIN',
    PinScreenMode.changePin => 'Change PIN',
    PinScreenMode.verifyPin => 'Verify PIN',
  };
}
