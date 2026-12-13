import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/features/security/data/security_constants.dart';
import 'package:money_flow/features/security/view_model/app_lock_cubit/app_lock_cubit.dart';
import 'package:money_flow/features/security/view_model/pin_input_controller.dart';
import 'package:money_flow/features/security/views/widgets/lock_header.dart';
import 'package:money_flow/features/security/views/widgets/pin_pad_view_body.dart';

/// Fullscreen lock prompt guarding the app when App Lock is enabled.
class LockView extends StatefulWidget {
  const LockView({super.key});

  @override
  State<LockView> createState() => _LockViewState();
}

class _LockViewState extends State<LockView>
    with SingleTickerProviderStateMixin {
  late final PinInputController _controller;

  @override
  void initState() {
    super.initState();
    final cubit = context.read<AppLockCubit>();
    _controller = PinInputController(
      vsync: this,
      pinLength: cubit.pinLength,
      onPinCompleted: cubit.unlockWithPin,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (cubit.isBiometricEnabled) {
        cubit.unlockWithBiometrics();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<AppLockCubit>();
    final lengthLabel = SecurityConstants.pinLengthLabel(cubit.pinLength);

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: BlocListener<AppLockCubit, AppLockState>(
          listenWhen: (_, state) => state is AppLockError,
          listener: (_, state) {
            if (state is AppLockError) {
              _controller.triggerError(state.message);
            }
          },
          child: PinPadViewBody(
            controller: _controller,
            header: LockHeader(
              subtitle: context.l10n.secEnterPinAccess(lengthLabel),
            ),
            biometricEnabled: cubit.isBiometricEnabled,
            onBiometric: cubit.unlockWithBiometrics,
          ),
        ),
      ),
    );
  }
}
