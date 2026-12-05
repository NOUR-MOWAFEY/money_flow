import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/features/security/view_model/app_lock_cubit/app_lock_cubit.dart';
import 'package:money_flow/features/security/views/lock_view.dart';

/// Gates [child] behind [LockView] based on [AppLockCubit] state.
///
/// Defers mounting [child] until the first successful unlock, then keeps it
/// mounted underneath a fast fade transition so unlocking feels instant and
/// preserves navigation state across re-locks.
class AppLockGate extends StatefulWidget {
  const AppLockGate({super.key, required this.child});

  final Widget child;

  @override
  State<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends State<AppLockGate> {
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
