import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_loading.dart';

class ReportsLoadingBody extends StatelessWidget {
  const ReportsLoadingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomLoading(
      height: MediaQuery.sizeOf(context).height - 320,
    );
  }
}
