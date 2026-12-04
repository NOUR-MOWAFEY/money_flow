import 'package:animations/animations.dart';
import 'package:flutter/material.dart';

class CustomFloatingActionButton extends StatelessWidget {
  const CustomFloatingActionButton({
    super.key,
    this.size = 58,
    required this.view,
  });
  final double size;
  final Widget view;

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;

    return OpenContainer(
      closedShape: const CircleBorder(),
      closedColor: primaryColor,

      transitionDuration: const Duration(milliseconds: 450),

      useRootNavigator: true,

      closedBuilder: (context, action) => Container(
        height: size,
        width: size,

        decoration: BoxDecoration(color: primaryColor),

        child: Center(
          child: Icon(
            Icons.add_rounded,
            color: Colors.white,
            size: (28 / 58) * size,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      openBuilder: (context, action) => view,
    );
  }
}
