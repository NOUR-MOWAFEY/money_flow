import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_failure_body.dart';

class ReportsFailureBody extends StatelessWidget {
  const ReportsFailureBody({super.key, required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return CustomFailureBody(
      message: message,
      height: MediaQuery.sizeOf(context).height - 320,
    );
  }
}
