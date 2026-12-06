import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_colors.dart';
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
  // ---------- Colors ----------
  static const Color _inactiveColor = Colors.white24;
  static final Color _barColor = AppColors.bg;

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

    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(builder: (_) => const AddTransactionView()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final activeColor = Theme.of(context).primaryColor;

    return BlocListener<AppLockCubit, AppLockState>(
      listenWhen: (_, current) => current is AppLockUnlocked,
      listener: (_, _) => _openPendingAddTransactionIfUnlocked(),
      child: PersistentTabView(
        tabs: _buildTabs(activeColor),
        navBarOverlap: const NavBarOverlap.full(),
        backgroundColor: Colors.transparent,
        keepNavigatorHistory: false,
        resizeToAvoidBottomInset: false,
        navBarBuilder: (navBarConfig) => _buildNavBar(navBarConfig),
      ),
    );
  }

  // ---------- Tabs ----------
  List<PersistentTabConfig> _buildTabs(Color activeColor) {
    return [
      _homeTab(activeColor),
      _chartsTab(activeColor),
      _budgetTab(activeColor),
      _transactionsHistoryTab(activeColor),
      _settingsTab(activeColor),
    ];
  }

  PersistentTabConfig _homeTab(Color activeColor) {
    return PersistentTabConfig(
      screen: const HomeView(),
      item: _customIconConfig(FontAwesomeIcons.solidHouse, "Home", activeColor),
    );
  }

  PersistentTabConfig _chartsTab(Color activeColor) {
    return PersistentTabConfig(
      screen: const ReportsView(),
      item: _customIconConfig(
        FontAwesomeIcons.chartSimple,
        "Charts",
        activeColor,
      ),
    );
  }

  PersistentTabConfig _budgetTab(Color activeColor) {
    return PersistentTabConfig(
      screen: const BudgetView(),
      item: _customIconConfig(FontAwesomeIcons.wallet, "Budget", activeColor),
    );
  }

  PersistentTabConfig _transactionsHistoryTab(Color activeColor) {
    return PersistentTabConfig(
      screen: const TransactionsHistoryView(),
      item: _customIconConfig(
        FontAwesomeIcons.clockRotateLeft,
        "History",
        activeColor,
      ),
    );
  }

  PersistentTabConfig _settingsTab(Color activeColor) {
    return PersistentTabConfig(
      screen: const SettingsView(),
      item: _customIconConfig(FontAwesomeIcons.gear, "Settings", activeColor),
    );
  }

  // ---------- Shared Item Config ----------
  ItemConfig _customIconConfig(
    FaIconData? activeIcon,
    String title,
    Color activeColor,
  ) {
    return ItemConfig(
      icon: FaIcon(activeIcon),
      iconSize: 22,
      inactiveForegroundColor: _inactiveColor,
      activeForegroundColor: activeColor,
      activeColorSecondary: activeColor,
    );
  }

  // ---------- Nav Bar ----------
  Widget _buildNavBar(NavBarConfig navBarConfig) {
    return ClipRRect(
      // borderRadius: BorderRadius.circular(32),
      child: Style9BottomNavBar(
        navBarConfig: navBarConfig,
        navBarDecoration: _navBarDecoration(),
      ),
    );
  }

  NavBarDecoration _navBarDecoration() {
    return NavBarDecoration(
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 4),
      color: _barColor,
    );
  }
}
