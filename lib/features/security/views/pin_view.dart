import 'package:flutter/material.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/security/data/models/pin_screen_mode.dart';
import 'package:money_flow/features/security/data/security_constants.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';
import 'package:money_flow/features/security/view_model/pin_screen_controller.dart';
import 'package:money_flow/features/security/views/widgets/pin_pad_view_body.dart';
import 'package:money_flow/features/security/views/widgets/pin_step_header.dart';

/// Screen for creating, changing, or verifying the user's PIN.
class PinView extends StatefulWidget {
  const PinView({
    super.key,
    required this.mode,
    this.title,
    this.pinLength = SecurityConstants.defaultPinLength,
    this.targetPinLength,
    this.onSuccess,
    this.pinService,
  });

  final PinScreenMode mode;
  final String? title;
  final int pinLength;
  final int? targetPinLength;
  final ValueChanged<String>? onSuccess;
  final PinService? pinService;

  @override
  State<PinView> createState() => _PinViewState();
}

class _PinViewState extends State<PinView> with SingleTickerProviderStateMixin {
  late final PinScreenController _controller;

  @override
  void initState() {
    super.initState();
    _controller = PinScreenController(
      vsync: this,
      mode: widget.mode,
      customTitle: widget.title,
      pinLength: widget.pinLength,
      targetPinLength: widget.targetPinLength,
      pinService: widget.pinService,
      onSuccessCallback: (pin) {
        widget.onSuccess?.call(pin);
        Navigator.of(context).pop(pin);
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: CustomAppBar(
        title: widget.title ?? widget.mode.localizedAppBarTitle(context.l10n),
      ),
      body: SafeArea(
        child: PinPadViewBody(
          controller: _controller,
          header: PinStepHeader(controller: _controller),
        ),
      ),
    );
  }
}
