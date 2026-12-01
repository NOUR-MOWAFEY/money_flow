import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/services/storage/user_storage_service.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/pinned_category_ref.dart';

/// Storage service dedicated to pinned / most-used category preferences.
class PinnedCategoriesStorageService {
  const PinnedCategoriesStorageService();

  static const int maxPinnedCount = 4;
  static const String _modeKey = 'pinnedCategoriesMode';
  static const String _refsKey = 'pinnedCategoriesRefs';

  Box get _box => Hive.box(UserStorageService.boxName);

  /// Returns the selected quick-categories mode (defaults to [PinnedCategoriesMode.pinned]).
  PinnedCategoriesMode getMode() {
    final raw = _box.get(_modeKey) as String?;
    return PinnedCategoriesMode.values.firstWhere(
      (mode) => mode.name == raw,
      orElse: () => PinnedCategoriesMode.pinned,
    );
  }

  /// Persists the selected quick-categories mode.
  Future<void> setMode(PinnedCategoriesMode mode) async {
    await _box.put(_modeKey, mode.name);
  }

  /// Returns the user's pinned category references (at most [maxPinnedCount]).
  List<PinnedCategoryRef> getPinnedRefs() {
    final raw = _box.get(_refsKey);
    if (raw is! List) return const [];

    return raw
        .whereType<Map>()
        .map(PinnedCategoryRef.fromMap)
        .where((ref) => ref.title.isNotEmpty)
        .take(maxPinnedCount)
        .toList();
  }

  /// Persists pinned category references, capped at [maxPinnedCount].
  Future<void> savePinnedRefs(List<PinnedCategoryRef> refs) async {
    final unique = <PinnedCategoryRef>[];
    for (final ref in refs) {
      if (!unique.contains(ref)) {
        unique.add(ref);
      }
      if (unique.length >= maxPinnedCount) break;
    }

    await _box.put(
      _refsKey,
      unique.map((ref) => ref.toMap()).toList(),
    );
  }

  /// Removes a category reference when that category is deleted.
  Future<void> removeRef(String title, CategoryType type) async {
    final target = PinnedCategoryRef(title: title, categoryType: type);
    final updated = getPinnedRefs().where((ref) => ref != target).toList();
    await savePinnedRefs(updated);
  }

  /// Updates a category reference when a custom category is renamed or changes type.
  Future<void> renameRef({
    required String oldTitle,
    required CategoryType oldType,
    required String newTitle,
    required CategoryType newType,
  }) async {
    final oldRef = PinnedCategoryRef(title: oldTitle, categoryType: oldType);
    final refs = getPinnedRefs();
    if (!refs.contains(oldRef)) return;

    final updated = refs
        .map(
          (ref) => ref == oldRef
              ? PinnedCategoryRef(title: newTitle, categoryType: newType)
              : ref,
        )
        .toList();
    await savePinnedRefs(updated);
  }

  /// Clears pinned categories and resets mode back to default.
  Future<void> clearAll() async {
    await _box.delete(_modeKey);
    await _box.delete(_refsKey);
  }

  /// Watches mode changes in Hive.
  Stream<BoxEvent> watchMode() => _box.watch(key: _modeKey);

  /// Watches pinned category list changes in Hive.
  Stream<BoxEvent> watchPinnedRefs() => _box.watch(key: _refsKey);
}
