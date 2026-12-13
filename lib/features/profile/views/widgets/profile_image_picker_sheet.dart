import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

class ProfileImagePickerSheet extends StatelessWidget {
  const ProfileImagePickerSheet({
    super.key,
    required this.hasImage,
    required this.onPickImage,
    required this.onRemoveImage,
  });

  final bool hasImage;
  final ValueChanged<ImageSource> onPickImage;
  final VoidCallback onRemoveImage;

  static Future<void> show(
    BuildContext context, {
    required bool hasImage,
    required ValueChanged<ImageSource> onPickImage,
    required VoidCallback onRemoveImage,
  }) {
    return showModalBottomSheet(
      context: context,
      backgroundColor: context.palette.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => ProfileImagePickerSheet(
        hasImage: hasImage,
        onPickImage: onPickImage,
        onRemoveImage: onRemoveImage,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: context.palette.subtleBorder,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            CustomText(
              context.l10n.profilePhotoSheetTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _ProfileImageOptionTile(
              icon: Icons.photo_camera_rounded,
              title: context.l10n.profileTakePhoto,
              onTap: () {
                Navigator.pop(context);
                onPickImage(ImageSource.camera);
              },
            ),
            _ProfileImageOptionTile(
              icon: Icons.photo_library_rounded,
              title: context.l10n.profileChooseGallery,
              onTap: () {
                Navigator.pop(context);
                onPickImage(ImageSource.gallery);
              },
            ),
            if (hasImage) ...[
              Divider(color: context.palette.divider),
              _ProfileImageOptionTile(
                icon: Icons.delete_outline_rounded,
                title: context.l10n.profileRemovePhoto,
                iconColor: AppColors.error,
                avatarColor: AppColors.error.withAlpha(40),
                textColor: AppColors.error,
                onTap: () {
                  Navigator.pop(context);
                  onRemoveImage();
                },
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _ProfileImageOptionTile extends StatelessWidget {
  const _ProfileImageOptionTile({
    required this.icon,
    required this.title,
    required this.onTap,
    this.iconColor,
    this.avatarColor,
    this.textColor,
  });

  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final Color? iconColor;
  final Color? avatarColor;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final resolvedTextColor = textColor ?? palette.text;
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        radius: 20,
        backgroundColor: avatarColor ?? palette.surfaceElevated,
        child: Icon(icon, color: iconColor ?? palette.icon, size: 20),
      ),
      title: CustomText(
        title,
        color: resolvedTextColor,
        style: TextStyle(fontWeight: FontWeight.w500, color: resolvedTextColor),
      ),
      onTap: onTap,
    );
  }
}
