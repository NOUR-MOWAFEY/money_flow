import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/constants/app_theme.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/services/home_widget_service.dart';
import 'package:money_flow/core/services/notification_service.dart';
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

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await _initializeStorage();
  runApp(MoneyFlowApp(isFirstTime: HiveService.isFirstTime));
}

Future<void> _initializeStorage() async {
  await Hive.initFlutter();
  HiveService.registerAdapters();
  await Future.wait([
    AppLockSettingsService.init(),
    HiveService.openBoxes(),
    NotificationService.instance.init(),
  ]);
  await HomeWidgetService.instance.init();

  final reminderSettings = HiveService.instance.userStorage
      .getReminderSettings();
  if (reminderSettings.isEnabled) {
    await NotificationService.instance.syncSchedule(reminderSettings);
  }
}

class MoneyFlowApp extends StatelessWidget {
  const MoneyFlowApp({super.key, this.isFirstTime});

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
        child: BlocSelector<ThemeCubit, ThemeState, Color>(
          selector: (state) => state.primaryColor,
          builder: (context, primaryColor) {
            return MaterialApp(
              title: 'Money Flow',
              debugShowCheckedModeBanner: false,
              theme: AppTheme.mainTheme(primaryColor: primaryColor),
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
