import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/view_header.dart';

class TransactionsHistoryHeader extends StatelessWidget {
  const TransactionsHistoryHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final canPop = Navigator.of(context).canPop();

    return canPop
        ? const SizedBox()
        : ViewHeader(
            title: context.l10n.historyTitle,
            subtitle: context.l10n.historySubtitle,
          );
  }
}
