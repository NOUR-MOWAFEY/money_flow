import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_theme.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/home/view_models/balance_visibility_cubit/balance_visibility_cubit.dart';
import 'package:money_flow/features/onboarding/views/onboarding_view.dart';
import 'package:money_flow/features/security/data/services/app_lock_settings_service.dart';
import 'package:money_flow/features/security/data/services/biometric_service.dart';
import 'package:money_flow/features/security/data/services/pin_service.dart';
import 'package:money_flow/features/security/view_model/app_lock_cubit/app_lock_cubit.dart';
import 'package:money_flow/features/security/views/app_lock_gate.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_cubit.dart';
import 'package:money_flow/features/themes/view_models/theme_cubit/theme_state.dart';
import 'package:money_flow/features/transactions/view_models/transactions_cubit/transactions_cubit.dart';
import 'package:money_flow/main_nav_view.dart';
import 'package:toastification/toastification.dart';

/// Root application widget wiring global state providers, theme, and entry route.
class MoneyFlowApp extends StatelessWidget {
  const MoneyFlowApp({super.key, this.isFirstTime});

  /// Optional override for whether to show onboarding (useful in widget tests).
  final bool? isFirstTime;

  @override
  Widget build(BuildContext context) {
    final showOnboarding = isFirstTime ?? HiveService.isFirstTime;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) =>
              TransactionsCubit(HiveService.instance)..getAllTransactions(),
        ),
        BlocProvider(
          create: (_) => AppLockCubit(
            pinService: PinService(),
            biometricService: BiometricService(),
            settingsService: AppLockSettingsService(),
          ),
        ),
        BlocProvider(create: (_) => BalanceVisibilityCubit()),
        BlocProvider(create: (_) => ThemeCubit()),
      ],
      child: ToastificationWrapper(
        child: BlocBuilder<ThemeCubit, ThemeState>(
          builder: (context, themeState) {
            return MaterialApp(
              title: 'Money Flow',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.buildTheme(
                style: themeState.style,
                primaryColor: themeState.primaryColor,
              ),
              home: showOnboarding
                  ? const OnboardingView()
                  : const AppLockGate(child: MainNavView()),
            );
          },
        ),
      ),
    );
  }
}
