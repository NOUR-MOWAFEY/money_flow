import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/features/categories/view_models/edit_category_cubit/edit_category_cubit.dart';
import 'package:money_flow/features/categories/view_models/edit_category_cubit/edit_category_state.dart';
import 'package:money_flow/features/categories/views/widgets/category_type_dropdown.dart';

class EditCategoryTypeDropDownMenu extends StatelessWidget {
  const EditCategoryTypeDropDownMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<EditCategoryCubit, EditCategoryState>(
      buildWhen: (prev, curr) => prev.selectedType != curr.selectedType,
      builder: (context, state) {
        return CategoryTypeDropdown(
          selectedType: state.selectedType,
          onSelected: context.read<EditCategoryCubit>().selectType,
        );
      },
    );
  }
}
