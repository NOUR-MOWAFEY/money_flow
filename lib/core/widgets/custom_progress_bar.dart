import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';

class CustomProgressBar extends StatelessWidget {
  const CustomProgressBar({
    super.key,
    required this.progress,
    required this.color,
    this.height = 8,
    this.borderRadius = 6,
    this.backgroundColor,
    this.showShadow = false,
  });

  final double progress;
  final Color color;
  final double height;
  final double borderRadius;
  final Color? backgroundColor;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);
    final clampedProgress = progress.clamp(0.0, 1.0);
    final effectiveBg = backgroundColor ?? context.palette.subtleFill;

    return Stack(
      children: [
        Container(
          height: height,
          width: double.infinity,
          decoration: BoxDecoration(
            color: effectiveBg,
            borderRadius: radius,
          ),
        ),
        FractionallySizedBox(
          widthFactor: clampedProgress,
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: color,
              borderRadius: radius,
              boxShadow: showShadow
                  ? [
                      BoxShadow(
                        color: color.withValues(alpha: 0.3),
                        blurRadius: 4,
                        offset: const Offset(0, 1),
                      ),
                    ]
                  : null,
            ),
          ),
        ),
      ],
    );
  }
}
