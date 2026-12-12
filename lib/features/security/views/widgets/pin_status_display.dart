import 'package:flutter/material.dart';
import 'package:money_flow/features/security/view_model/pin_input_controller.dart';
import 'package:money_flow/features/security/views/widgets/lock_pin_dots.dart';
import 'package:money_flow/features/security/views/widgets/pin_error_message.dart';

/// Live PIN dot indicator and error message driven by [PinInputController].
class PinStatusDisplay extends StatelessWidget {
  const PinStatusDisplay({super.key, required this.controller});

  final PinInputController controller;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          LockPinDots(
            pinLength: controller.pinLength,
            filledCount: controller.pin.length,
            isError: controller.errorMessage.isNotEmpty,
            shakeAnimation: controller.shakeAnimation,
          ),
          PinErrorMessage(message: controller.errorMessage),
        ],
      ),
    );
  }
}
