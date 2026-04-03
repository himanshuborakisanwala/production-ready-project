import 'package:flutter/material.dart';

// ---------- Screen Size Breakpoints ----------

enum ScreenSize { compact, medium, expanded }

extension ScreenSizeExtension on ScreenSize {
  static ScreenSize fromWidth(double width) {
    if (width >= 840) return ScreenSize.expanded;
    if (width >= 600) return ScreenSize.medium;
    return ScreenSize.compact;
  }
}

// ---------- Figma-Based Scaling ----------

// Reference Figma design dimensions.
// Change these to match YOUR Figma artboard.
const num figmaDesignWidth = 375;
const num figmaDesignHeight = 812;

// Global scale factors — set once in ShopEaseApp.build(),
// auto-updates on orientation change / resize.
double _widthFactor = 1.0;
double _heightFactor = 1.0;
double _spFactor = 1.0;

/// Call this in your root widget's build method.
/// It updates the global scale factors on every rebuild
/// (which happens automatically on orientation/resize changes).
void initScale(BuildContext context) {
  final size = MediaQuery.sizeOf(context);
  final padding = MediaQuery.paddingOf(context);
  final screenHeight = size.height - padding.top - padding.bottom;

  _widthFactor = size.width / figmaDesignWidth;
  _heightFactor = screenHeight / figmaDesignHeight;
  _spFactor = _widthFactor.clamp(0.8, 1.3);
}

extension SizeExtension on num {
  /// Scale width proportionally. Usage: `16.w`
  double get w => this * _widthFactor;

  /// Scale height proportionally. Usage: `24.h`
  double get h => this * _heightFactor;

  /// Scaled font size (clamped 0.8x–1.3x). Usage: `14.sp`
  double get sp => this * _spFactor;

  /// Scale to smaller of width/height (for icons, squares). Usage: `48.adaptSize`
  double get adaptSize {
    final height = this * _heightFactor;
    final width = this * _widthFactor;
    return height < width ? height : width;
  }
}

// ---------- Responsive Helper ----------

class Responsive {
  Responsive._(this.size);

  factory Responsive.of(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return Responsive._(ScreenSizeExtension.fromWidth(width));
  }

  final ScreenSize size;

  bool get isCompact => size == ScreenSize.compact;
  bool get isMedium => size == ScreenSize.medium;
  bool get isExpanded => size == ScreenSize.expanded;

  T value<T>({required T compact, T? medium, T? expanded}) {
    return switch (size) {
      ScreenSize.expanded => expanded ?? medium ?? compact,
      ScreenSize.medium => medium ?? compact,
      ScreenSize.compact => compact,
    };
  }

  int get gridCrossAxisCount => value(compact: 2, medium: 3, expanded: 4);
  double get horizontalPadding =>
      value(compact: 16.0, medium: 24.0, expanded: 32.0);
  double get productCardAspectRatio =>
      value(compact: 0.65, medium: 0.7, expanded: 0.75);
}

extension ResponsiveContext on BuildContext {
  Responsive get responsive => Responsive.of(this);
}
