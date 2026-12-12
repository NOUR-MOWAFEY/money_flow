import 'dart:io';

import 'package:flutter/material.dart';
import 'package:money_flow/core/constants/app_palette.dart';
import 'package:money_flow/core/extensions/color_extension.dart';
import 'package:money_flow/core/widgets/custom_text.dart';

/// Reusable circular user avatar that handles async file existence checks,
/// image decoding error fallback, initial-letter/icon fallback, and an optional
/// camera badge overlay for editable profile screens.
class UserAvatar extends StatefulWidget {
  const UserAvatar({
    super.key,
    this.imagePath,
    this.name = '',
    this.radius = 24,
    this.backgroundColor,
    this.foregroundColor,
    this.fontSize,
    this.emptyFallbackChar,
    this.fallbackIcon = Icons.person,
    this.fallbackChild,
    this.onTap,
    this.showCameraBadge = false,
    this.badgeIconSize = 16,
    this.badgePadding = const EdgeInsets.all(8),
    this.badgeBorderWidth = 3,
  });

  final String? imagePath;
  final String name;
  final double radius;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final double? fontSize;
  final String? emptyFallbackChar;
  final IconData fallbackIcon;
  final Widget? fallbackChild;
  final VoidCallback? onTap;
  final bool showCameraBadge;
  final double badgeIconSize;
  final EdgeInsetsGeometry badgePadding;
  final double badgeBorderWidth;

  @override
  State<UserAvatar> createState() => _UserAvatarState();
}

class _UserAvatarState extends State<UserAvatar> {
  String? _checkedPath;
  bool _pathExists = false;

  @override
  void initState() {
    super.initState();
    _checkPath(widget.imagePath);
  }

  @override
  void didUpdateWidget(covariant UserAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.imagePath != oldWidget.imagePath) {
      _checkPath(widget.imagePath);
    }
  }

  void _checkPath(String? path) {
    if (path == null || path.isEmpty) {
      _checkedPath = path;
      _pathExists = false;
      return;
    }
    if (path == _checkedPath) return;
    _checkedPath = path;
    // Optimistically assume valid and verify asynchronously to avoid sync I/O in build().
    _pathExists = true;
    File(path).exists().then((exists) {
      if (!mounted || _checkedPath != path) return;
      if (_pathExists != exists) {
        setState(() => _pathExists = exists);
      }
    });
  }

  Widget _buildFallback() {
    if (widget.fallbackChild != null) {
      return widget.fallbackChild!;
    }
    final trimmed = widget.name.trim();
    final effectiveFg =
        widget.foregroundColor ??
        Theme.of(context).primaryColor.categoryIconColor;
    final effectiveFontSize = widget.fontSize ?? (widget.radius * 0.9);

    if (trimmed.isNotEmpty) {
      return CustomText(
        trimmed[0].toUpperCase(),
        color: effectiveFg,
        style: TextStyle(
          fontSize: effectiveFontSize,
          fontWeight: FontWeight.bold,
        ),
      );
    }

    if (widget.emptyFallbackChar != null) {
      return CustomText(
        widget.emptyFallbackChar!,
        color: effectiveFg,
        style: TextStyle(
          fontSize: effectiveFontSize,
          fontWeight: FontWeight.bold,
        ),
      );
    }

    return Icon(widget.fallbackIcon, color: effectiveFg);
  }

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final primaryColor = palette.primary;
    final bgColor = palette.isDark
        ? Color.lerp(primaryColor, Colors.black, .55)
        : primaryColor.categoryContainerColor;
    final hasValidImage =
        widget.imagePath != null && widget.imagePath!.isNotEmpty && _pathExists;

    final avatar = CircleAvatar(
      radius: widget.radius,
      backgroundColor: widget.backgroundColor ?? bgColor,
      backgroundImage: hasValidImage
          ? FileImage(File(widget.imagePath!))
          : null,
      onBackgroundImageError: hasValidImage
          ? (_, _) {
              if (mounted && _pathExists) {
                setState(() => _pathExists = false);
              }
            }
          : null,
      child: !hasValidImage ? _buildFallback() : null,
    );

    final tappableAvatar = widget.onTap != null
        ? InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(widget.radius + 6),
            child: avatar,
          )
        : avatar;

    if (!widget.showCameraBadge) {
      return tappableAvatar;
    }

    return Stack(
      children: [
        tappableAvatar,
        Positioned(
          bottom: 0,
          right: 0,
          child: InkWell(
            onTap: widget.onTap,
            borderRadius: BorderRadius.circular(18),
            child: Container(
              padding: widget.badgePadding,
              decoration: BoxDecoration(
                color: primaryColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: context.palette.bg,
                  width: widget.badgeBorderWidth,
                ),
              ),
              child: Icon(
                Icons.camera_alt_rounded,
                size: widget.badgeIconSize,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
