import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/themes/views/widgets/themes_reset_action.dart';
import 'package:money_flow/features/themes/views/widgets/themes_view_body.dart';

class ThemesView extends StatelessWidget {
  const ThemesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: context.l10n.settingsThemes,
        actions: const [ThemesResetAction()],
      ),
      body: const SafeArea(child: ThemesViewBody()),
    );
  }
}
