import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';

enum BackupType {
  transactions,
  categories,
  pinnedCategories,
  budgets,
  recurringTransactions,
  environments,
  userProfile,
}

extension BackupTypeExtension on BackupType {
  String get title {
    switch (this) {
      case BackupType.transactions:
        return 'Transactions';
      case BackupType.categories:
        return 'Categories';
      case BackupType.pinnedCategories:
        return 'Pinned Categories';
      case BackupType.budgets:
        return 'Budgets';
      case BackupType.recurringTransactions:
        return 'Recurring Transactions';
      case BackupType.environments:
        return 'Environments';
      case BackupType.userProfile:
        return 'Profile & Settings';
    }
  }

  int get count {
    switch (this) {
      case BackupType.transactions:
        return HiveService.instance.getTransactions().length;
      case BackupType.categories:
        return HiveService.instance.getCategories().length;
      case BackupType.pinnedCategories:
        final storage = HiveService.instance.pinnedCategoriesStorage;
        final refsCount = storage.getPinnedRefs().length;
        if (storage.getMode() == PinnedCategoriesMode.mostUsed &&
            refsCount == 0) {
          return 1;
        }
        return refsCount;
      case BackupType.budgets:
        return HiveService.instance.getBudgets().length;
      case BackupType.recurringTransactions:
        return HiveService.instance.getRecurringTransactions().length;
      case BackupType.environments:
        return HiveService.instance.getEnvironments().length;
      case BackupType.userProfile:
        return HiveService.getUserModel() != null ? 1 : 0;
    }
  }

  String get keyName {
    switch (this) {
      case BackupType.transactions:
        return 'transactions';
      case BackupType.categories:
        return 'categories';
      case BackupType.pinnedCategories:
        return 'pinned_categories';
      case BackupType.budgets:
        return 'budgets';
      case BackupType.recurringTransactions:
        return 'recurring_transactions';
      case BackupType.environments:
        return 'environments';
      case BackupType.userProfile:
        return 'user_profile';
    }
  }
}
