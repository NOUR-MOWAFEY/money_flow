import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/features/categories/view_models/edit_category_cubit/edit_category_cubit.dart';
import 'package:money_flow/features/categories/views/widgets/category_name_field.dart';

class EditCategoryNameField extends StatelessWidget {
  const EditCategoryNameField({super.key});

  @override
  Widget build(BuildContext context) {
    return CategoryNameField(
      controller: context.read<EditCategoryCubit>().nameController,
    );
  }
}
