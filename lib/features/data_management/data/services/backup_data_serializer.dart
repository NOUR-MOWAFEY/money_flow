import 'package:flutter/widgets.dart';
import 'package:money_flow/core/services/storage/pinned_categories_storage_service.dart';
import 'package:money_flow/core/utils/icon_resolver.dart';
import 'package:money_flow/features/budget/data/models/budget_model.dart';
import 'package:money_flow/features/budget/data/models/budget_period.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/data_management/data/models/pinned_categories_backup_data.dart';
import 'package:money_flow/features/environments/data/models/environment_expense_model.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/settings/data/models/app_language.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/pinned_category_ref.dart';
import 'package:money_flow/features/settings/data/models/recurring_transaction_model.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/models/user_model.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';

class BackupDataSerializer {
  const BackupDataSerializer._();

  static const String environmentExpensesKey = 'environment_expenses';

  static Map<String, dynamic> transactionToJson(TransactionModel transaction) {
    return {
      'id': transaction.id,
      'title': transaction.title,
      'amount': transaction.amount,
      'date': transaction.date.toIso8601String(),
      'isExpense': transaction.isExpense,
      'environmentId': transaction.environmentId,
    };
  }

  static TransactionModel transactionFromJson(Map<String, dynamic> json) {
    return TransactionModel(
      id: json['id'] as String?,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
      isExpense: json['isExpense'] as bool,
      environmentId: json['environmentId'] as String?,
    );
  }

  static Map<String, dynamic> categoryToJson(CategoryModel category) {
    return {
      'title': category.title,
      'iconCodePoint': category.icon.codePoint,
      'iconFontFamily': category.icon.fontFamily,
      'iconFontPackage': category.icon.fontPackage,
      'color': category.color.toARGB32(),
      'categoryType': category.categoryType.name,
    };
  }

  static CategoryModel categoryFromJson(Map<String, dynamic> json) {
    return CategoryModel(
      title: json['title'] as String,
      icon: IconResolver.resolve(json['iconCodePoint'] as int),
      color: Color(json['color'] as int),
      categoryType: CategoryType.values.byName(json['categoryType'] as String),
    );
  }

  static Map<String, dynamic> budgetToJson(BudgetModel budget) {
    return {
      'categoryTitle': budget.categoryTitle,
      'limitAmount': budget.limitAmount,
      'period': budget.period.name,
    };
  }

  static BudgetModel budgetFromJson(Map<String, dynamic> json) {
    return BudgetModel(
      categoryTitle: json['categoryTitle'] as String,
      limitAmount: (json['limitAmount'] as num).toDouble(),
      period: BudgetPeriod.values.byName(json['period'] as String),
    );
  }

  static Map<String, dynamic> recurringToJson(
    RecurringTransactionModel recurring,
  ) {
    return {
      'id': recurring.id,
      'title': recurring.title,
      'amount': recurring.amount,
      'type': recurring.type.name,
      'frequency': recurring.frequency.name,
      'startDate': recurring.startDate.toIso8601String(),
      'endDate': recurring.endDate?.toIso8601String(),
      'isActive': recurring.isActive,
      'categoryTitle': recurring.categoryTitle,
      'nextOccurrence': recurring.nextOccurrence?.toIso8601String(),
      'note': recurring.note,
    };
  }

  static RecurringTransactionModel recurringFromJson(
    Map<String, dynamic> json,
  ) {
    return RecurringTransactionModel(
      id:
          (json['id'] as String?) ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      type: CategoryType.values.byName(json['type'] as String),
      frequency: RecurrenceFrequency.values.byName(json['frequency'] as String),
      startDate: DateTime.parse(json['startDate'] as String),
      endDate: json['endDate'] != null
          ? DateTime.parse(json['endDate'] as String)
          : null,
      isActive: (json['isActive'] as bool?) ?? true,
      categoryTitle: json['categoryTitle'] as String?,
      nextOccurrence: json['nextOccurrence'] != null
          ? DateTime.parse(json['nextOccurrence'] as String)
          : null,
      note: json['note'] as String?,
    );
  }

