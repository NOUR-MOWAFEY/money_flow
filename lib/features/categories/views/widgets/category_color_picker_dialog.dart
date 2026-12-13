import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_color_picker_dialog.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_cubit.dart';
import 'package:money_flow/features/categories/views/widgets/color_picker_alert_dialog_footer.dart';

class CategoryColorPickerDialog extends StatelessWidget {
  const CategoryColorPickerDialog({super.key});

  @override
  Widget build(BuildContext context) {
    final initialColor =
        context.read<NewCategoryCubit>().state.selectedColor ?? Colors.white;
    return CustomColorPickerDialog(
      title: context.l10n.catChooseColor,
      initialColor: initialColor,
      footerBuilder: (_, color) =>
          ColorPickerAlertDialogFooter(currentColor: color),
    );
  }
}
