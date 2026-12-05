import 'package:flutter/material.dart';

class CustomProgressBar extends StatelessWidget {
  const CustomProgressBar({
    super.key,
    required this.progress,
    required this.color,
    this.height = 8,
    this.borderRadius = 6,
    this.backgroundColor = Colors.white10,
    this.showShadow = false,
  });

  final double progress;
  final Color color;
  final double height;
  final double borderRadius;
  final Color backgroundColor;
  final bool showShadow;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(borderRadius);
    final clampedProgress = progress.clamp(0.0, 1.0);

    return Stack(
      children: [
        Container(
          height: height,
          width: double.infinity,
          decoration: BoxDecoration(
            color: backgroundColor,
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
