import 'package:flutter/material.dart';
import 'package:money_flow/core/widgets/user_avatar.dart';

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({
    super.key,
    this.imagePath,
    required this.name,
    required this.onTap,
  });

  final String? imagePath;
  final String name;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: UserAvatar(
        imagePath: imagePath,
        name: name,
        radius: 54,
        fontSize: 40,
        emptyFallbackChar: '?',
        onTap: onTap,
        showCameraBadge: true,
        badgeIconSize: 16,
        badgePadding: const EdgeInsets.all(8),
        badgeBorderWidth: 3,
      ),
    );
  }
}
