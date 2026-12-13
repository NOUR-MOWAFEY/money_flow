import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/environments/views/widgets/closed_environments_view_body.dart';

class ClosedEnvironmentsView extends StatelessWidget {
  const ClosedEnvironmentsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: context.l10n.envClosedTitle),
      body: const ClosedEnvironmentsViewBody(),
    );
  }
}
