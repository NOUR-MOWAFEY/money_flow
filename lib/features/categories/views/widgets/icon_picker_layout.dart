import 'package:money_flow/features/categories/view_models/new_category_cubit/new_category_state.dart';

/// Computed layout dimensions for the icon picker dialog and grid.
class IconPickerLayout {
  const IconPickerLayout._({
    required this.contentWidth,
    required this.tileSize,
    required this.pageHeight,
    required this.tileMetrics,
  });

  /// Computes responsive dialog, grid, and tile dimensions from [screenWidth].
  factory IconPickerLayout.fromScreenWidth(double screenWidth) {
    final contentWidth =
        (screenWidth - (horizontalInset * 2) - (horizontalContentPadding * 2))
            .clamp(minContentWidth, maxContentWidth);
    final gridWidth = (contentWidth - (pagePadding * 2)).clamp(
      0.0,
      double.infinity,
    );
    final tileSize =
        (gridWidth - spacing * (crossAxisCount - 1)) / crossAxisCount;
    const rowCount = iconsPerPage ~/ crossAxisCount;
    final tileHeight = tileSize / childAspectRatio;
    final pageHeight =
        (rowCount * tileHeight) +
        ((rowCount - 1) * spacing) +
        (pagePadding * 2);

    return IconPickerLayout._(
      contentWidth: contentWidth,
      tileSize: tileSize,
      pageHeight: pageHeight,
      tileMetrics: IconTileMetrics.fromTileSize(tileSize),
    );
  }

  static const double horizontalInset = 12;
  static const double verticalInset = 8;
  static const double horizontalContentPadding = 20;
  static const double verticalContentPadding = 18;
  static const double minContentWidth = 240;
  static const double maxContentWidth = 340;

  static const int iconsPerPage = NewCategoryState.iconsPerPage;
  static const int crossAxisCount = 3;
  static const double spacing = 8;
  static const double childAspectRatio = 1;
  static const double pagePadding = 8;

  final double contentWidth;
  final double tileSize;
  final double pageHeight;
  final IconTileMetrics tileMetrics;
}

/// Proportional visual dimensions for a single icon tile.
class IconTileMetrics {
  const IconTileMetrics({
    required this.padding,
    required this.iconSize,
    required this.spacing,
    required this.fontSize,
    required this.borderRadius,
  });

  /// Derives tile metrics proportionally from [tileSize].
  factory IconTileMetrics.fromTileSize(double tileSize) {
    return IconTileMetrics(
      padding: (tileSize * 0.08).clamp(4.0, 10.0),
      iconSize: (tileSize * 0.28).clamp(20.0, 32.0),
      spacing: (tileSize * 0.08).clamp(4.0, 10.0),
      fontSize: (tileSize * 0.12).clamp(10.0, 13.0),
      borderRadius: (tileSize * 0.2).clamp(14.0, 22.0),
    );
  }

  final double padding;
  final double iconSize;
  final double spacing;
  final double fontSize;
  final double borderRadius;
}
