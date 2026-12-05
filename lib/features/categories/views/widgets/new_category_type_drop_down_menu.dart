import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_cubit.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_state.dart';
import 'package:money_flow/features/categories/views/widgets/category_type_dropdown.dart';

class NewCategoryTypeDropDownMenu extends StatelessWidget {
  const NewCategoryTypeDropDownMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NewCategoryCubit, NewCategoryState>(
      buildWhen: (prev, curr) => prev.selectedType != curr.selectedType,
      builder: (context, state) {
        return CategoryTypeDropdown(
          selectedType: state.selectedType,
          onSelected: context.read<NewCategoryCubit>().selectType,
        );
      },
    );
  }
}
