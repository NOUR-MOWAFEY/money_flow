import 'dart:convert';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:intl/intl.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/data_management/data/models/backup_payload.dart';
import 'package:money_flow/features/data_management/data/models/backup_type.dart';
import 'package:money_flow/features/data_management/data/models/restore_mode.dart';
import 'package:money_flow/features/data_management/data/services/backup_data_serializer.dart';
import 'package:money_flow/features/data_management/data/services/restore_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

class BackupService {
  final RestoreService restoreService;

  const BackupService({this.restoreService = const RestoreService()});

  static String? _recentTypesKey;
  static File? _recentFile;
  static DateTime? _recentFileCreatedAt;

  static String _typesKey(Set<BackupType> types) {
    final names = types.map((e) => e.keyName).toList()..sort();
    return names.join(',');
  }

  ({
    Map<String, dynamic> payload,
    String? imagePath,
    Map<String, dynamic>? userMap,
  }) _collectBackupPayload(Set<BackupType> selectedTypes) {
    if (selectedTypes.isEmpty) {
      throw Exception(currentAppLocalizations().dmNoDataForBackupError);
    }

    final backupPayload = <String, dynamic>{
      'appName': 'Money Flow',
      'version': 2,
      'exportDate': DateTime.now().toIso8601String(),
      'selectedTypes': selectedTypes.map((e) => e.keyName).toList(),
      'data': <String, dynamic>{},
    };

    final dataMap = backupPayload['data'] as Map<String, dynamic>;

    if (selectedTypes.contains(BackupType.transactions)) {
      final transactions = HiveService.instance.getTransactionsUnsorted();
      dataMap[BackupType.transactions.keyName] =
          transactions.map(BackupDataSerializer.transactionToJson).toList();
    }

    if (selectedTypes.contains(BackupType.categories)) {
      final categories = HiveService.instance.getCategories();
      dataMap[BackupType.categories.keyName] =
          categories.map(BackupDataSerializer.categoryToJson).toList();
    }

    if (selectedTypes.contains(BackupType.pinnedCategories)) {
      final storage = HiveService.instance.pinnedCategoriesStorage;
      dataMap[BackupType.pinnedCategories.keyName] =
          BackupDataSerializer.pinnedCategoriesToJson(
        storage.getMode(),
        storage.getPinnedRefs(),
      );
    }

    if (selectedTypes.contains(BackupType.budgets)) {
      final budgets = HiveService.instance.getBudgets();
      dataMap[BackupType.budgets.keyName] =
          budgets.map(BackupDataSerializer.budgetToJson).toList();
    }

    if (selectedTypes.contains(BackupType.recurringTransactions)) {
      final recurring =
          HiveService.instance.getRecurringTransactionsUnsorted();
      dataMap[BackupType.recurringTransactions.keyName] =
          recurring.map(BackupDataSerializer.recurringToJson).toList();
    }

    if (selectedTypes.contains(BackupType.environments)) {
      final environments = HiveService.instance.getEnvironmentsUnsorted();
      final environmentExpenses =
          HiveService.instance.getAllEnvironmentExpenses();
      dataMap[BackupType.environments.keyName] =
          environments.map(BackupDataSerializer.environmentToJson).toList();
      dataMap[BackupDataSerializer.environmentExpensesKey] = environmentExpenses
          .map(BackupDataSerializer.environmentExpenseToJson)
          .toList();
    }

    String? imagePath;
    Map<String, dynamic>? userMap;
    if (selectedTypes.contains(BackupType.userProfile)) {
      final user = HiveService.getUserModel();
      if (user != null) {
        final userStorage = HiveService.instance.userStorage;
        imagePath = user.imagePath;
        userMap = BackupDataSerializer.userToJson(
          user,
          isBalanceHidden: userStorage.isBalanceHidden,
          isAutoShowKeyboardEnabled: userStorage.isAutoShowKeyboardEnabled,
          themeStyle: userStorage.themeStyle,
          themePrimaryColorValue: userStorage.themePrimaryColorValue,
          homeWidgetSettings: userStorage.getHomeWidgetSettings(),
          reminderSettings: userStorage.getReminderSettings(),
          appLanguage: userStorage.appLanguage,
        );
        dataMap[BackupType.userProfile.keyName] = userMap;
      }
    }

    return (payload: backupPayload, imagePath: imagePath, userMap: userMap);
  }

