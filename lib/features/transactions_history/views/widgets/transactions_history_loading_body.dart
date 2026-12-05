import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_loading.dart';

class TransactionsHistoryLoadingBody extends StatelessWidget {
  const TransactionsHistoryLoadingBody({super.key});

  @override
  Widget build(BuildContext context) {
    return const CustomLoading(
      padding: EdgeInsets.symmetric(vertical: 40),
    );
  }
}
