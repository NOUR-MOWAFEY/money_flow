import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/features/onboarding/view_model/onboarding_cubit/onboarding_cubit.dart';
import 'package:money_flow/features/onboarding/view_model/onboarding_cubit/onboarding_state.dart';
import 'package:money_flow/features/onboarding/views/widgets/onboarding_avatar_picker.dart';
import 'package:money_flow/features/onboarding/views/widgets/onboarding_currency_selector.dart';
import 'package:money_flow/features/onboarding/views/widgets/onboarding_name_field.dart';

class OnboardingSetupStep extends StatelessWidget {
  const OnboardingSetupStep({super.key, required this.nameController});

  final TextEditingController nameController;

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<OnboardingCubit>();

    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 12),
            CustomText(
              context.l10n.onboardingSetupTitle,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            CustomText(
              context.l10n.onboardingSetupSubtitle,
              style: TextStyle(
                fontSize: 13,
                color: context.palette.textMuted,
              ),
            ),
            const SizedBox(height: 28),
            BlocSelector<OnboardingCubit, OnboardingState, String?>(
              selector: (state) => state.imagePath,
              builder: (context, imagePath) {
                final hasImage = imagePath != null && imagePath.isNotEmpty;
                return OnboardingAvatarPicker(
                  hasImage: hasImage,
                  imagePath: imagePath,
                  onPickImage: (source) => cubit.pickImage(source),
                  onRemoveImage: () => cubit.removeImage(),
                );
              },
            ),
            const SizedBox(height: 24),
            OnboardingNameField(
              controller: nameController,
              onChanged: (val) => cubit.updateName(val),
            ),
            const SizedBox(height: 20),
            BlocSelector<OnboardingCubit, OnboardingState, String>(
              selector: (state) => state.currencyCode,
              builder: (context, currencyCode) {
                return OnboardingCurrencySelector(
                  currencyCode: currencyCode,
                  onCurrencySelected: (code) => cubit.updateCurrency(code),
                );
              },
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