  static Map<String, dynamic> environmentToJson(EnvironmentModel environment) {
    return {
      'id': environment.id,
      'name': environment.name,
      'description': environment.description,
      'initialAmount': environment.initialAmount,
      'currentBalance': environment.currentBalance,
      'isClosed': environment.isClosed,
      'createdAt': environment.createdAt.toIso8601String(),
      'colorValue': environment.colorValue,
      'iconCodePoint': environment.iconCodePoint,
      'deductedFromMain': environment.deductedFromMain,
    };
  }

  static EnvironmentModel environmentFromJson(Map<String, dynamic> json) {
    return EnvironmentModel(
      id:
          (json['id'] as String?) ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      name: json['name'] as String,
      description: (json['description'] as String?) ?? '',
      initialAmount: (json['initialAmount'] as num).toDouble(),
      currentBalance: (json['currentBalance'] as num).toDouble(),
      isClosed: (json['isClosed'] as bool?) ?? false,
      createdAt: DateTime.parse(json['createdAt'] as String),
      colorValue: (json['colorValue'] as num?)?.toInt() ?? 0xFF0B6098,
      iconCodePoint: (json['iconCodePoint'] as num?)?.toInt() ?? 0xe3ae,
      deductedFromMain: (json['deductedFromMain'] as bool?) ?? true,
    );
  }

  static Map<String, dynamic> environmentExpenseToJson(
    EnvironmentExpenseModel expense,
  ) {
    return {
      'id': expense.id,
      'environmentId': expense.environmentId,
      'title': expense.title,
      'amount': expense.amount,
      'date': expense.date.toIso8601String(),
    };
  }

