import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/constants/app_palette.dart';

/// Adds a non-interactive bottom gradient fade over [child] so scrolling
/// content dissolves smoothly behind a floating or bottom-aligned [bottomChild].
class BottomFadeOverlay extends StatelessWidget {
  const BottomFadeOverlay({
    super.key,
    required this.child,
    this.bottomChild,
    this.fadeHeight = AppDimensions.viewBottomSpaceWithFlaotingbutton,
    this.fadeColor,
  });

  final Widget child;
  final Widget? bottomChild;
  final double fadeHeight;
  final Color? fadeColor;

  @override
  Widget build(BuildContext context) {
    final color = fadeColor ?? context.palette.bg;

    return Stack(
      children: [
        child,
        Positioned(
          left: 0,
          right: 0,
          bottom: 0,
          height: fadeHeight,
          child: IgnorePointer(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [color.withAlpha(0), color.withAlpha(210), color],
                  stops: const [0.0, 0.55, 1.0],
                ),
              ),
            ),
          ),
        ),
        if (bottomChild != null)
          Align(alignment: Alignment.bottomCenter, child: bottomChild!),
      ],
    );
  }
}
