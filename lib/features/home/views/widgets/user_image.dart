import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:money_flow/core/services/hive_service.dart';
import 'package:money_flow/core/widgets/user_avatar.dart';

class UserImage extends StatefulWidget {
  const UserImage({
    super.key,
    this.radius = 20,
    this.imagePath,
    this.name,
  });

  final double radius;
  final String? imagePath;
  final String? name;

  @override
  State<UserImage> createState() => _UserImageState();
}

class _UserImageState extends State<UserImage> {
  Stream<BoxEvent>? _userStream;

  @override
  void initState() {
    super.initState();
    if (widget.name == null && widget.imagePath == null) {
      _userStream = HiveService.watchUserModel();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.name != null || widget.imagePath != null) {
      return UserAvatar(
        radius: widget.radius,
        imagePath: widget.imagePath,
        name: widget.name ?? '',
      );
    }

    return StreamBuilder<BoxEvent>(
      stream: _userStream,
      builder: (context, _) {
        final user = HiveService.getUserModel();
        return UserAvatar(
          radius: widget.radius,
          imagePath: user?.imagePath,
          name: user?.name ?? '',
        );
      },
    );
  }
}
