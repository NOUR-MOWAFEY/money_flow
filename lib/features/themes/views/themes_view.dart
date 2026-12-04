import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/themes/views/widgets/themes_reset_action.dart';
import 'package:money_flow/features/themes/views/widgets/themes_view_body.dart';

class ThemesView extends StatelessWidget {
  const ThemesView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      appBar: CustomAppBar(
        title: 'Themes',
        actions: [ThemesResetAction()],
      ),
      body: SafeArea(child: ThemesViewBody()),
    );
  }
}
