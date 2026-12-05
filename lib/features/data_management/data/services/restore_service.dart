import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:file_picker/file_picker.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/budget/data/models/budget_model.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/data_management/data/models/backup_payload.dart';
import 'package:money_flow/features/data_management/data/models/backup_type.dart';
import 'package:money_flow/features/data_management/data/models/pinned_categories_backup_data.dart';
import 'package:money_flow/features/data_management/data/models/restore_mode.dart';
import 'package:money_flow/features/data_management/data/services/backup_data_serializer.dart';
import 'package:money_flow/features/environments/data/models/environment_expense_model.dart';
import 'package:money_flow/features/environments/data/models/environment_model.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/recurring_transaction_model.dart';
import 'package:money_flow/features/settings/data/models/user_model.dart';
import 'package:money_flow/features/transactions/data/models/transaction_model.dart';
import 'package:path_provider/path_provider.dart';

class RestoreService {
  final Future<Directory> Function()? documentsDirectoryProvider;

  const RestoreService({this.documentsDirectoryProvider});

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
    return Isolate.run(() => parseBackupJson(jsonString, fileName: fileName));
  }

  BackupDataPayload parseBackupJson(String jsonString, {String? fileName}) {
    dynamic decoded;
    try {
      decoded = jsonDecode(jsonString);
    } catch (e) {
      throw const FormatException('Selected file is not valid JSON.');
    }

    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Invalid backup structure.');
    }

    final appName = decoded['appName'] as String?;
    if (appName == null || appName != 'Money Flow') {
      throw const FormatException(
        'This file is not a valid Money Flow backup file.',
      );
    }

    final version = (decoded['version'] as num?)?.toInt() ?? 1;
    final exportDateStr = decoded['exportDate'] as String?;
    final exportDate =
        exportDateStr != null ? DateTime.tryParse(exportDateStr) : null;

    final data = decoded['data'] as Map<String, dynamic>? ?? {};

    final availableTypes = <BackupType>{};
    final itemCounts = <BackupType, int>{};

    // Parse Transactions
    final transactionsList = <TransactionModel>[];
    if (data.containsKey(BackupType.transactions.keyName)) {
      final rawList = data[BackupType.transactions.keyName];
      if (rawList is List) {
        for (final item in rawList) {
          if (item is Map<String, dynamic>) {
            transactionsList.add(BackupDataSerializer.transactionFromJson(item));
          }
        }
        availableTypes.add(BackupType.transactions);
        itemCounts[BackupType.transactions] = transactionsList.length;
      }
    }

    // Parse Categories
    final categoriesList = <CategoryModel>[];
    if (data.containsKey(BackupType.categories.keyName)) {
      final rawList = data[BackupType.categories.keyName];
      if (rawList is List) {
        for (final item in rawList) {
          if (item is Map<String, dynamic>) {
            categoriesList.add(BackupDataSerializer.categoryFromJson(item));
          }
        }
        availableTypes.add(BackupType.categories);
        itemCounts[BackupType.categories] = categoriesList.length;
      }
    }

    // Parse Pinned Categories
    PinnedCategoriesBackupData? pinnedCategories;
    if (data.containsKey(BackupType.pinnedCategories.keyName)) {
      final rawPinned = data[BackupType.pinnedCategories.keyName];
      if (rawPinned is Map<String, dynamic>) {
        pinnedCategories = BackupDataSerializer.pinnedCategoriesFromJson(
          rawPinned,
        );
        availableTypes.add(BackupType.pinnedCategories);
        itemCounts[BackupType.pinnedCategories] =
            pinnedCategories.mode == PinnedCategoriesMode.mostUsed &&
                    pinnedCategories.refs.isEmpty
                ? 1
                : pinnedCategories.refs.length;
      }
    }

    // Parse Budgets
    final budgetsList = <BudgetModel>[];
    if (data.containsKey(BackupType.budgets.keyName)) {
      final rawList = data[BackupType.budgets.keyName];
      if (rawList is List) {
        for (final item in rawList) {
          if (item is Map<String, dynamic>) {
            budgetsList.add(BackupDataSerializer.budgetFromJson(item));
          }
        }
        availableTypes.add(BackupType.budgets);
        itemCounts[BackupType.budgets] = budgetsList.length;
      }
    }

    // Parse Recurring Transactions
    final recurringList = <RecurringTransactionModel>[];
    if (data.containsKey(BackupType.recurringTransactions.keyName)) {
      final rawList = data[BackupType.recurringTransactions.keyName];
      if (rawList is List) {
        for (final item in rawList) {
          if (item is Map<String, dynamic>) {
            recurringList.add(BackupDataSerializer.recurringFromJson(item));
          }
        }
        availableTypes.add(BackupType.recurringTransactions);
        itemCounts[BackupType.recurringTransactions] = recurringList.length;
      }
    }

    // Parse Environments & Environment Expenses
    final environmentsList = <EnvironmentModel>[];
    if (data.containsKey(BackupType.environments.keyName)) {
      final rawList = data[BackupType.environments.keyName];
      if (rawList is List) {
        for (final item in rawList) {
          if (item is Map<String, dynamic>) {
            environmentsList.add(BackupDataSerializer.environmentFromJson(item));
          }
        }
        availableTypes.add(BackupType.environments);
        itemCounts[BackupType.environments] = environmentsList.length;
      }
    }

    final environmentExpensesList = <EnvironmentExpenseModel>[];
    if (data.containsKey(BackupDataSerializer.environmentExpensesKey)) {
      final rawList = data[BackupDataSerializer.environmentExpensesKey];
      if (rawList is List) {
        for (final item in rawList) {
          if (item is Map<String, dynamic>) {
            environmentExpensesList.add(
              BackupDataSerializer.environmentExpenseFromJson(item),
            );
          }
        }
      }
    }

    // Parse User Profile
    UserModel? userProfile;
    bool? isBalanceHidden;
    bool? isAutoShowKeyboardEnabled;
    String? profileImageBase64;
    String? profileImageExtension;
    if (data.containsKey(BackupType.userProfile.keyName)) {
      final rawUser = data[BackupType.userProfile.keyName];
      if (rawUser is Map<String, dynamic>) {
        userProfile = BackupDataSerializer.userFromJson(rawUser);
        isBalanceHidden = rawUser['isBalanceHidden'] as bool?;
        isAutoShowKeyboardEnabled =
            rawUser['isAutoShowKeyboardEnabled'] as bool?;
        profileImageBase64 = rawUser['imageBase64'] as String?;
        profileImageExtension = rawUser['imageExtension'] as String?;
        availableTypes.add(BackupType.userProfile);
        itemCounts[BackupType.userProfile] = 1;
      }
    }

    return BackupDataPayload(
      appName: appName,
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
      userProfile: userProfile,
      isBalanceHidden: isBalanceHidden,
      isAutoShowKeyboardEnabled: isAutoShowKeyboardEnabled,
      profileImageBase64: profileImageBase64,
      profileImageExtension: profileImageExtension,
      fileName: fileName,
    );
  }

  Future<void> restoreData({
    required BackupDataPayload payload,
    required Set<BackupType> selectedTypes,
    required RestoreMode mode,
  }) async {
    if (selectedTypes.isEmpty) {
      throw Exception('Please select at least one item type to restore.');
    }

    // 1. Categories
    if (selectedTypes.contains(BackupType.categories) &&
        payload.categories.isNotEmpty) {
      if (mode == RestoreMode.replace) {
        await HiveService.instance.clearCategories();
        await HiveService.instance.addCategories(payload.categories);
      } else {
        final existingCategories = HiveService.instance.getCategories();
        final toAdd = payload.categories.where((cat) {
          return !existingCategories.any(
            (e) =>
                e.title.toLowerCase() == cat.title.toLowerCase() &&
                e.categoryType == cat.categoryType,
          );
        }).toList();
        if (toAdd.isNotEmpty) {
          await HiveService.instance.addCategories(toAdd);
        }
      }
    }

    // 2. Transactions
    if (selectedTypes.contains(BackupType.transactions) &&
        payload.transactions.isNotEmpty) {
      if (mode == RestoreMode.replace) {
        await HiveService.instance.reset();
        await HiveService.instance.addTransactions(payload.transactions);
      } else {
        final existingTransactions = HiveService.instance.getTransactions();
        final toAdd = payload.transactions.where((t) {
          return !existingTransactions.any((e) {
            if (t.id.isNotEmpty && e.id.isNotEmpty && t.id == e.id) {
              return true;
            }
            return e.title == t.title &&
                e.amount == t.amount &&
                e.isExpense == t.isExpense &&
                e.date.isAtSameMomentAs(t.date);
          });
        }).toList();

        if (toAdd.isNotEmpty) {
          await HiveService.instance.addTransactions(toAdd);
        }
      }
    }

    // 3. Budgets
    if (selectedTypes.contains(BackupType.budgets) &&
        payload.budgets.isNotEmpty) {
      if (mode == RestoreMode.replace) {
        await HiveService.instance.clearBudgets();
        await HiveService.instance.addBudgets(payload.budgets);
      } else {
        final existingBudgets = HiveService.instance.getBudgets();
        final toAdd = payload.budgets.where((b) {
          return !existingBudgets.any(
            (e) =>
                e.categoryTitle.toLowerCase() ==
                    b.categoryTitle.toLowerCase() &&
                e.period == b.period,
          );
        }).toList();
        if (toAdd.isNotEmpty) {
          await HiveService.instance.addBudgets(toAdd);
        }
      }
    }

    // 4. Recurring Transactions
    if (selectedTypes.contains(BackupType.recurringTransactions) &&
        payload.recurringTransactions.isNotEmpty) {
      if (mode == RestoreMode.replace) {
        await HiveService.instance.clearRecurringTransactions();
        await HiveService.instance.addRecurringTransactions(
          payload.recurringTransactions,
        );
      } else {
        final existing = HiveService.instance.getRecurringTransactions();
        final toAdd = payload.recurringTransactions.where((r) {
          return !existing.any((e) => e.id == r.id);
        }).toList();
        if (toAdd.isNotEmpty) {
          await HiveService.instance.addRecurringTransactions(toAdd);
        }
      }
    }

    // 5. Environments & Environment Expenses
    if (selectedTypes.contains(BackupType.environments)) {
      if (mode == RestoreMode.replace) {
        await HiveService.instance.clearEnvironments();
        if (payload.environments.isNotEmpty) {
          await HiveService.instance.addEnvironments(payload.environments);
        }
        if (payload.environmentExpenses.isNotEmpty) {
          await HiveService.instance.addEnvironmentExpenses(
            payload.environmentExpenses,
          );
        }
      } else {
        final existingEnvIds =
            HiveService.instance.getEnvironments().map((e) => e.id).toSet();
        final envsToAdd = payload.environments
            .where((env) => !existingEnvIds.contains(env.id))
            .toList();
        if (envsToAdd.isNotEmpty) {
          await HiveService.instance.addEnvironments(envsToAdd);
        }

        // Only import expenses belonging to newly added environments so existing balances stay consistent.
        final addedEnvIds = envsToAdd.map((e) => e.id).toSet();
        final existingExpenseIds = HiveService.instance
            .getAllEnvironmentExpenses()
            .map((e) => e.id)
            .toSet();
        final expensesToAdd = payload.environmentExpenses.where((exp) {
          return addedEnvIds.contains(exp.environmentId) &&
              !existingExpenseIds.contains(exp.id);
        }).toList();
        if (expensesToAdd.isNotEmpty) {
          await HiveService.instance.addEnvironmentExpenses(expensesToAdd);
        }
      }
    }

    // 6. User Profile & Preferences
    if (selectedTypes.contains(BackupType.userProfile) &&
        payload.userProfile != null) {
      final sourceUser = payload.userProfile!;
      final restoredImagePath = await _restoreProfileImage(
        imageBase64: payload.profileImageBase64,
        imageExtension: payload.profileImageExtension,
        existingPath: sourceUser.imagePath,
      );
      final userToSave = UserModel(
        name: sourceUser.name,
        imagePath: restoredImagePath,
        defaultCurrency: sourceUser.defaultCurrency,
        isFirstTime: false,
      );

      await HiveService.saveUserModel(userToSave);
      if (payload.isBalanceHidden != null) {
        await HiveService.instance.userStorage.setBalanceHidden(
          payload.isBalanceHidden!,
        );
      }
      if (payload.isAutoShowKeyboardEnabled != null) {
        await HiveService.instance.userStorage.setAutoShowKeyboardEnabled(
          payload.isAutoShowKeyboardEnabled!,
        );
      }
    }

    // 7. Pinned Categories
    if (selectedTypes.contains(BackupType.pinnedCategories) &&
        payload.pinnedCategories != null) {
      await _restorePinnedCategories(payload.pinnedCategories!, mode);
    }
  }

  Future<void> _restorePinnedCategories(
    PinnedCategoriesBackupData backup,
    RestoreMode mode,
  ) async {
    final storage = HiveService.instance.pinnedCategoriesStorage;
    if (mode == RestoreMode.replace) {
      await storage.setMode(backup.mode);
      await storage.savePinnedRefs(backup.refs);
      return;
    }

    final existingRefs = storage.getPinnedRefs();
    final mergedRefs = [...existingRefs];
    for (final ref in backup.refs) {
      if (!mergedRefs.contains(ref)) {
        mergedRefs.add(ref);
      }
      if (mergedRefs.length >= PinnedCategoriesStorageService.maxPinnedCount) {
        break;
      }
    }
    await storage.savePinnedRefs(mergedRefs);

    if (existingRefs.isEmpty &&
        storage.getMode() == PinnedCategoriesMode.pinned) {
      await storage.setMode(backup.mode);
    }
  }

  Future<String?> _restoreProfileImage({
    required String? imageBase64,
    required String? imageExtension,
    required String? existingPath,
  }) async {
    if (imageBase64 != null && imageBase64.isNotEmpty) {
      try {
        final bytes = await Isolate.run(() => base64Decode(imageBase64));
        final dir = await (documentsDirectoryProvider ??
            getApplicationDocumentsDirectory)();
        final safeExt =
            BackupDataSerializer.sanitizeImageExtension(imageExtension);
        final file = File(
          '${dir.path}/profile_avatar_${DateTime.now().millisecondsSinceEpoch}$safeExt',
        );
        await file.writeAsBytes(bytes, flush: true);
        return file.path;
      } catch (_) {
        // Fall through to existing path check if decoding or writing fails.
      }
    }

    if (existingPath != null &&
        existingPath.isNotEmpty &&
        await File(existingPath).exists()) {
      return existingPath;
    }
    return null;
  }
}
