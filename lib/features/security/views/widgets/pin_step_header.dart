import 'package:flutter/material.dart';
import 'package:money_flow/features/security/view_model/pin_screen_controller.dart';
import 'package:money_flow/features/security/views/widgets/lock_header.dart';

/// Reactive header for multi-step PIN flows driven by [PinScreenController].
class PinStepHeader extends StatelessWidget {
  const PinStepHeader({super.key, required this.controller});

  final PinScreenController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => LockHeader(
        icon: controller.stepIcon,
        title: controller.stepTitle,
        subtitle: controller.stepSubtitle,
      ),
    );
  }
}
