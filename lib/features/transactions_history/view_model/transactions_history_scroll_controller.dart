import 'package:flutter/material.dart';

/// Manages scroll position tracking and scroll-to-top actions for the
/// transactions history screen.
class TransactionsHistoryScrollController extends ChangeNotifier {
  TransactionsHistoryScrollController({
    this.showThreshold = 200,
    this.scrollDuration = const Duration(milliseconds: 350),
    this.scrollCurve = Curves.easeOutCubic,
  }) {
    scrollController.addListener(_handleScroll);
  }

  final double showThreshold;
  final Duration scrollDuration;
  final Curve scrollCurve;

  final ScrollController scrollController = ScrollController();
  bool _showScrollToTop = false;

  bool get showScrollToTop => _showScrollToTop;

  void _handleScroll() {
    if (!scrollController.hasClients) return;
    final shouldShow = scrollController.offset > showThreshold;
    if (shouldShow != _showScrollToTop) {
      _showScrollToTop = shouldShow;
      notifyListeners();
    }
  }

  /// Smoothly animates the attached scroll view back to the top.
  Future<void> scrollToTop() async {
    if (!scrollController.hasClients) return;
    await scrollController.animateTo(
      0,
      duration: scrollDuration,
      curve: scrollCurve,
    );
  }

  @override
  void dispose() {
    scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }
}
