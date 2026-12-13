import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_color_picker_dialog.dart';
import 'package:money_flow/features/categories/views/widgets/edit_category_color_picker_dialog_footer.dart';

class EditCategoryColorPickerDialog extends StatelessWidget {
  const EditCategoryColorPickerDialog({super.key, required this.initialColor});

  final Color initialColor;

  @override
  Widget build(BuildContext context) {
    return CustomColorPickerDialog(
      title: context.l10n.catChooseColor,
      initialColor: initialColor,
      footerBuilder: (_, color) =>
          EditCategoryColorPickerDialogFooter(currentColor: color),
    );
  }
}
