import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/features/categories/view_models/icon_picker_helper.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_cubit.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_state.dart';
import 'package:money_flow/features/categories/views/widgets/icon_picker_action_buttons.dart';
import 'package:money_flow/features/categories/views/widgets/page_number_indicator.dart';

/// Footer displaying the current icon page indicator and dialog action buttons.
class IconPickerAlertDialogFooter extends StatelessWidget {
  const IconPickerAlertDialogFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewCategoryCubit, NewCategoryState>(
      buildWhen: (previous, current) =>
          previous.currentPageIndex != current.currentPageIndex ||
          previous.icons != current.icons ||
          previous.selectedIcon != current.selectedIcon,
      builder: (context, state) {
        final pageText = IconPickerHelper.formatPageIndicator(
          currentPageIndex: state.currentPageIndex,
          totalPages: state.totalPages,
        );

        return SizedBox(
          height: 42,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              PageNumberIndicator(pageText: pageText),
              IconPickerActionButtons(
                onCancel: () => Navigator.pop(context),
                onUse: state.selectedIcon == null
                    ? null
                    : () => Navigator.pop(context, state.selectedIcon),
              ),
            ],
          ),
        );
      },
    );
  }
}
