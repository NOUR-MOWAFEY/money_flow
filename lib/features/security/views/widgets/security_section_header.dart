import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_section_header.dart';

class SecuritySectionHeader extends StatelessWidget {
  const SecuritySectionHeader({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return CustomSectionHeader(title: title, isSmall: true);
  }
}
