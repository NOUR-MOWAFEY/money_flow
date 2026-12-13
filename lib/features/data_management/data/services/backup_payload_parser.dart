import 'dart:convert';
import 'dart:isolate';
import 'dart:ui';

import 'package:file_picker/file_picker.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/data_management/data/models/backup_payload.dart';
import 'package:money_flow/l10n/app_localizations.dart';
import 'package:money_flow/features/data_management/data/models/backup_type.dart';
import 'package:money_flow/features/data_management/data/models/pinned_categories_backup_data.dart';
import 'package:money_flow/features/data_management/data/services/backup_data_serializer.dart';
import 'package:money_flow/features/settings/data/models/app_language.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/reminder_settings.dart';
import 'package:money_flow/features/settings/data/models/user_model.dart';
import 'package:money_flow/features/themes/data/models/app_theme_style.dart';

class BackupPayloadParser {
  const BackupPayloadParser();

  Future<PickedBackupFile?> pickBackupFile() async {
    final picked = await FilePicker.pickFile(
      type: FileType.custom,
      allowedExtensions: ['json'],
    );
    if (picked == null) return null;

    final content = await picked.xFile.readAsString();
    final sizeBytes = await picked.xFile.length();

    return PickedBackupFile(
      content: content,
      fileName: picked.name,
      sizeBytes: sizeBytes,
    );
  }

  Future<BackupDataPayload> parseBackupJsonAsync(
    String jsonString, {
    String? fileName,
  }) {
    final languageCode = currentAppLocalizations().localeName;
    return Isolate.run(
      () => parseBackupJson(
        jsonString,
        fileName: fileName,
        languageCode: languageCode,
      ),
    );
  }

  BackupDataPayload parseBackupJson(
    String jsonString, {
    String? fileName,
    String? languageCode,
  }) {
    final l10n = languageCode != null
        ? lookupAppLocalizations(Locale(languageCode))
        : currentAppLocalizations();
    final decoded = _decodeBackupRoot(jsonString, l10n);
    final rawAppName = decoded['appName'];
    if (rawAppName is! String || rawAppName != 'Money Flow') {
      throw FormatException(
        l10n.dmInvalidBackupFileError,
      );
    }

    final version = (decoded['version'] as num?)?.toInt() ?? 1;
    final exportDateStr = decoded['exportDate'] as String?;
    final exportDate =
        exportDateStr != null ? DateTime.tryParse(exportDateStr) : null;
    final data = decoded['data'] as Map<String, dynamic>? ?? {};

    final availableTypes = <BackupType>{};
    final itemCounts = <BackupType, int>{};

    final transactionsList = _parseTypedList(
      data: data,
      type: BackupType.transactions,
      fromJson: BackupDataSerializer.transactionFromJson,
      availableTypes: availableTypes,
      itemCounts: itemCounts,
    );
    final categoriesList = _parseTypedList(
      data: data,
      type: BackupType.categories,
      fromJson: BackupDataSerializer.categoryFromJson,
      availableTypes: availableTypes,
      itemCounts: itemCounts,
    );
    final pinnedCategories = _parsePinnedCategories(
      data: data,
      availableTypes: availableTypes,
      itemCounts: itemCounts,
    );
    final budgetsList = _parseTypedList(
      data: data,
      type: BackupType.budgets,
      fromJson: BackupDataSerializer.budgetFromJson,
      availableTypes: availableTypes,
      itemCounts: itemCounts,
    );
    final recurringList = _parseTypedList(
      data: data,
      type: BackupType.recurringTransactions,
      fromJson: BackupDataSerializer.recurringFromJson,
      availableTypes: availableTypes,
      itemCounts: itemCounts,
    );
    final environmentsList = _parseTypedList(
      data: data,
      type: BackupType.environments,
      fromJson: BackupDataSerializer.environmentFromJson,
      availableTypes: availableTypes,
      itemCounts: itemCounts,
    );
    final environmentExpensesList = _parseRawList(
      data[BackupDataSerializer.environmentExpensesKey],
      BackupDataSerializer.environmentExpenseFromJson,
    );

    final userSection = _parseUserProfile(
      data: data,
      availableTypes: availableTypes,
      itemCounts: itemCounts,
    );

    return BackupDataPayload(
      appName: rawAppName,
      version: version,
      exportDate: exportDate,
      availableTypes: availableTypes,
      itemCounts: itemCounts,
      transactions: transactionsList,
      categories: categoriesList,
      pinnedCategories: pinnedCategories,
      budgets: budgetsList,
      recurringTransactions: recurringList,
      environments: environmentsList,
      environmentExpenses: environmentExpensesList,
      userProfile: userSection.userProfile,
      isBalanceHidden: userSection.isBalanceHidden,
      isAutoShowKeyboardEnabled: userSection.isAutoShowKeyboardEnabled,
      themeStyle: userSection.themeStyle,
      themePrimaryColorValue: userSection.themePrimaryColorValue,
      homeWidgetSettings: userSection.homeWidgetSettings,
      reminderSettings: userSection.reminderSettings,
      appLanguage: userSection.appLanguage,
      profileImageBase64: userSection.imageBase64,
      profileImageExtension: userSection.imageExtension,
      fileName: fileName,
    );
  }