  String generateBackupJson(Set<BackupType> selectedTypes) {
    final collected = _collectBackupPayload(selectedTypes);
    final imagePath = collected.imagePath;
    final userMap = collected.userMap;

    if (userMap != null && imagePath != null && imagePath.isNotEmpty) {
      final imageFile = File(imagePath);
      if (imageFile.existsSync()) {
        userMap['imageBase64'] = base64Encode(imageFile.readAsBytesSync());
        userMap['imageExtension'] =
            BackupDataSerializer.sanitizeImageExtension(imagePath);
      }
    }

    return const JsonEncoder.withIndent('  ').convert(collected.payload);
  }

  Future<String> generateBackupJsonAsync(Set<BackupType> selectedTypes) async {
    final collected = _collectBackupPayload(selectedTypes);
    final imagePath = collected.imagePath;
    final userMap = collected.userMap;

    Uint8List? imageBytes;
    String? imageExt;
    if (userMap != null && imagePath != null && imagePath.isNotEmpty) {
      final imageFile = File(imagePath);
      if (await imageFile.exists()) {
        imageBytes = await imageFile.readAsBytes();
        imageExt = BackupDataSerializer.sanitizeImageExtension(imagePath);
      }
    }

    final payload = collected.payload;
    final profileKey = BackupType.userProfile.keyName;
    return Isolate.run(() {
      if (imageBytes != null) {
        final data = payload['data'] as Map<String, dynamic>;
        final userProfileMap = data[profileKey] as Map<String, dynamic>?;
        if (userProfileMap != null) {
          userProfileMap['imageBase64'] = base64Encode(imageBytes);
          userProfileMap['imageExtension'] = imageExt;
        }
      }
      return const JsonEncoder.withIndent('  ').convert(payload);
    });
  }

  Future<File> createBackupFile(Set<BackupType> selectedTypes) async {
    final jsonString = await generateBackupJsonAsync(selectedTypes);

    final dir = await getTemporaryDirectory();
    final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final file = File('${dir.path}/money_flow_backup_$timestamp.json');
    await file.writeAsString(jsonString);

    _recentTypesKey = _typesKey(selectedTypes);
    _recentFile = file;
    _recentFileCreatedAt = DateTime.now();

    return file;
  }

  Future<String?> saveBackupToDevice(Set<BackupType> selectedTypes) async {
    final jsonString = await generateBackupJsonAsync(selectedTypes);
    final bytes = await Isolate.run(
      () => Uint8List.fromList(utf8.encode(jsonString)),
    );
    final timestamp = DateFormat('yyyyMMdd_HHmmss').format(DateTime.now());
    final fileName = 'money_flow_backup_$timestamp.json';

    final uri = await FilePicker.saveFile(
      dialogTitle: currentAppLocalizations().dmSaveBackupDialogTitle,
      fileName: fileName,
      bytes: bytes,
      mimeType: 'application/json',
      type: FileType.custom,
      allowedExtensions: ['json'],
    );

    if (uri == null) return null;
    return uri.hasScheme && uri.isScheme('file')
        ? uri.toFilePath()
        : uri.toString();
  }

  Future<void> shareBackup(Set<BackupType> selectedTypes) async {
    File? file;
    final now = DateTime.now();
    final key = _typesKey(selectedTypes);
    if (_recentFile != null &&
        _recentTypesKey == key &&
        _recentFileCreatedAt != null &&
        now.difference(_recentFileCreatedAt!).inSeconds < 5 &&
        await _recentFile!.exists()) {
      file = _recentFile;
      _recentFile = null;
    }
    file ??= await createBackupFile(selectedTypes);

    await SharePlus.instance.share(
      ShareParams(
        files: [XFile(file.path, mimeType: 'application/json')],
        text:
            'Money Flow Backup (${DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now())})',
      ),
    );
  }

  // Restore delegations for backwards compatibility
  Future<PickedBackupFile?> pickBackupFile() =>
      restoreService.pickBackupFile();

  BackupDataPayload parseBackupJson(String jsonString, {String? fileName}) =>
      restoreService.parseBackupJson(jsonString, fileName: fileName);

  Future<void> restoreData({
    required BackupDataPayload payload,
    required Set<BackupType> selectedTypes,
    required RestoreMode mode,
  }) =>
      restoreService.restoreData(
        payload: payload,
        selectedTypes: selectedTypes,
        mode: mode,
      );
}
