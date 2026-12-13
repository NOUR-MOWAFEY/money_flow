import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/extensions/color_extension.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:money_flow/features/settings/data/models/home_widget_settings.dart';

class QuickAddWidgetPreview extends StatefulWidget {
  const QuickAddWidgetPreview({
    super.key,
    required this.categories,
    required this.amounts,
    required this.currency,
    required this.isAdditive,
    required this.primaryColor,
  });

  final List<CategoryModel> categories;
  final List<double> amounts;
  final String currency;
  final bool isAdditive;
  final Color primaryColor;

  @override
  State<QuickAddWidgetPreview> createState() => _QuickAddWidgetPreviewState();
}

class _QuickAddWidgetPreviewState extends State<QuickAddWidgetPreview> {
  int _selectedCatIndex = 0;
  int? _selectedAmtIndex;
  double _pendingAmount = 0;

  @override
  Widget build(BuildContext context) {
    final safeCatIndex = widget.categories.isEmpty
        ? 0
        : _selectedCatIndex.clamp(0, widget.categories.length - 1);
    final selectedCategory = widget.categories.isNotEmpty
        ? widget.categories[safeCatIndex]
        : null;

    final l10n = context.l10n;
    final hasAmount = _pendingAmount > 0 && selectedCategory != null;
    final actionLabel = hasAmount
        ? l10n.widgetAddCategoryAction(
            context.localizedCategoryTitle(selectedCategory.title),
          )
        : l10n.widgetOpenAppAction;
    final currencyLabel = context.localizedCurrency(widget.currency);
    final isArabic = context.usesArabicDigits;
    final sign = selectedCategory?.categoryType == CategoryType.expenses
        ? '-'
        : '+';
    final formattedPending = context.localizeDigits(
      HomeWidgetSettings.formatChipAmount(_pendingAmount),
    );
    final signedAmount = isArabic
        ? '$formattedPending $sign'
        : '$sign$formattedPending $currencyLabel';

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: context.palette.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: context.palette.subtleBorder),
      ),
      child: Column(
        children: [
          _buildCategoriesRow(safeCatIndex),
          const SizedBox(height: 10),
          _buildAmountsRow(),
          const SizedBox(height: 12),
          _buildActionsRow(
            actionLabel: actionLabel,
            currencyLabel: currencyLabel,
            signedAmount: signedAmount,
            isArabic: isArabic,
            hasAmount: hasAmount,
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesRow(int safeCatIndex) {
    return Row(
      spacing: 8,
      children: List.generate(4, (index) {
        if (index >= widget.categories.length) {
          return const Expanded(child: SizedBox.shrink());
        }
        final category = widget.categories[index];
        return Expanded(
          child: _CategoryPreviewTile(
            category: category,
            isSelected: index == safeCatIndex,
            onTap: () => setState(() => _selectedCatIndex = index),
          ),
        );
      }),
    );
  }

  Widget _buildAmountsRow() {
    final isArabic = context.usesArabicDigits;
    return Row(
      spacing: 8,
      children: List.generate(4, (index) {
        final value = widget.amounts[index];
        final raw = HomeWidgetSettings.formatChipAmount(value);
        final label = widget.isAdditive
            ? (isArabic ? '$raw +' : '+$raw')
            : raw;
        return Expanded(
          child: _AmountPreviewTile(
            label: label,
            isSelected: _selectedAmtIndex == index,
            primaryColor: widget.primaryColor,
            onTap: () => _handleAmountTap(index, value),
          ),
        );
      }),
    );
  }

  Widget _buildActionsRow({
    required String actionLabel,
    required String currencyLabel,
    required String signedAmount,
    required bool isArabic,
    required bool hasAmount,
  }) {
    final palette = context.palette;
    final resetBg = Color.lerp(
      palette.surface,
      AppColors.error,
      palette.isDark ? 0.35 : 0.16,
    )!;
    final resetIconColor = palette.isDark ? palette.text : AppColors.error;

    final amountStyle = TextStyle(
      fontFamily: 'Poppins',
      fontFamilyFallback: const ['Cairo', 'Noto Sans Arabic', 'Roboto'],
      color: palette.onPrimary,
      fontSize: 13.5,
      fontWeight: FontWeight.w700,
    );

    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: _handleSubmitTap,
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: widget.primaryColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: hasAmount
                  ? Row(
                      children: [
                        Expanded(
                          child: Align(
                            alignment: AlignmentDirectional.centerStart,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                actionLabel,
                                maxLines: 1,
                                style: amountStyle,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        if (isArabic)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            textDirection: TextDirection.ltr,
                            children: [
                              Text(currencyLabel, style: amountStyle),
                              const SizedBox(width: 4),
                              Text(
                                signedAmount,
                                maxLines: 1,
                                textDirection: TextDirection.ltr,
                                style: amountStyle,
                              ),
                            ],
                          )
                        else
                          Text(
                            signedAmount,
                            maxLines: 1,
                            textDirection: TextDirection.ltr,
                            style: amountStyle,
                          ),
                      ],
                    )
                  : Center(
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          actionLabel,
                          maxLines: 1,
                          style: TextStyle(
                            fontFamily: 'Poppins',
                            fontFamilyFallback: const [
                              'Cairo',
                              'Noto Sans Arabic',
                              'Roboto',
                            ],
                            color: palette.onPrimary,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        GestureDetector(
          onTap: _handleResetTap,
          child: Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: resetBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(Icons.replay_rounded, color: resetIconColor, size: 20),
          ),
        ),
      ],
    );
  }

  void _handleAmountTap(int index, double value) {
    setState(() {
      if (widget.isAdditive) {
        _selectedAmtIndex = index;
        _pendingAmount += value;
      } else if (_selectedAmtIndex == index) {
        _selectedAmtIndex = null;
        _pendingAmount = 0;
      } else {
        _selectedAmtIndex = index;
        _pendingAmount = value;
      }
    });
  }

  void _handleSubmitTap() {
    if (_pendingAmount <= 0) return;
    setState(() {
      _pendingAmount = 0;
      _selectedAmtIndex = null;
    });
  }

  void _handleResetTap() {
    setState(() {
      if (_pendingAmount > 0 || _selectedAmtIndex != null) {
        _pendingAmount = 0;
        _selectedAmtIndex = null;
      } else {
        _selectedCatIndex = 0;
      }
    });
  }
}

class _CategoryPreviewTile extends StatelessWidget {
  const _CategoryPreviewTile({
    required this.category,
    required this.isSelected,
    required this.onTap,
  });

  final CategoryModel category;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 1.08,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected
                ? category.color.categoryContainerColor
                : context.palette.surfaceElevated,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected
                  ? category.color.categoryIconColor
                  : Colors.transparent,
              width: 1.8,
            ),
          ),
          child: Center(
            child: Icon(
              category.icon,
              size: 26,
              color: category.color.categoryIconColor,
            ),
          ),
        ),
      ),
    );
  }
}

class _AmountPreviewTile extends StatelessWidget {
  const _AmountPreviewTile({
    required this.label,
    required this.isSelected,
    required this.primaryColor,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final Color primaryColor;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AspectRatio(
        aspectRatio: 1.08,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected
                ? primaryColor.withValues(alpha: 0.25)
                : context.palette.surfaceElevated,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? primaryColor : Colors.transparent,
              width: 1.8,
            ),
          ),
          child: Center(
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: CustomText(
                label,
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
