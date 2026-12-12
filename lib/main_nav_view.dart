import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/navigation/add_transaction_launch_listener.dart';
import 'package:money_flow/core/services/home_widget_service.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/features/budget/views/budget_view.dart';
import 'package:money_flow/features/home/views/home_view.dart';
import 'package:money_flow/features/reports/views/reports_view.dart';
import 'package:money_flow/features/settings/views/settings_view.dart';
import 'package:money_flow/features/transactions_history/views/transactions_history_view.dart';
import 'package:persistent_bottom_nav_bar_v2/persistent_bottom_nav_bar_v2.dart';

/// Root bottom-navigation shell hosting the primary app tabs.
class MainNavView extends StatelessWidget {
  const MainNavView({
    super.key,
    this.notificationService,
    this.homeWidgetService,
  });

  final NotificationService? notificationService;
  final HomeWidgetService? homeWidgetService;

  static const double _navIconSize = 22;
  static const EdgeInsets _navBarPadding = EdgeInsets.symmetric(
    vertical: 20,
    horizontal: 4,
  );

  static const List<_MainNavTab> _tabs = [
    _MainNavTab(
      label: 'Home',
      icon: FontAwesomeIcons.solidHouse,
      screen: HomeView(),
    ),
    _MainNavTab(
      label: 'Charts',
      icon: FontAwesomeIcons.chartSimple,
      screen: ReportsView(),
    ),
    _MainNavTab(
      label: 'Budget',
      icon: FontAwesomeIcons.wallet,
      screen: BudgetView(),
    ),
    _MainNavTab(
      label: 'History',
      icon: FontAwesomeIcons.clockRotateLeft,
      screen: TransactionsHistoryView(),
    ),
    _MainNavTab(
      label: 'Settings',
      icon: FontAwesomeIcons.gear,
      screen: SettingsView(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;

    return AddTransactionLaunchListener(
      notificationService: notificationService,
      homeWidgetService: homeWidgetService,
      child: PersistentTabView(
        tabs: _tabs
            .map(
              (tab) => _buildTabConfig(
                tab,
                activeColor: palette.primary,
                inactiveColor: palette.textSubtle,
              ),
            )
            .toList(),
        navBarOverlap: const NavBarOverlap.full(),
        backgroundColor: Colors.transparent,
        keepNavigatorHistory: false,
        resizeToAvoidBottomInset: false,
        navBarBuilder: (navBarConfig) => _buildNavBar(navBarConfig, palette.bg),
      ),
    );
  }

  PersistentTabConfig _buildTabConfig(
    _MainNavTab tab, {
    required Color activeColor,
    required Color inactiveColor,
  }) {
    return PersistentTabConfig(
      screen: tab.screen,
      item: ItemConfig(
        icon: FaIcon(tab.icon, semanticLabel: tab.label),
        iconSize: _navIconSize,
        inactiveForegroundColor: inactiveColor,
        activeForegroundColor: activeColor,
        activeColorSecondary: activeColor,
      ),
    );
  }

  Widget _buildNavBar(NavBarConfig navBarConfig, Color barColor) {
    return Style9BottomNavBar(
      navBarConfig: navBarConfig,
      navBarDecoration: NavBarDecoration(padding: _navBarPadding, color: barColor),
    );
  }
}

class _MainNavTab {
  const _MainNavTab({
    required this.label,
    required this.icon,
    required this.screen,
  });

  final String label;
  final FaIconData icon;
  final Widget screen;
}
