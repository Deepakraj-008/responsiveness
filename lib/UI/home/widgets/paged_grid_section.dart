import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/responsive.dart';
import '../../../core/models/content_item.dart';
import 'grid_card.dart';

/// Horizontally swipable pages (3 cols → 2 cols → 1 col),
/// but **no inner vertical scrolling**. We render each grid page to its
/// full height so the outer ListView provides the single vertical scroll.
class PagedGridSection extends ConsumerStatefulWidget {
  final List<ContentItem> items;
  final void Function(ContentItem) onItemTap;
  const PagedGridSection({super.key, required this.items, required this.onItemTap});

  @override
  ConsumerState<PagedGridSection> createState() => _PagedGridSectionState();
}

class _PagedGridSectionState extends ConsumerState<PagedGridSection> {
  final _controller = PageController();
  int _page = 0;
  static const _counts = [3, 2, 1];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // Compute full grid height so inner grid doesn't scroll.
  double _computeGridHeight({
    required double availableWidth,
    required int crossAxisCount,
    required double spacing,
    required double aspectRatio,
    required int itemCount,
    double verticalPadding = 8,
  }) {
    // Tile width based purely on layout (not text/display scale).
    final totalGaps = (crossAxisCount - 1) * spacing;
    final tileWidth = (availableWidth - totalGaps) / crossAxisCount;

    // Height derived from fixed aspect ratio.
    final tileHeight = tileWidth / aspectRatio;

    final rows = (itemCount / crossAxisCount).ceil().clamp(1, itemCount);
    final totalRowGaps = math.max(0, rows - 1) * spacing;

    return rows * tileHeight + totalRowGaps + verticalPadding;
  }

  @override
  Widget build(BuildContext context) {
    final gap = context.gap;
    final ratio = context.gridChildAspectRatio; // fixed by layout only

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxWidth = constraints.maxWidth;

        // Height for the CURRENT page, so the PageView itself has a tight height.
        final currentCount = _counts[_page];
        final currentHeight = _computeGridHeight(
          availableWidth: maxWidth,
          crossAxisCount: currentCount,
          spacing: gap,
          aspectRatio: ratio,
          itemCount: widget.items.length,
          verticalPadding: gap, // little breathing room at bottom
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Tap-to-jump chips: 3 • 2 • 1
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: List.generate(_counts.length, (i) {
                final active = _page == i;
                return Padding(
                  padding: EdgeInsets.only(left: i == 0 ? 0 : 8),
                  child: GestureDetector(
                    onTap: () => _controller.animateToPage(i,
                        duration: const Duration(milliseconds: 250), curve: Curves.easeOut),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: active ? Colors.black87 : Colors.black12,
                      ),
                      child: Text(
                        '${_counts[i]}',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                          color: active ? Colors.white : Colors.black87,
                        ),
                      ),
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height: gap),

            // PageView height = full grid height of the current page.
            // Each page renders a non-scrollable GridView.
            SizedBox(
              height: currentHeight,
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (p) => setState(() => _page = p),
                itemCount: _counts.length,
                itemBuilder: (context, index) {
                  final count = _counts[index];

                  return _FullHeightGridPage(
                    key: PageStorageKey('grid-$count'),
                    items: widget.items,
                    crossAxisCount: count,
                    spacing: gap,
                    aspectRatio: ratio,
                    onItemTap: widget.onItemTap,
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _FullHeightGridPage extends StatelessWidget {
  final List<ContentItem> items;
  final int crossAxisCount;
  final double spacing;
  final double aspectRatio;
  final void Function(ContentItem) onItemTap;

  const _FullHeightGridPage({
    super.key,
    required this.items,
    required this.crossAxisCount,
    required this.spacing,
    required this.aspectRatio,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      // Important: NO inner vertical scroll
      physics: const NeverScrollableScrollPhysics(),
      primary: false,
      shrinkWrap: true,
      padding: EdgeInsets.only(bottom: spacing),
      itemCount: items.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: spacing,
        mainAxisSpacing: spacing,
        childAspectRatio: aspectRatio,
      ),
      itemBuilder: (context, i) => GridCard(
        item: items[i],
        onTap: () => onItemTap(items[i]),
      ),
    );
  }
}
