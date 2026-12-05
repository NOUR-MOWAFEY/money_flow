import 'package:flutter/material.dart';

class CustomLoading extends StatelessWidget {
  const CustomLoading({
    super.key,
    this.color,
    this.height,
    this.padding,
  });

  final Color? color;
  final double? height;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    Widget child = Center(
      child: CircularProgressIndicator(
        color: color ?? Theme.of(context).primaryColor,
      ),
    );

    if (padding != null) {
      child = Padding(padding: padding!, child: child);
    }

    if (height != null) {
      child = SizedBox(height: height, child: child);
    }

    return child;
  }
}
