import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_app_bar.dart';
import 'package:money_flow/features/security/data/services/app_lock_settings_service.dart';
import 'package:money_flow/features/security/data/services/biometric_service.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';
import 'package:money_flow/features/security/view_model/security_settings_cubit/security_settings_cubit.dart';
import 'package:money_flow/features/security/views/widgets/security_settings_view_body.dart';

/// Settings screen for configuring App Lock, biometrics, and PIN management.
class SecuritySettingsView extends StatelessWidget {
  const SecuritySettingsView({
    super.key,
    this.pinService,
    this.biometricService,
    this.settingsService,
  });

  final PinService? pinService;
  final BiometricService? biometricService;
  final AppLockSettingsService? settingsService;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SecuritySettingsCubit(
        pinService: pinService ?? PinService(),
        biometricService: biometricService ?? BiometricService(),
        settingsService: settingsService ?? AppLockSettingsService(),
      ),
      child: Scaffold(
        appBar: CustomAppBar(title: context.l10n.secTitle),
        body: const SecuritySettingsViewBody(),
      ),
    );
  }
}
