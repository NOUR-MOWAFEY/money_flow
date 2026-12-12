/// Shared constants for the app security feature.
abstract final class SecurityConstants {
  /// Number of digits required for the app lock PIN.
  static const int pinLength = 6;

  /// Human-readable PIN length label used in UI copy.
  static const String pinLengthLabel = '$pinLength-digit';
}
