import 'package:flutter/widgets.dart';

class Breakpoints {
  static const double mobile = 600;
  static const double tablet = 960;
  static const double desktop = 1280;
}

extension ResponsiveX on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
  double get dpr => MediaQuery.devicePixelRatioOf(this);

  bool get isMobile => screenWidth < Breakpoints.mobile;
  bool get isTablet =>
      screenWidth >= Breakpoints.mobile && screenWidth < Breakpoints.tablet;
  bool get isDesktop => screenWidth >= Breakpoints.tablet;

  int get gridColumns {
    if (isMobile) return 3; // Changed from 2 to 3 columns on mobile
    if (isTablet) return 3;
    return 6;
  }

  double get gap => isMobile ? 12 : (isTablet ? 16 : 20);

  /// Horizontal-card width independent of text scale.
  double get horizCardWidth {
    final base = isMobile
        ? screenWidth * 0.72
        : (isTablet ? screenWidth * 0.42 : screenWidth * 0.28);
    return base.clamp(220.0, 320.0);
  }

  /// Row height for the horizontal carousel (independent of text scale).
  double get horizRowHeight => isMobile ? 220 : 240;

  /// Grid child aspect ratio — fixed to layout only (NOT tied to text scale).
  double get gridChildAspectRatio {
    return isMobile
        ? 1.1
        : 0.95; // Very high aspect ratio for mobile to eliminate overflow
  }
}
