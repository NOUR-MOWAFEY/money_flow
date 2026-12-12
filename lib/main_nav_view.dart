import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/services/home_widget_service.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/features/budget/views/budget_view.dart';
import 'package:money_flow/features/home/views/home_view.dart';
import 'package:money_flow/features/reports/views/reports_view.dart';
import 'package:money_flow/features/security/view_model/app_lock_cubit/app_lock_cubit.dart';
import 'package:money_flow/features/settings/views/settings_view.dart';
import 'package:money_flow/features/transactions/views/add_transaction_view.dart';
import 'package:money_flow/features/transactions_history/views/transactions_history_view.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

class MainNavView extends StatefulWidget {
  const MainNavView({super.key});

  @override
  State<MainNavView> createState() => _MainNavViewState();
}

class _MainNavViewState extends State<MainNavView> with WidgetsBindingObserver {
  StreamSubscription<void>? _notificationSub;
  StreamSubscription<WidgetLaunchRequest>? _widgetLaunchSub;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _notificationSub = NotificationService.instance.onOpenAddTransaction.listen(
      (_) => _openPendingAddTransactionIfUnlocked(),
    );
    _widgetLaunchSub = HomeWidgetService.instance.onLaunchAddTransaction.listen(
      (_) => _openPendingAddTransactionIfUnlocked(),
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _openPendingAddTransactionIfUnlocked();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _notificationSub?.cancel();
    _widgetLaunchSub?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      HomeWidgetService.instance.drainPendingTransactions();
      _openPendingAddTransactionIfUnlocked();
    }
  }

  void _openPendingAddTransactionIfUnlocked() {
    if (!mounted) return;
    final appLockState = context.read<AppLockCubit>().state;
    if (appLockState is! AppLockUnlocked) return;

    final widgetRequest = HomeWidgetService.instance
        .consumePendingLaunchRequest();
    if (widgetRequest != null) {
      Navigator.of(context, rootNavigator: true).push(
        MaterialPageRoute(
          builder: (_) => AddTransactionView(
            initialCategoryTitle: widgetRequest.categoryTitle,
            initialIsExpense: widgetRequest.isExpense,
            initialAmount: widgetRequest.initialAmount,
          ),
        ),
      );
      return;
    }

    if (!NotificationService.instance.consumePendingAddTransaction()) return;

    Navigator.of(
      context,
      rootNavigator: true,
    ).push(MaterialPageRoute(builder: (_) => const AddTransactionView()));
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final activeColor = palette.primary;
    final inactiveColor = palette.textSubtle;

    return BlocListener<AppLockCubit, AppLockState>(
      listenWhen: (_, current) => current is AppLockUnlocked,
      listener: (_, _) => _openPendingAddTransactionIfUnlocked(),
      child: PersistentTabView(
        tabs: _buildTabs(activeColor, inactiveColor),
        navBarOverlap: const NavBarOverlap.full(),
        backgroundColor: Colors.transparent,
        keepNavigatorHistory: false,
        resizeToAvoidBottomInset: false,
        navBarBuilder: (navBarConfig) => _buildNavBar(navBarConfig, palette.bg),
      ),
    );
  }

  // ---------- Tabs ----------
  List<PersistentTabConfig> _buildTabs(Color activeColor, Color inactiveColor) {
    return [
      _homeTab(activeColor, inactiveColor),
      _chartsTab(activeColor, inactiveColor),
      _budgetTab(activeColor, inactiveColor),
      _transactionsHistoryTab(activeColor, inactiveColor),
      _settingsTab(activeColor, inactiveColor),
    ];
  }

  PersistentTabConfig _homeTab(Color activeColor, Color inactiveColor) {
    return PersistentTabConfig(
      screen: const HomeView(),
      item: _customIconConfig(
        FontAwesomeIcons.solidHouse,
        "Home",
        activeColor,
        inactiveColor,
      ),
    );
  }

  PersistentTabConfig _chartsTab(Color activeColor, Color inactiveColor) {
    return PersistentTabConfig(
      screen: const ReportsView(),
      item: _customIconConfig(
        FontAwesomeIcons.chartSimple,
        "Charts",
        activeColor,
        inactiveColor,
      ),
    );
  }

  PersistentTabConfig _budgetTab(Color activeColor, Color inactiveColor) {
    return PersistentTabConfig(
      screen: const BudgetView(),
      item: _customIconConfig(
        FontAwesomeIcons.wallet,
        "Budget",
        activeColor,
        inactiveColor,
      ),
    );
  }

  PersistentTabConfig _transactionsHistoryTab(
    Color activeColor,
    Color inactiveColor,
  ) {
    return PersistentTabConfig(
      screen: const TransactionsHistoryView(),
      item: _customIconConfig(
        FontAwesomeIcons.clockRotateLeft,
        "History",
        activeColor,
        inactiveColor,
      ),
    );
  }

  PersistentTabConfig _settingsTab(Color activeColor, Color inactiveColor) {
    return PersistentTabConfig(
      screen: const SettingsView(),
      item: _customIconConfig(
        FontAwesomeIcons.gear,
        "Settings",
        activeColor,
        inactiveColor,
      ),
    );
  }

  // ---------- Shared Item Config ----------
  ItemConfig _customIconConfig(
    FaIconData? activeIcon,
    String title,
    Color activeColor,
    Color inactiveColor,
  ) {
    return ItemConfig(
      icon: FaIcon(activeIcon),
      iconSize: 22,
      inactiveForegroundColor: inactiveColor,
      activeForegroundColor: activeColor,
      activeColorSecondary: activeColor,
    );
  }

  // ---------- Nav Bar ----------
  Widget _buildNavBar(NavBarConfig navBarConfig, Color barColor) {
    return ClipRRect(
      // borderRadius: BorderRadius.circular(32),
      child: Style9BottomNavBar(
        navBarConfig: navBarConfig,
        navBarDecoration: _navBarDecoration(barColor),
      ),
    );
  }

  NavBarDecoration _navBarDecoration(Color barColor) {
    return NavBarDecoration(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 4),
      color: barColor,
    );
  }
}
