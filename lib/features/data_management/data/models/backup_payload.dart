import 'package:money_flow/features/data_management/data/models/backup_type.dart';
import 'package:money_flow/features/data_management/data/models/pinned_categories_backup_data.dart';
import 'package:money_flow/features/budget/data/models/budget_model.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/environments/data/models/environment_expense_model.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/settings/data/models/app_language.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/data/models/recurring_transaction_model.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/models/user_model.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class PickedBackupFile {
  final String content;
  final String fileName;
  final int? sizeBytes;

  const PickedBackupFile({
    required this.content,
    required this.fileName,
    this.sizeBytes,
  });
}

class BackupDataPayload {
  final String appName;
  final int version;
  final DateTime? exportDate;
  final Set<BackupType> availableTypes;
  final Map<BackupType, int> itemCounts;
  final List<TransactionModel> transactions;
  final List<CategoryModel> categories;
  final PinnedCategoriesBackupData? pinnedCategories;
  final List<BudgetModel> budgets;
  final List<RecurringTransactionModel> recurringTransactions;
  final List<EnvironmentModel> environments;
  final List<EnvironmentExpenseModel> environmentExpenses;
  final UserModel? userProfile;
  final bool? isBalanceHidden;
  final bool? isAutoShowKeyboardEnabled;
  final AppThemeStyle? themeStyle;
  final int? themePrimaryColorValue;
  final HomeWidgetSettings? homeWidgetSettings;
  final ReminderSettings? reminderSettings;
  final AppLanguage? appLanguage;
  final String? profileImageBase64;
  final String? profileImageExtension;
  final String? fileName;

  const BackupDataPayload({
    required this.appName,
    required this.version,
    this.exportDate,
    required this.availableTypes,
    required this.itemCounts,
    this.transactions = const [],
    this.categories = const [],
    this.pinnedCategories,
    this.budgets = const [],
    this.recurringTransactions = const [],
    this.environments = const [],
    this.environmentExpenses = const [],
    this.userProfile,
    this.isBalanceHidden,
    this.isAutoShowKeyboardEnabled,
    this.themeStyle,
    this.themePrimaryColorValue,
    this.homeWidgetSettings,
    this.reminderSettings,
    this.appLanguage,
    this.profileImageBase64,
    this.profileImageExtension,
    this.fileName,
  });

  int get totalItemsCount {
    return transactions.length +
        categories.length +
        countFor(BackupType.pinnedCategories) +
        budgets.length +
        recurringTransactions.length +
        environments.length +
        (userProfile != null ? 1 : 0);
  }

  int countFor(BackupType type) => itemCounts[type] ?? 0;
}
