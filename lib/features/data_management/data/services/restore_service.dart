import 'dart:convert';
import 'dart:io';
import 'dart:isolate';

import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/features/data_management/data/models/backup_payload.dart';
import 'package:money_flow/features/data_management/data/models/backup_type.dart';
import 'package:money_flow/features/data_management/data/models/pinned_categories_backup_data.dart';
import 'package:money_flow/features/data_management/data/models/restore_mode.dart';
import 'package:money_flow/features/data_management/data/services/backup_data_serializer.dart';
import 'package:money_flow/features/data_management/data/services/backup_payload_parser.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/user_model.dart';
import 'package:path_provider/path_provider.dart';

class RestoreService {
  final Future<Directory> Function()? documentsDirectoryProvider;
  final BackupPayloadParser parser;

  const RestoreService({
    this.documentsDirectoryProvider,
    this.parser = const BackupPayloadParser(),
  });

  Future<PickedBackupFile?> pickBackupFile() => parser.pickBackupFile();

  Future<BackupDataPayload> parseBackupJsonAsync(
    String jsonString, {
    String? fileName,
  }) =>
      parser.parseBackupJsonAsync(jsonString, fileName: fileName);

  BackupDataPayload parseBackupJson(String jsonString, {String? fileName}) =>
      parser.parseBackupJson(jsonString, fileName: fileName);

  Future<void> restoreData({
    required BackupDataPayload payload,
    required Set<BackupType> selectedTypes,
    required RestoreMode mode,
  }) async {
    if (selectedTypes.isEmpty) {
      throw Exception(currentAppLocalizations().dmSelectAtLeastOneRestoreType);
    }

    if (selectedTypes.contains(BackupType.categories) &&
        payload.categories.isNotEmpty) {
      await _restoreCategories(payload, mode);
    }

    if (selectedTypes.contains(BackupType.transactions) &&
        payload.transactions.isNotEmpty) {
      await _restoreTransactions(payload, mode);
    }

    if (selectedTypes.contains(BackupType.budgets) &&
        payload.budgets.isNotEmpty) {
      await _restoreBudgets(payload, mode);
    }

    if (selectedTypes.contains(BackupType.recurringTransactions) &&
        payload.recurringTransactions.isNotEmpty) {
      await _restoreRecurringTransactions(payload, mode);
    }

    if (selectedTypes.contains(BackupType.environments)) {
      await _restoreEnvironments(payload, mode);
    }

    if (selectedTypes.contains(BackupType.userProfile) &&
        payload.userProfile != null) {
      await _restoreUserProfile(payload);
    }

    if (selectedTypes.contains(BackupType.pinnedCategories) &&
        payload.pinnedCategories != null) {
      await _restorePinnedCategories(payload.pinnedCategories!, mode);
    }
  }

  Future<void> _restoreCategories(
    BackupDataPayload payload,
    RestoreMode mode,
  ) async {
    final hive = HiveService.instance;
    if (mode == RestoreMode.replace) {
      await hive.clearCategories();
      await hive.addCategories(payload.categories);
      return;
    }

    final existing = hive.getCategories();
    final toAdd = payload.categories.where((cat) {
      return !existing.any(
        (e) =>
            e.title.toLowerCase() == cat.title.toLowerCase() &&
            e.categoryType == cat.categoryType,
      );
    }).toList();
    if (toAdd.isNotEmpty) {
      await hive.addCategories(toAdd);
    }
  }

