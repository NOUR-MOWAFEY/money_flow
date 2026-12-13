import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/constants/app_dimensions.dart';
import 'package:money_flow/core/localization/l10n_extension.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/features/home/views/widgets/greeting_header_actions.dart';
import 'package:money_flow/features/home/views/widgets/greeting_user_info.dart';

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

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<BoxEvent>(
      stream: _userStream,
      builder: (context, _) {
        final user = HiveService.getUserModel();
        final name = (user != null && user.name.trim().isNotEmpty)
            ? user.name.trim()
            : context.l10n.settingsUserDefault;

        return Padding(
          padding: const EdgeInsets.fromLTRB(
            AppDimensions.viewPadding,
            0,
            AppDimensions.viewPadding,
            16,
          ),
          child: Row(
            children: [
              Expanded(
                child: GreetingUserInfo(
                  name: name,
                  imagePath: user?.imagePath,
                  onTap: widget.onTap,
                ),
              ),
              const SizedBox(width: 8),
              const GreetingHeaderActions(),
            ],
          ),
        );
      },
    );
  }
}
