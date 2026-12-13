import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/user_avatar.dart';
import 'package:money_flow/features/profile/views/profile_view.dart';

class UserMainInfo extends StatefulWidget {
  const UserMainInfo({super.key, this.image, this.name});
  final String? image;
  final String? name;

  @override
  State<UserMainInfo> createState() => _UserMainInfoState();
}

class _UserMainInfoState extends State<UserMainInfo> {
  late final Stream<BoxEvent> _userStream;

  @override
  void initState() {
    super.initState();
    _userStream = HiveService.watchUserModel();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<BoxEvent>(
      stream: _userStream,
      builder: (context, snapshot) {
        final user = HiveService.getUserModel();
        final l10n = context.l10n;
        final isRtl = Directionality.of(context) == TextDirection.rtl;
        final displayName = (user != null && user.name.trim().isNotEmpty)
            ? user.name.trim()
            : (widget.name ?? l10n.settingsUserDefault);
        final imagePath = user?.imagePath ?? widget.image;

        return InkWell(
          onTap: () {
            Navigator.of(
              context,
              rootNavigator: true,
            ).push(MaterialPageRoute(builder: (_) => const ProfileView()));
          },
          borderRadius: BorderRadius.circular(20),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            decoration: BoxDecoration(
              color: context.palette.surface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                UserAvatar(
                  radius: 28,
                  imagePath: imagePath,
                  name: displayName,
                  fontSize: 18,
                  emptyFallbackChar: '?',
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        displayName,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 2),
                      CustomText(
                        l10n.settingsTapToEditProfile,
                        style: TextStyle(
                          fontSize: 12,
                          color: context.palette.textMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),

                FaIcon(
                  isRtl
                      ? FontAwesomeIcons.chevronLeft
                      : FontAwesomeIcons.chevronRight,
                  size: 16,
                  color: context.palette.iconMuted,
                ),

                const SizedBox(width: 16),
              ],
            ),
          ),
        );
      },
    );
  }
}
