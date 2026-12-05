import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/constants/app_colors.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/custom_text.dart';
import 'package:money_flow/core/widgets/user_avatar.dart';
import 'package:money_flow/features/environments/views/environments_view.dart';
import 'package:money_flow/features/home/view_models/balance_visibility_cubit/balance_visibility_cubit.dart';
import 'package:money_flow/features/profile/views/profile_view.dart';

class UserGreetingSection extends StatefulWidget {
  const UserGreetingSection({super.key, this.onTap});
  final void Function()? onTap;

  @override
  State<UserGreetingSection> createState() => _UserGreetingSectionState();
}

class _UserGreetingSectionState extends State<UserGreetingSection> {
  late final Stream<BoxEvent> _userStream;

  @override
  void initState() {
    super.initState();
    _userStream = HiveService.watchUserModel();
  }

  void _openEnvironments(BuildContext context) {
    Navigator.of(
      context,
      rootNavigator: true,
    ).push(MaterialPageRoute(builder: (_) => const EnvironmentsView()));
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<BoxEvent>(
      stream: _userStream,
      builder: (context, _) {
        final user = HiveService.getUserModel();
        final name = (user != null && user.name.trim().isNotEmpty)
            ? user.name.trim()
            : 'User';

        return Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppDimensions.viewPadding,
          ),
          child: Padding(
            padding: const EdgeInsets.only(bottom: 16),
            child: Row(
              children: [
                // User info (Avatar + Greeting), tappable to open Profile
                Expanded(
                  child: InkWell(
                    onTap:
                        widget.onTap ??
                        () {
                          Navigator.of(context, rootNavigator: true).push(
                            MaterialPageRoute(
                              builder: (_) => const ProfileView(),
                            ),
                          );
                        },
                    borderRadius: BorderRadius.circular(16),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        children: [
                          UserAvatar(
                            radius: 24,
                            imagePath: user?.imagePath,
                            name: name,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                const CustomText(
                                  'Hello,',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.white70,
                                  ),
                                ),
                                CustomText(
                                  name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  maxLines: 1,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 8),

                // Trailing Action Button: Hide / Show Balance
                BlocBuilder<BalanceVisibilityCubit, bool>(
                  builder: (context, isHidden) {
                    return _HeaderActionButton(
                      icon: isHidden
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      tooltip: isHidden ? 'Show balance' : 'Hide balance',
                      isActive: isHidden,
                      onTap: () =>
                          context.read<BalanceVisibilityCubit>().toggle(),
                    );
                  },
                ),

                const SizedBox(width: 8),

                // Trailing Action Button: Environments
                _HeaderActionButton(
                  icon: Icons.layers_outlined,
                  tooltip: 'Environments',
                  onTap: () => _openEnvironments(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _HeaderActionButton extends StatelessWidget {
  const _HeaderActionButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.isActive = false,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: isActive
                  ? AppColors.primary.withValues(alpha: 0.25)
                  : AppColors.black1,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isActive
                    ? AppColors.primary.withValues(alpha: 0.6)
                    : Colors.white.withValues(alpha: 0.08),
                width: 1,
              ),
            ),
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, anim) =>
                    ScaleTransition(scale: anim, child: child),
                child: Icon(
                  icon,
                  key: ValueKey(icon),
                  size: 20,
                  color: isActive ? Colors.white : AppColors.icon,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
