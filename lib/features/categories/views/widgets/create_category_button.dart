import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_button.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_cubit.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_state.dart';

class CreateCategoryButton extends StatelessWidget {
  const CreateCategoryButton({super.key, required this.formKey});

  final GlobalKey<FormState> formKey;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewCategoryCubit, NewCategoryState>(
      buildWhen: (prev, curr) =>
          (prev is NewCategoryLoading) != (curr is NewCategoryLoading),
      builder: (context, state) {
        return state is NewCategoryLoading
            ? const SizedBox()
            : Padding(
                padding: const EdgeInsets.only(bottom: 32, left: 20, right: 20),
                child: CustomButton(
                  title: context.l10n.commonCreate,
                  onTap: () async {
                    if (formKey.currentState!.validate()) {
                      await context.read<NewCategoryCubit>().saveCategory();
                    }
                  },
                ),
              );
      },
    );
  }
}
