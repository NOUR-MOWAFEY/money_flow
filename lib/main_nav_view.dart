import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/navigation/add_transaction_launch_listener.dart';
import 'package:money_flow/core/services/home_widget_service.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/features/budget/views/budget_view.dart';
import 'package:money_flow/features/home/views/home_view.dart';
import 'package:money_flow/features/reports/views/reports_view.dart';
import 'package:money_flow/features/settings/views/settings_view.dart';
import 'package:money_flow/features/transactions_history/views/transactions_history_view.dart';
import 'package:money_flow/l10n/app_localizations.dart';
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

  static final List<_MainNavTab> _tabs = [
    _MainNavTab(
      labelBuilder: (l10n) => l10n.navHome,
      icon: FontAwesomeIcons.solidHouse,
      screen: const HomeView(),
    ),
    _MainNavTab(
      labelBuilder: (l10n) => l10n.navCharts,
      icon: FontAwesomeIcons.chartSimple,
      screen: const ReportsView(),
    ),
    _MainNavTab(
      labelBuilder: (l10n) => l10n.navBudget,
      icon: FontAwesomeIcons.wallet,
      screen: const BudgetView(),
    ),
    _MainNavTab(
      labelBuilder: (l10n) => l10n.navHistory,
      icon: FontAwesomeIcons.clockRotateLeft,
      screen: const TransactionsHistoryView(),
    ),
    _MainNavTab(
      labelBuilder: (l10n) => l10n.navSettings,
      icon: FontAwesomeIcons.gear,
      screen: const SettingsView(),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final l10n = context.l10n;

    return AddTransactionLaunchListener(
      notificationService: notificationService,
      homeWidgetService: homeWidgetService,
      child: PersistentTabView(
        tabs: _tabs
            .map(
              (tab) => _buildTabConfig(
                tab,
                label: tab.labelBuilder(l10n),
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
    required String label,
    required Color activeColor,
    required Color inactiveColor,
  }) {
    return PersistentTabConfig(
      screen: tab.screen,
      item: ItemConfig(
        icon: FaIcon(tab.icon, semanticLabel: label),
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
    required this.labelBuilder,
    required this.icon,
    required this.screen,
  });

  final String Function(AppLocalizations l10n) labelBuilder;
  final FaIconData icon;
  final Widget screen;
}
