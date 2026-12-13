import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/extensions/color_extension.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/user_avatar.dart';
import 'package:money_flow/features/profile/views/widgets/profile_image_picker_sheet.dart';

class OnboardingAvatarPicker extends StatelessWidget {
  const OnboardingAvatarPicker({
    super.key,
    required this.hasImage,
    required this.imagePath,
    required this.onPickImage,
    required this.onRemoveImage,
  });

  final bool hasImage;
  final String? imagePath;
  final void Function(ImageSource) onPickImage;
  final VoidCallback onRemoveImage;

  void _showPicker(BuildContext context) {
    FocusManager.instance.primaryFocus?.unfocus();
    ProfileImagePickerSheet.show(
      context,
      hasImage: hasImage,
      onPickImage: onPickImage,
      onRemoveImage: onRemoveImage,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        UserAvatar(
          imagePath: hasImage ? imagePath : null,
          radius: 48,
          fallbackChild: Icon(
            Icons.person_add_alt_1_rounded,
            size: 38,
            color: Theme.of(context).primaryColor.categoryIconColor,
          ),
          onTap: () => _showPicker(context),
          showCameraBadge: true,
          badgeIconSize: 14,
          badgePadding: const EdgeInsets.all(6),
          badgeBorderWidth: 2.5,
        ),
        const SizedBox(height: 6),
        CustomText(
          context.l10n.onboardingPhotoOptional,
          style: TextStyle(fontSize: 11, color: context.palette.textSubtle),
        ),
      ],
    );
  }
}
