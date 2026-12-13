import 'package:money_flow/l10n/app_localizations.dart';

enum PinnedCategoriesMode {
  pinned,
  mostUsed;

  String get label {
    switch (this) {
      case PinnedCategoriesMode.pinned:
        return 'Pinned';
      case PinnedCategoriesMode.mostUsed:
        return 'Most Used';
    }
  }

  String localizedLabel(AppLocalizations l10n) {
    return switch (this) {
      PinnedCategoriesMode.pinned => l10n.pinnedModeLabel,
      PinnedCategoriesMode.mostUsed => l10n.mostUsedModeLabel,
    };
  }
}
