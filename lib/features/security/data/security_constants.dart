/// Shared constants for the app security feature.
abstract final class SecurityConstants {
  /// Short PIN length option.
  static const int shortPinLength = 4;

  /// Default (standard) PIN length option.
  static const int defaultPinLength = 6;

  /// Supported PIN lengths in display order.
  static const List<int> supportedPinLengths = [
    shortPinLength,
    defaultPinLength,
  ];

  /// Normalizes any stored or passed length to a supported PIN length.
  static int normalizePinLength(int? length) =>
      length == shortPinLength ? shortPinLength : defaultPinLength;

  /// Human-readable PIN length label used in UI copy.
  static String pinLengthLabel(int length) => '$length-digit';
}
