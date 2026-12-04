part of 'category_nets_cubit.dart';

@immutable
abstract class CategoryNetsState {}

class CategoryNetsLoading extends CategoryNetsState {}

class CategoryNetsSuccess extends CategoryNetsState {
  CategoryNetsSuccess({
    required this.selectedPeriod,
    required this.filter,
    required this.items,
    required this.totalNetIncome,
    required this.totalNetExpense,
    required this.currency,
  });

  final ReportPeriod selectedPeriod;
  final CategoryNetFilter filter;
  final List<CategoryNetItem> items;
  final double totalNetIncome;
  final double totalNetExpense;
  final String currency;
}

class CategoryNetsFailure extends CategoryNetsState {
  CategoryNetsFailure(this.message);

  final String message;
}
