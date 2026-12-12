import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';

class GreetingHeaderActionButton extends StatelessWidget {
  const GreetingHeaderActionButton({
    super.key,
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.isActive = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isActive
                  ? palette.primary.withValues(alpha: 0.25)
                  : palette.surface,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isActive
                    ? palette.primary.withValues(alpha: 0.6)
                    : palette.subtleBorder,
                width: 1,
              ),
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Icon(
                  icon,
                  key: ValueKey(icon),
                  size: 20,
                  color: isActive ? palette.primary : palette.icon,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
