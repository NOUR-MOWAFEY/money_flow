import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:money_flow/core/extensions/color_extension.dart';
import 'package:money_flow/features/categories/data/models/category_model.dart';
import 'package:path_provider/path_provider.dart';

/// Renders Flutter [IconData] category icons to cached PNGs for native Android home widgets.
class HomeWidgetIconRenderer {
  const HomeWidgetIconRenderer._();

  static const double _canvasSize = 96;
  static const double _iconFontSize = 64;

  static Future<List<String>> renderCategoryIcons(
    List<CategoryModel> categories, {
    bool isDark = true,
    Color? fallbackIconColor,
  }) async {
    try {
      final supportDir = await getApplicationSupportDirectory();
      final iconsDir = Directory('${supportDir.path}/home_widget_icons');
      if (!iconsDir.existsSync()) {
        await iconsDir.create(recursive: true);
      }

      final activePaths = <String>{};
      final resultPaths = <String>[];

      for (final category in categories) {
        final icon = category.icon;
        final iconColor = category.color.iconColorFor(
          isDark: isDark,
          fallbackIcon: fallbackIconColor,
        );
        final fileName =
            'icon_${icon.codePoint}_${iconColor.toARGB32()}_${_iconFontSize.toInt()}.png';
        final file = File('${iconsDir.path}/$fileName');
        activePaths.add(file.path);

        if (!file.existsSync()) {
          final bytes = await _paintIconToPng(icon, iconColor);
          if (bytes != null) {
            await file.writeAsBytes(bytes, flush: true);
          }
        }
        resultPaths.add(file.existsSync() ? file.path : '');
      }

      await _pruneStaleIcons(iconsDir, activePaths);
      return resultPaths;
    } catch (_) {
      return const [];
    }
  }

  static Future<void> _pruneStaleIcons(
    Directory iconsDir,
    Set<String> activePaths,
  ) async {
    await for (final entity in iconsDir.list()) {
      if (entity is File && !activePaths.contains(entity.path)) {
        try {
          await entity.delete();
        } catch (_) {}
      }
    }
  }

  static Future<List<int>?> _paintIconToPng(IconData icon, Color color) async {
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(
      recorder,
      const ui.Rect.fromLTWH(0, 0, _canvasSize, _canvasSize),
    );

    final painter = TextPainter(
      text: TextSpan(
        text: String.fromCharCode(icon.codePoint),
        style: TextStyle(
          fontSize: _iconFontSize,
          fontFamily: icon.fontFamily,
          package: icon.fontPackage,
          color: color,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    final offset = ui.Offset(
      (_canvasSize - painter.width) / 2,
      (_canvasSize - painter.height) / 2,
    );
    painter.paint(canvas, offset);

    final image = await recorder.endRecording().toImage(
      _canvasSize.toInt(),
      _canvasSize.toInt(),
    );
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData?.buffer.asUint8List();
  }
}
