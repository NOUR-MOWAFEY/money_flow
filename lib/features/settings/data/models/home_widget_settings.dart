import 'package:money_flow/l10n/app_localizations.dart';

/// Controls how tapping one of the 4 quick-amount chips behaves on the Quick Add widget.
enum HomeWidgetAmountMode {
  additive('Add (+)'),
  exact('Set');

  const HomeWidgetAmountMode(this.label);

  final String label;

  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      HomeWidgetAmountMode.additive => l10n.widgetAddModeLabel,
      HomeWidgetAmountMode.exact => l10n.widgetSetModeLabel,
    };
  }
}

/// Configuration for the Quick Add home screen widget.
class HomeWidgetSettings {
  const HomeWidgetSettings({
    this.quickAmounts = defaultQuickAmounts,
    this.amountMode = HomeWidgetAmountMode.additive,
  });

  static const int quickAmountsCount = 4;
  static const List<double> defaultQuickAmounts = [5, 10, 20, 50];

  final List<double> quickAmounts;
  final HomeWidgetAmountMode amountMode;

  /// Returns a normalized list of exactly [quickAmountsCount] positive amounts.
  List<double> get normalizedAmounts {
    final result = <double>[];
    for (var i = 0; i < quickAmountsCount; i++) {
      final candidate = i < quickAmounts.length
          ? quickAmounts[i]
          : defaultQuickAmounts[i];
      result.add(candidate > 0 ? candidate : defaultQuickAmounts[i]);
    }
    return result;
  }

  HomeWidgetSettings copyWith({
    List<double>? quickAmounts,
    HomeWidgetAmountMode? amountMode,
  }) {
    return HomeWidgetSettings(
      quickAmounts: quickAmounts ?? this.quickAmounts,
      amountMode: amountMode ?? this.amountMode,
    );
  }

  /// Formats an amount cleanly for widget chips (drops `.00` for whole numbers).
  static String formatChipAmount(double value) {
    if (value == value.roundToDouble()) {
      return value.toInt().toString();
    }
    final formatted = value.toStringAsFixed(2);
    return formatted.replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
