import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/pinned_category_ref.dart';
import 'package:money_flow/features/settings/data/pinned_categories_resolver.dart';
import 'package:money_flow/features/settings/view_model/pinned_categories_cubit/pinned_categories_state.dart';

class PinnedCategoriesCubit extends Cubit<PinnedCategoriesState> {
  PinnedCategoriesCubit([HiveService? hiveService])
      : _hiveService = hiveService ?? HiveService.instance,
        super(const PinnedCategoriesState()) {
    _subscribe();
  }

  final HiveService _hiveService;
  StreamSubscription? _modeSubscription;
  StreamSubscription? _refsSubscription;
  StreamSubscription? _categoriesSubscription;
  StreamSubscription? _transactionsSubscription;

  void _subscribe() {
    final storage = _hiveService.pinnedCategoriesStorage;
    _modeSubscription = storage.watchMode().listen((_) => load());
    _refsSubscription = storage.watchPinnedRefs().listen((_) => load());
    _categoriesSubscription = _hiveService.watchCategories().listen(
          (_) => load(),
        );
    _transactionsSubscription = _hiveService.watchTransactions().listen((_) {
      if (state.mode == PinnedCategoriesMode.mostUsed) {
        load();
      }
    });
  }

  void load() {
    if (isClosed) return;

    final storage = _hiveService.pinnedCategoriesStorage;
    final mode = storage.getMode();
    final refs = storage.getPinnedRefs();
    final allCategories = PinnedCategoriesResolver.getAllCategories(
      _hiveService,
    );

    final pinned = PinnedCategoriesResolver.resolvePinnedCategories(
      refs: refs,
      allCategories: allCategories,
    );
    final mostUsed = mode == PinnedCategoriesMode.mostUsed
        ? PinnedCategoriesResolver.computeMostUsedCategories(
            transactions: _hiveService.getTransactionsUnsorted(),
            allCategories: allCategories,
          )
        : state.mostUsedCategories;

    emit(
      state.copyWith(
        mode: mode,
        pinnedCategories: pinned,
        mostUsedCategories: mostUsed,
        availableCategories: allCategories,
      ),
    );
  }

  Future<void> setMode(PinnedCategoriesMode mode) async {
    await _hiveService.pinnedCategoriesStorage.setMode(mode);
    load();
  }

  void selectType(CategoryType type) {
    emit(state.copyWith(selectedType: type));
  }

  /// Toggles [category] in pinned list. Returns `false` if limit (4) is reached.
  Future<bool> toggleCategory(CategoryModel category) async {
    final storage = _hiveService.pinnedCategoriesStorage;
    final currentRefs = state.pinnedCategories
        .map(PinnedCategoryRef.fromCategory)
        .toList();
    final targetRef = PinnedCategoryRef.fromCategory(category);

    if (currentRefs.contains(targetRef)) {
      currentRefs.remove(targetRef);
      await storage.savePinnedRefs(currentRefs);
      load();
      return true;
    }

    if (currentRefs.length >= PinnedCategoriesStorageService.maxPinnedCount) {
      return false;
    }

    currentRefs.add(targetRef);
    await storage.savePinnedRefs(currentRefs);
    load();
    return true;
  }

  Future<void> clearPinnedCategories() async {
    await _hiveService.pinnedCategoriesStorage.savePinnedRefs(const []);
    load();
  }

  @override
  Future<void> close() {
    _modeSubscription?.cancel();
    _refsSubscription?.cancel();
    _categoriesSubscription?.cancel();
    _transactionsSubscription?.cancel();
    return super.close();
  }
}
