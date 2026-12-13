import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/home/view_models/balance_visibility_cubit/balance_visibility_cubit.dart';

class CurrentBalanceText extends StatefulWidget {
  const CurrentBalanceText({super.key, this.balance = 0, this.text});
  final double balance;
  final String? text;

  @override
  State<CurrentBalanceText> createState() => _CurrentBalanceTextState();
}

class _CurrentBalanceTextState extends State<CurrentBalanceText> {
  late final Stream<BoxEvent> _userStream;

  @override
  void initState() {
    super.initState();
    _userStream = HiveService.watchUserModel();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<BoxEvent>(
      stream: _userStream,
      builder: (context, _) {
        final rawCurrency =
            HiveService.getUserModel()?.defaultCurrency ?? 'EGP';

        return BlocBuilder<BalanceVisibilityCubit, bool>(
          builder: (context, isHidden) {
            final displayText =
                widget.text ??
                context.formatCurrency(
                  rawCurrency,
                  isHidden ? '••••••' : widget.balance.toStringAsFixed(2),
                );

            return FittedBox(
              fit: BoxFit.scaleDown,
              child: CustomText(
                displayText,
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: context.palette.text,
                ),
              ),
            );
          },
        );
      },
    );
  }
}
