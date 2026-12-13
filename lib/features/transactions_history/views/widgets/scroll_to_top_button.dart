import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';

/// Small floating button shown above the primary FAB to jump back to the top.
class ScrollToTopButton extends StatelessWidget {
  const ScrollToTopButton({
    super.key,
    required this.visible,
    required this.onPressed,
  });

  final bool visible;
  final VoidCallback onPressed;

  static const double _buttonSize = 40;
  static const Duration _animationDuration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return AnimatedSwitcher(
      duration: _animationDuration,
      switchInCurve: Curves.easeOutBack,
      switchOutCurve: Curves.easeIn,
      transitionBuilder: (child, animation) => FadeTransition(
        opacity: animation,
        child: ScaleTransition(scale: animation, child: child),
      ),
      child: visible
          ? Padding(
              key: const ValueKey('scroll-to-top-visible'),
              padding: const EdgeInsets.only(bottom: 10),
              child: Tooltip(
                message: context.l10n.historyScrollToTop,
                child: Material(
                  color: palette.surfaceElevated,
                  shape: CircleBorder(
                    side: BorderSide(color: palette.subtleBorder),
                  ),
                  elevation: 4,
                  shadowColor: Colors.black26,
                  child: InkWell(
                    customBorder: const CircleBorder(),
                    onTap: onPressed,
                    child: SizedBox(
                      width: _buttonSize,
                      height: _buttonSize,
                      child: Icon(
                        Icons.keyboard_arrow_up_rounded,
                        color: palette.icon,
                        size: 24,
                      ),
                    ),
                  ),
                ),
              ),
            )
          : const SizedBox.shrink(key: ValueKey('scroll-to-top-hidden')),
    );
  }
}
