import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class CustomSectionHeader extends StatelessWidget {
  const CustomSectionHeader({
    super.key,
    required this.title,
    this.isSmall = false,
  });

  final String title;
  final bool isSmall;

  @override
  Widget build(BuildContext context) {
    return CustomText(
      title,
      style: isSmall
          ? const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)
          : const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
    );
  }
}
