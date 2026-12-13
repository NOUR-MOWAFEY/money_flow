import 'package:money_flow/l10n/app_localizations.dart';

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

  /// Localized app bar title for this PIN flow.
  String localizedAppBarTitle(AppLocalizations l10n) => switch (this) {
    PinScreenMode.createPin => l10n.secSetUpPinTitle,
    PinScreenMode.changePin => l10n.secChangePin,
    PinScreenMode.verifyPin => l10n.secVerifyPinTitle,
  };
}
