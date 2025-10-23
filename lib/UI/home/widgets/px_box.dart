// lib/core/widgets/px_box.dart
import 'dart:ui' as ui;
import 'package:flutter/widgets.dart';

/// Utilities to work in *physical* pixels (stable even if user changes
/// system "Display size" or "Font size").
extension PxUtils on BuildContext {
  /// Device pixel ratio from MediaQuery (safe on all channels).
  double get dpr => MediaQuery.devicePixelRatioOf(this);

  /// Current view's physical size, with backward-compatible fallbacks.
  Size get _physicalSize {
    final pd = WidgetsBinding.instance.platformDispatcher;

    // Newer Flutter: multiple views supported.
    if (pd.views.isNotEmpty) {
      return pd.views.first.physicalSize;
    }

    // Fallback for older SDKs.
    // ignore: deprecated_member_use
    return ui.window.physicalSize;
  }

  double get physicalWidth => _physicalSize.width;
  double get physicalHeight => _physicalSize.height;

  /// Convert physical px -> logical px
  double lp(double physicalPx) => physicalPx / dpr;

  /// Convert logical px -> physical px
  double pp(double logicalPx) => logicalPx * dpr;
}

/// A SizedBox that uses *physical* pixels for width/height.
/// Images placed inside this will keep the same on-screen size
/// even if the system Display size or Font size changes.
class PxBox extends StatelessWidget {
  final double? widthPx;   // physical px
  final double? heightPx;  // physical px
  final Widget? child;

  const PxBox({super.key, this.widthPx, this.heightPx, this.child});

  @override
  Widget build(BuildContext context) {
    final w = (widthPx != null) ? context.lp(widthPx!) : null;
    final h = (heightPx != null) ? context.lp(heightPx!) : null;
    return SizedBox(width: w, height: h, child: child);
  }
}
