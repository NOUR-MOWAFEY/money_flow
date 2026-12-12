import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/features/security/data/services/app_lock_settings_service.dart';
import 'package:money_flow/features/security/data/services/biometric_service.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';
import 'package:money_flow/features/security/view_model/app_lock_cubit/app_lock_cubit.dart';
import 'package:money_flow/features/security/views/lock_view.dart';

/// Gates [child] behind [LockView] by providing and observing [AppLockCubit].
///
/// Defers mounting [child] until the first successful unlock, then keeps it
/// mounted underneath a fast fade transition so unlocking feels instant and
/// preserves navigation state across re-locks.
class AppLockGate extends StatelessWidget {
  const AppLockGate({
    super.key,
    required this.child,
    this.pinService,
    this.biometricService,
    this.settingsService,
  });

  final Widget child;
  final PinService? pinService;
  final BiometricService? biometricService;
  final AppLockSettingsService? settingsService;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AppLockCubit(
        pinService: pinService ?? PinService(),
        biometricService: biometricService ?? BiometricService(),
        settingsService: settingsService ?? AppLockSettingsService(),
      ),
      child: _AppLockGateContent(child: child),
    );
  }
}

class _AppLockGateContent extends StatefulWidget {
  const _AppLockGateContent({required this.child});

  final Widget child;

  @override
  State<_AppLockGateContent> createState() => _AppLockGateContentState();
}

class _AppLockGateContentState extends State<_AppLockGateContent> {
  bool _hasUnlockedOnce = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AppLockCubit, AppLockState>(
      builder: (context, state) {
        final isUnlocked = state is AppLockUnlocked;
        if (isUnlocked && !_hasUnlockedOnce) {
          _hasUnlockedOnce = true;
        }

        return Stack(
          fit: StackFit.expand,
          children: [
            if (_hasUnlockedOnce)
              IgnorePointer(
                ignoring: !isUnlocked,
                child: ExcludeSemantics(
                  excluding: !isUnlocked,
                  child: widget.child,
                ),
              ),
            IgnorePointer(
              ignoring: isUnlocked,
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: isUnlocked
                    ? const SizedBox.shrink(key: ValueKey('unlocked'))
                    : const LockView(key: ValueKey('locked')),
              ),
            ),
          ],
        );
      },
    );
  }
}