  Future<void> _restoreTransactions(
    BackupDataPayload payload,
    RestoreMode mode,
  ) async {
    final hive = HiveService.instance;
    if (mode == RestoreMode.replace) {
      await hive.reset();
      await hive.addTransactions(payload.transactions);
      return;
    }

    final existing = hive.getTransactions();
    final toAdd = payload.transactions.where((t) {
      return !existing.any((e) {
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
      await hive.addTransactions(toAdd);
    }
  }

  Future<void> _restoreBudgets(
    BackupDataPayload payload,
    RestoreMode mode,
  ) async {
    final hive = HiveService.instance;
    if (mode == RestoreMode.replace) {
      await hive.clearBudgets();
      await hive.addBudgets(payload.budgets);
      return;
    }

    final existing = hive.getBudgets();
    final toAdd = payload.budgets.where((b) {
      return !existing.any(
        (e) =>
            e.categoryTitle.toLowerCase() == b.categoryTitle.toLowerCase() &&
            e.period == b.period,
      );
    }).toList();
    if (toAdd.isNotEmpty) {
      await hive.addBudgets(toAdd);
    }
  }

  Future<void> _restoreRecurringTransactions(
    BackupDataPayload payload,
    RestoreMode mode,
  ) async {
    final hive = HiveService.instance;
    if (mode == RestoreMode.replace) {
      await hive.clearRecurringTransactions();
      await hive.addRecurringTransactions(payload.recurringTransactions);
      return;
    }

    final existingIds =
        hive.getRecurringTransactions().map((e) => e.id).toSet();
    final toAdd = payload.recurringTransactions
        .where((r) => !existingIds.contains(r.id))
        .toList();
    if (toAdd.isNotEmpty) {
      await hive.addRecurringTransactions(toAdd);
    }
  }

  Future<void> _restoreEnvironments(
    BackupDataPayload payload,
    RestoreMode mode,
  ) async {
    final hive = HiveService.instance;
    if (mode == RestoreMode.replace) {
      await hive.clearEnvironments();
      if (payload.environments.isNotEmpty) {
        await hive.addEnvironments(payload.environments);
      }
      if (payload.environmentExpenses.isNotEmpty) {
        await hive.addEnvironmentExpenses(payload.environmentExpenses);
      }
      return;
    }

    final existingEnvIds = hive.getEnvironments().map((e) => e.id).toSet();
    final envsToAdd = payload.environments
        .where((env) => !existingEnvIds.contains(env.id))
        .toList();
    if (envsToAdd.isNotEmpty) {
      await hive.addEnvironments(envsToAdd);
    }

    // Only import expenses belonging to newly added environments so existing balances stay consistent.
    final addedEnvIds = envsToAdd.map((e) => e.id).toSet();
    final existingExpenseIds =
        hive.getAllEnvironmentExpenses().map((e) => e.id).toSet();
    final expensesToAdd = payload.environmentExpenses.where((exp) {
      return addedEnvIds.contains(exp.environmentId) &&
          !existingExpenseIds.contains(exp.id);
    }).toList();
    if (expensesToAdd.isNotEmpty) {
      await hive.addEnvironmentExpenses(expensesToAdd);
    }
  }

  Future<void> _restoreUserProfile(BackupDataPayload payload) async {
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

    final userStorage = HiveService.instance.userStorage;
    await HiveService.saveUserModel(userToSave);
    if (payload.isBalanceHidden != null) {
      await userStorage.setBalanceHidden(payload.isBalanceHidden!);
    }
    if (payload.isAutoShowKeyboardEnabled != null) {
      await userStorage.setAutoShowKeyboardEnabled(
        payload.isAutoShowKeyboardEnabled!,
      );
    }
    if (payload.themeStyle != null) {
      await userStorage.setThemeStyle(payload.themeStyle!);
    }
    if (payload.themePrimaryColorValue != null) {
      await userStorage.setThemePrimaryColorValue(
        payload.themePrimaryColorValue!,
      );
    } else if (payload.themeStyle != null) {
      await userStorage.resetThemePrimaryColor();
    }
    if (payload.homeWidgetSettings != null) {
      await userStorage.saveHomeWidgetSettings(payload.homeWidgetSettings!);
    }
    if (payload.appLanguage != null) {
      await userStorage.setAppLanguage(payload.appLanguage!);
    }
    if (payload.reminderSettings != null) {
      await userStorage.saveReminderSettings(payload.reminderSettings!);
      try {
        await NotificationService.instance.syncSchedule(
          payload.reminderSettings!,
        );
      } catch (_) {
        // Ignore if notification plugin is unavailable (e.g. unit tests).
      }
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
