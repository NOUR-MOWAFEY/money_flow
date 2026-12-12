import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/services/home_widget_service.dart';
import 'package:money_flow/core/services/notification_service.dart';
import 'package:money_flow/features/security/view_model/app_lock_cubit/app_lock_cubit.dart';
import 'package:money_flow/features/transactions/views/add_transaction_view.dart';

/// Listens for pending notification and home-widget quick-add requests and
/// opens [AddTransactionView] on the root navigator once the app is unlocked.
class AddTransactionLaunchListener extends StatefulWidget {
  const AddTransactionLaunchListener({
    super.key,
    required this.child,
    this.notificationService,
    this.homeWidgetService,
  });

  final Widget child;
  final NotificationService? notificationService;
  final HomeWidgetService? homeWidgetService;

  @override
  State<AddTransactionLaunchListener> createState() =>
      _AddTransactionLaunchListenerState();
}

class _AddTransactionLaunchListenerState
    extends State<AddTransactionLaunchListener>
    with WidgetsBindingObserver {
  StreamSubscription<void>? _notificationSub;
  StreamSubscription<WidgetLaunchRequest>? _widgetLaunchSub;

  NotificationService get _notificationService =>
      widget.notificationService ?? NotificationService.instance;

  HomeWidgetService get _homeWidgetService =>
      widget.homeWidgetService ?? HomeWidgetService.instance;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _subscribeToLaunchStreams();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _openPendingAddTransactionIfUnlocked();
    });
  }

  @override
  void didUpdateWidget(covariant AddTransactionLaunchListener oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.notificationService != oldWidget.notificationService ||
        widget.homeWidgetService != oldWidget.homeWidgetService) {
      _cancelLaunchStreams();
      _subscribeToLaunchStreams();
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _cancelLaunchStreams();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _homeWidgetService.drainPendingTransactions();
      _openPendingAddTransactionIfUnlocked();
    }
  }

  void _subscribeToLaunchStreams() {
    _notificationSub = _notificationService.onOpenAddTransaction.listen(
      (_) => _openPendingAddTransactionIfUnlocked(),
    );
    _widgetLaunchSub = _homeWidgetService.onLaunchAddTransaction.listen(
      (_) => _openPendingAddTransactionIfUnlocked(),
    );
  }

  void _cancelLaunchStreams() {
    _notificationSub?.cancel();
    _widgetLaunchSub?.cancel();
  }

  void _openPendingAddTransactionIfUnlocked() {
    if (!mounted) return;
    if (context.read<AppLockCubit>().state is! AppLockUnlocked) return;

    final widgetRequest = _homeWidgetService.consumePendingLaunchRequest();
    if (widgetRequest != null) {
      _pushAddTransactionView(widgetRequest);
      return;
    }

    if (_notificationService.consumePendingAddTransaction()) {
      _pushAddTransactionView();
    }
  }

  void _pushAddTransactionView([WidgetLaunchRequest? request]) {
    Navigator.of(context, rootNavigator: true).push(
      MaterialPageRoute(
        builder: (_) => AddTransactionView(
          initialCategoryTitle: request?.categoryTitle,
          initialIsExpense: request?.isExpense,
          initialAmount: request?.initialAmount,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AppLockCubit, AppLockState>(
      listenWhen: (_, current) => current is AppLockUnlocked,
      listener: (_, _) => _openPendingAddTransactionIfUnlocked(),
      child: widget.child,
    );
  }
}
