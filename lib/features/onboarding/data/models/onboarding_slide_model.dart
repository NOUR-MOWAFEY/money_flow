import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/l10n/app_localizations.dart';

class OnboardingSlideModel {
  const OnboardingSlideModel({
    required this.title,
    required this.description,
    required this.icon,
    required this.accentColor,
    this.badge,
  });

  final String title;
  final String description;
  final IconData icon;
  final Color accentColor;
  final String? badge;

  static const List<OnboardingSlideModel> defaultSlides = [
    OnboardingSlideModel(
      title: 'Track Every Penny',
      description:
          'Effortlessly log income and daily expenses with categories, notes, and instant real-time balance calculations.',
      icon: Icons.account_balance_wallet_rounded,
      accentColor: AppColors.defaultPrimary,
      badge: 'Cash Flow',
    ),
    OnboardingSlideModel(
      title: 'Set Smart Budgets',
      description:
          'Establish monthly or weekly spending limits for categories to stay disciplined and save more money.',
      icon: Icons.track_changes_rounded,
      accentColor: Color(0xFF4CAF50),
      badge: 'Budgeting',
    ),
    OnboardingSlideModel(
      title: 'Visual Insights & Charts',
      description:
          'Gain complete visibility over your financial habits with rich interactive trend charts and spending breakdowns.',
      icon: Icons.pie_chart_rounded,
      accentColor: Color(0xFFFF9800),
      badge: 'Analytics',
    ),
  ];

  /// Returns onboarding slides localized with [l10n].
  static List<OnboardingSlideModel> localizedSlides(AppLocalizations l10n) => [
    OnboardingSlideModel(
      title: l10n.onboardingSlide1Title,
      description: l10n.onboardingSlide1Desc,
      icon: Icons.account_balance_wallet_rounded,
      accentColor: AppColors.defaultPrimary,
    ),
    OnboardingSlideModel(
      title: l10n.onboardingSlide2Title,
      description: l10n.onboardingSlide2Desc,
      icon: Icons.track_changes_rounded,
      accentColor: const Color(0xFF4CAF50),
    ),
    OnboardingSlideModel(
      title: l10n.onboardingSlide3Title,
      description: l10n.onboardingSlide3Desc,
      icon: Icons.pie_chart_rounded,
      accentColor: const Color(0xFFFF9800),
    ),
  ];
}
