import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_failure_body.dart';

class TransactionsFailureBody extends StatelessWidget {
  const TransactionsFailureBody({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return SliverFillRemaining(
      hasScrollBody: false,
      child: CustomFailureBody(
        message: message,
        fontSize: 18,
        padding: const EdgeInsets.all(16),
      ),
    );
  }
}