  static EnvironmentExpenseModel environmentExpenseFromJson(
    Map<String, dynamic> json,
  ) {
    return EnvironmentExpenseModel(
      id:
          (json['id'] as String?) ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      environmentId: json['environmentId'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      date: DateTime.parse(json['date'] as String),
    );
  }

  static Map<String, dynamic> userToJson(
    UserModel user, {
    bool? isBalanceHidden,
    bool? isAutoShowKeyboardEnabled,
    AppThemeStyle? themeStyle,
    int? themePrimaryColorValue,
    HomeWidgetSettings? homeWidgetSettings,
    ReminderSettings? reminderSettings,
    AppLanguage? appLanguage,
    String? imageBase64,
    String? imageExtension,
  }) {
    final json = user.toJson();
    if (isBalanceHidden != null) {
      json['isBalanceHidden'] = isBalanceHidden;
    }
    if (isAutoShowKeyboardEnabled != null) {
      json['isAutoShowKeyboardEnabled'] = isAutoShowKeyboardEnabled;
    }
    if (themeStyle != null) {
      json['themeStyle'] = themeStyle.id;
    }
    if (themePrimaryColorValue != null) {
      json['themePrimaryColor'] = themePrimaryColorValue;
    }
    if (homeWidgetSettings != null) {
      json['homeWidgetSettings'] = homeWidgetSettingsToJson(homeWidgetSettings);
    }
    if (reminderSettings != null) {
      json['reminderSettings'] = reminderSettingsToJson(reminderSettings);
    }
    if (appLanguage != null) {
      json['appLanguage'] = appLanguage.storageCode;
    }
    if (imageBase64 != null) {
      json['imageBase64'] = imageBase64;
    }
    if (imageExtension != null) {
      json['imageExtension'] = imageExtension;
    }
    return json;
  }

  static Map<String, dynamic> homeWidgetSettingsToJson(
    HomeWidgetSettings settings,
  ) {
    return {
      'quickAmounts': settings.normalizedAmounts,
      'amountMode': settings.amountMode.name,
    };
  }

  static HomeWidgetSettings homeWidgetSettingsFromJson(
    Map<String, dynamic> json,
  ) {
    final rawAmounts = json['quickAmounts'];
    final parsedAmounts = <double>[];
    if (rawAmounts is List) {
      for (final item in rawAmounts) {
        if (item is num && item.toDouble() > 0) {
          parsedAmounts.add(item.toDouble());
        }
      }
    }
    final normalized = List<double>.generate(
      HomeWidgetSettings.quickAmountsCount,
      (index) => index < parsedAmounts.length
          ? parsedAmounts[index]
          : HomeWidgetSettings.defaultQuickAmounts[index],
    );
    final modeName = json['amountMode'] as String?;
    final amountMode = HomeWidgetAmountMode.values.firstWhere(
      (mode) => mode.name == modeName,
      orElse: () => HomeWidgetAmountMode.additive,
    );
    return HomeWidgetSettings(
      quickAmounts: normalized,
      amountMode: amountMode,
    );
  }

  static Map<String, dynamic> reminderSettingsToJson(
    ReminderSettings settings,
  ) {
    return {
      'isEnabled': settings.isEnabled,
      'mode': settings.mode.name,
      'autoCount': settings.autoCount.clamp(
        ReminderSettings.minCount,
        ReminderSettings.maxCount,
      ),
      'manualTimes': settings.manualTimes
          .take(ReminderSettings.maxCount)
          .map((t) => t.toStorageString())
          .toList(),
      'pauseMode': settings.pauseMode.name,
    };
  }

  static ReminderSettings reminderSettingsFromJson(Map<String, dynamic> json) {
    final isEnabled = (json['isEnabled'] as bool?) ?? false;
    final modeName = json['mode'] as String?;
    final mode = ReminderMode.values.firstWhere(
      (m) => m.name == modeName,
      orElse: () => ReminderMode.auto,
    );
    final rawAutoCount = (json['autoCount'] as num?)?.toInt() ?? 3;
    final autoCount = rawAutoCount.clamp(
      ReminderSettings.minCount,
      ReminderSettings.maxCount,
    );
    final rawTimes = json['manualTimes'];
    final parsedTimes = rawTimes is List
        ? rawTimes
              .whereType<String>()
              .map(ReminderTime.tryParse)
              .whereType<ReminderTime>()
              .toList()
        : <ReminderTime>[];
    final manualTimes = parsedTimes.isEmpty
        ? const [ReminderTime(hour: 21, minute: 0)]
        : (parsedTimes..sort());
    final pauseModeName = json['pauseMode'] as String?;
    final pauseMode = ReminderPauseMode.values.firstWhere(
      (m) => m.name == pauseModeName,
      orElse: () => ReminderPauseMode.off,
    );
    return ReminderSettings(
      isEnabled: isEnabled,
      mode: mode,
      autoCount: autoCount,
      manualTimes: manualTimes.take(ReminderSettings.maxCount).toList(),
      pauseMode: pauseMode,
    );
  }

  static UserModel userFromJson(Map<String, dynamic> json) {
    return UserModel.fromJson(json);
  }

  static Map<String, dynamic> pinnedCategoriesToJson(
    PinnedCategoriesMode mode,
    List<PinnedCategoryRef> refs,
  ) {
    return {
      'mode': mode.name,
      'categories': refs.map((ref) => ref.toMap()).toList(),
    };
  }

  static PinnedCategoriesBackupData pinnedCategoriesFromJson(
    Map<String, dynamic> json,
  ) {
    final modeName = json['mode'] as String?;
    final mode = PinnedCategoriesMode.values.firstWhere(
      (m) => m.name == modeName,
      orElse: () => PinnedCategoriesMode.pinned,
    );

    final rawCategories = json['categories'];
    final refs = <PinnedCategoryRef>[];
    if (rawCategories is List) {
      for (final item in rawCategories) {
        if (item is Map) {
          final ref = PinnedCategoryRef.fromMap(item);
          if (ref.title.isNotEmpty && !refs.contains(ref)) {
            refs.add(ref);
          }
          if (refs.length >= PinnedCategoriesStorageService.maxPinnedCount) {
            break;
          }
        }
      }
    }

    return PinnedCategoriesBackupData(mode: mode, refs: refs);
  }

  /// Normalizes an image extension (or file path) to a safe lowercase extension like `.jpg`.
  static String sanitizeImageExtension(String? pathOrExt) {
    if (pathOrExt == null || pathOrExt.isEmpty) return '.jpg';
    final lastSegment = pathOrExt.split(RegExp(r'[/\\]')).last;
    final rawExt = lastSegment.contains('.')
        ? lastSegment.substring(lastSegment.lastIndexOf('.') + 1)
        : lastSegment;
    if (!RegExp(r'^[a-zA-Z0-9]{1,5}$').hasMatch(rawExt)) return '.jpg';
    return '.${rawExt.toLowerCase()}';
  }
}
