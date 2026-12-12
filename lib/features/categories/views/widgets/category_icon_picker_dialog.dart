import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/features/categories/views/widgets/icon_picker_alert_dialog_footer.dart';
import 'package:money_flow/features/categories/views/widgets/icon_picker_layout.dart';
import 'package:money_flow/features/categories/views/widgets/icon_picker_page_view.dart';
import 'package:money_flow/features/categories/views/widgets/icon_picker_search_bar.dart';

/// Dialog allowing the user to search and pick a category icon.
class CategoryIconPickerDialog extends StatelessWidget {
  const CategoryIconPickerDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final layout = IconPickerLayout.fromScreenWidth(
      MediaQuery.sizeOf(context).width,
    );

    return AlertDialog(
      scrollable: true,
      clipBehavior: Clip.antiAlias,
      backgroundColor: context.palette.bg,
      insetPadding: const EdgeInsets.symmetric(
        horizontal: IconPickerLayout.horizontalInset,
        vertical: IconPickerLayout.verticalInset,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: IconPickerLayout.horizontalContentPadding,
        vertical: IconPickerLayout.verticalContentPadding,
      ),
      content: SizedBox(
        width: layout.contentWidth,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const IconPickerSearchBar(),
            const SizedBox(height: 8),
            IconPickerPageView(layout: layout),
            const SizedBox(height: 8),
            const IconPickerAlertDialogFooter(),
          ],
        ),
      ),
    );
  }
}
