import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/onboarding/data/models/onboarding_slide_model.dart';
import 'package:money_flow/features/onboarding/views/widgets/onboarding_slide_illustration.dart';

class OnboardingSlideWidget extends StatelessWidget {
  const OnboardingSlideWidget({super.key, required this.slide});

  final OnboardingSlideModel slide;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 28),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          OnboardingSlideIllustration(slide: slide),
          const SizedBox(height: 44),
          CustomText(
            slide.title,
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: palette.text,
              height: 1.25,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          CustomText(
            slide.description,
            style: TextStyle(
              fontSize: 14,
              color: palette.textMuted,
              height: 1.5,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
