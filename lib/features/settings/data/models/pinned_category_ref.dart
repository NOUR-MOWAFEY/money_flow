import 'package:money_flow/features/categories/data/models/category_model.dart';

class PinnedCategoryRef {
  const PinnedCategoryRef({
    required this.title,
    required this.categoryType,
  });

  final String title;
  final CategoryType categoryType;

  factory PinnedCategoryRef.fromCategory(CategoryModel category) {
    return PinnedCategoryRef(
      title: category.title,
      categoryType: category.categoryType,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'isExpense': categoryType == CategoryType.expenses,
    };
  }

  factory PinnedCategoryRef.fromMap(Map<dynamic, dynamic> map) {
    final isExpense = map['isExpense'] as bool? ?? true;
    return PinnedCategoryRef(
      title: map['title'] as String? ?? '',
      categoryType: isExpense ? CategoryType.expenses : CategoryType.income,
    );
  }

  bool matches(CategoryModel category) {
    return category.title.toLowerCase() == title.toLowerCase() &&
        category.categoryType == categoryType;
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PinnedCategoryRef &&
        other.title.toLowerCase() == title.toLowerCase() &&
        other.categoryType == categoryType;
  }

  @override
  int get hashCode => Object.hash(title.toLowerCase(), categoryType);
}
