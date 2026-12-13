import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/animations/dialog_open_animation.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_cubit.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_state.dart';
import 'package:money_flow/features/categories/views/widgets/category_icon_picker_dialog.dart';

class NewCategoryIconButton extends StatelessWidget {
  const NewCategoryIconButton({
    super.key,
    this.icon,
    this.onTap,
  });

  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(context.l10n.catIconLabel),
        const SizedBox(height: 8),
        InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap ??
              () async {
                FocusManager.instance.primaryFocus?.unfocus();

                final cubit = context.read<NewCategoryCubit>();

                await showDialog(
                  context: context,
                  builder: (context) => BlocProvider.value(
                    value: cubit,
                    child: const DialogOpenAnimation(
                      child: CategoryIconPickerDialog(),
                    ),
                  ),
                );
              },
          child: Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: context.palette.surface,
            ),
            child: Center(
              child: _buildIcon(context),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildIcon(BuildContext context) {
    final iconColor = context.palette.icon;
    if (icon != null) {
      return Icon(
        icon,
        size: 28,
        color: iconColor,
      );
    }

    return BlocBuilder<NewCategoryCubit, NewCategoryState>(
      buildWhen: (prev, curr) => prev.selectedIcon != curr.selectedIcon,
      builder: (context, state) => Icon(
        state.selectedIcon?.icon ?? Icons.style_rounded,
        size: 28,
        color: iconColor,
      ),
    );
  }
}
