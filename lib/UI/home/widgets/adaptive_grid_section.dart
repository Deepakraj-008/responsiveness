import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/responsive.dart';
import '../../../core/models/content_item.dart';
import 'grid_card.dart';

/// Auto-scaling grid:
/// - Chooses column count using available width + text scale
/// - Renders as part of the outer page (no inner scroll)
class AdaptiveGridSection extends ConsumerWidget {
  final List<ContentItem> items;
  final void Function(ContentItem) onItemTap;
  const AdaptiveGridSection({super.key, required this.items, required this.onItemTap});

  // approx text block height (title 1 line + desc 2 lines + paddings)
  double _textBlockH(BuildContext context) {
    final ts = MediaQuery.of(context).textScaler.scale(1.0);
    const base = 100.0;
    return base * ts.clamp(0.8, 2.2);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gap = context.gap;

    return LayoutBuilder(builder: (context, c) {
      final width = c.maxWidth;

      // Accessibility-aware minimum tile width (dp):
      // larger text => larger tile => fewer columns
      final textScale = MediaQuery.of(context).textScaler.scale(1.0);
      final minTileW = (140.0 * textScale).clamp(120.0, 220.0);

      // Compute columns from width & minTileW
      int columns =
          ((width + gap) / (minTileW + gap)).floor().clamp(1, 4);

      // Now compute childAspectRatio based on a square image + text block.
      final tileW = (width - gap * (columns - 1)) / columns;
      final tileH = tileW + _textBlockH(context); // 1:1 image + text
      final ratio = tileW / tileH;

      return GridView.builder(
        itemCount: items.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        padding: EdgeInsets.only(bottom: gap),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: columns,
          crossAxisSpacing: gap,
          mainAxisSpacing: gap,
          childAspectRatio: ratio,
        ),
        itemBuilder: (context, i) =>
            GridCard(item: items[i], onTap: () => onItemTap(items[i])),
      );
    });
  }
}
