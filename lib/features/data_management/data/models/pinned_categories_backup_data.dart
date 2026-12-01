import 'package:money_flow/features/settings/data/models/pinned_categories_mode.dart';
import 'package:money_flow/features/settings/data/models/pinned_category_ref.dart';

class PinnedCategoriesBackupData {
  const PinnedCategoriesBackupData({
    required this.mode,
    this.refs = const [],
  });

  final PinnedCategoriesMode mode;
  final List<PinnedCategoryRef> refs;
}