  Map<String, dynamic> _decodeBackupRoot(
    String jsonString,
    AppLocalizations l10n,
  ) {
    final dynamic decoded;
    try {
      decoded = jsonDecode(jsonString);
    } catch (_) {
      throw FormatException(l10n.dmInvalidJsonFileError);
    }

    if (decoded is! Map<String, dynamic>) {
      throw FormatException(l10n.dmInvalidBackupStructureError);
    }
    return decoded;
  }

  List<T> _parseTypedList<T>({
    required Map<String, dynamic> data,
    required BackupType type,
    required T Function(Map<String, dynamic>) fromJson,
    required Set<BackupType> availableTypes,
    required Map<BackupType, int> itemCounts,
  }) {
    final rawList = data[type.keyName];
    if (rawList is! List) return <T>[];

    final parsed = _parseRawList(rawList, fromJson);
    availableTypes.add(type);
    itemCounts[type] = parsed.length;
    return parsed;
  }

  List<T> _parseRawList<T>(
    dynamic rawList,
    T Function(Map<String, dynamic>) fromJson,
  ) {
    if (rawList is! List) return <T>[];

    final result = <T>[];
    for (final item in rawList) {
      if (item is Map<String, dynamic>) {
        result.add(fromJson(item));
      }
    }
    return result;
  }

  PinnedCategoriesBackupData? _parsePinnedCategories({
    required Map<String, dynamic> data,
    required Set<BackupType> availableTypes,
    required Map<BackupType, int> itemCounts,
  }) {
    final rawPinned = data[BackupType.pinnedCategories.keyName];
    if (rawPinned is! Map<String, dynamic>) return null;

    final pinned = BackupDataSerializer.pinnedCategoriesFromJson(rawPinned);
    availableTypes.add(BackupType.pinnedCategories);
    itemCounts[BackupType.pinnedCategories] =
        pinned.mode == PinnedCategoriesMode.mostUsed && pinned.refs.isEmpty
            ? 1
            : pinned.refs.length;
    return pinned;
  }

  ({
    UserModel? userProfile,
    bool? isBalanceHidden,
    bool? isAutoShowKeyboardEnabled,
    AppThemeStyle? themeStyle,
    int? themePrimaryColorValue,
    HomeWidgetSettings? homeWidgetSettings,
    ReminderSettings? reminderSettings,
    AppLanguage? appLanguage,
    String? imageBase64,
    String? imageExtension,
  }) _parseUserProfile({
    required Map<String, dynamic> data,
    required Set<BackupType> availableTypes,
    required Map<BackupType, int> itemCounts,
  }) {
    final rawUser = data[BackupType.userProfile.keyName];
    if (rawUser is! Map<String, dynamic>) {
      return (
        userProfile: null,
        isBalanceHidden: null,
        isAutoShowKeyboardEnabled: null,
        themeStyle: null,
        themePrimaryColorValue: null,
        homeWidgetSettings: null,
        reminderSettings: null,
        appLanguage: null,
        imageBase64: null,
        imageExtension: null,
      );
    }

    availableTypes.add(BackupType.userProfile);
    itemCounts[BackupType.userProfile] = 1;
    final rawThemeStyle = rawUser['themeStyle'] as String?;
    final rawWidgetSettings = rawUser['homeWidgetSettings'];
    final rawReminderSettings = rawUser['reminderSettings'];
    final rawLanguage = rawUser['appLanguage'] as String?;

    return (
      userProfile: BackupDataSerializer.userFromJson(rawUser),
      isBalanceHidden: rawUser['isBalanceHidden'] as bool?,
      isAutoShowKeyboardEnabled:
          rawUser['isAutoShowKeyboardEnabled'] as bool?,
      themeStyle: rawThemeStyle != null
          ? AppThemeStyle.fromStorage(rawThemeStyle)
          : null,
      themePrimaryColorValue: (rawUser['themePrimaryColor'] as num?)?.toInt(),
      homeWidgetSettings: rawWidgetSettings is Map<String, dynamic>
          ? BackupDataSerializer.homeWidgetSettingsFromJson(rawWidgetSettings)
          : null,
      reminderSettings: rawReminderSettings is Map<String, dynamic>
          ? BackupDataSerializer.reminderSettingsFromJson(rawReminderSettings)
          : null,
      appLanguage: rawLanguage != null
          ? AppLanguage.fromStorage(rawLanguage)
          : null,
      imageBase64: rawUser['imageBase64'] as String?,
      imageExtension: rawUser['imageExtension'] as String?,
    );
  }
}
