import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_loading.dart';

class BudgetLoadingBody extends StatelessWidget {
  const BudgetLoadingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomLoading(
      color: context.palette.loadingIndicator,
      height: MediaQuery.sizeOf(context).height - 280,
    );
  }
}
