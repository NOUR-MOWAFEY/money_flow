import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_cubit.dart';
import 'package:money_flow/features/categories/views/widgets/category_name_field.dart';

class NewCategoryNameField extends StatelessWidget {
  const NewCategoryNameField({super.key});

  @override
  Widget build(BuildContext context) {
    return CategoryNameField(
      controller: context.read<NewCategoryCubit>().nameController,
    );
  }
}
