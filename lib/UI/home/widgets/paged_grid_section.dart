// lib/features/home/widgets/paged_grid_section.dart
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/config/responsive.dart';
import '../../../core/models/content_item.dart';
import 'grid_card.dart';

double _gridTextBlockHeight(BuildContext context) {
  final ts = MediaQuery.of(context).textScaler.scale(1.0);
  const base =
      90.0; // title(1) + desc(1) + paddings; aggressively reduced to prevent overflow
  return base * ts;
}

class PagedGridSection extends ConsumerStatefulWidget {
  final List<ContentItem> items;
  final void Function(ContentItem) onItemTap;
  const PagedGridSection({
    super.key,
    required this.items,
    required this.onItemTap,
  });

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

  // Tile width in logical dp for a given count.
  double _tileWidthDp(double maxWidthDp, double gapDp, int count) {
    final totalGaps = (count - 1) * gapDp;
    return (maxWidthDp - totalGaps) / count;
  }

  // For 1:1 image tiles, grid tile height = tileWidth + textBlock.
  // childAspectRatio = width / height.
  double _aspectForCount(
    BuildContext context,
    double maxWidthDp,
    double gapDp,
    int count,
  ) {
    final w = _tileWidthDp(maxWidthDp, gapDp, count);
    final textH = _gridTextBlockHeight(context);
    final h = w + textH + 12; // Add significant buffer to prevent overflow
    return w / h;
  }

  // Full page height so inner grid doesn't scroll.
  double _pageHeight(
    BuildContext context,
    double maxWidthDp,
    double gapDp,
    int count,
    int itemCount,
  ) {
    final w = _tileWidthDp(maxWidthDp, gapDp, count);
    final textH = _gridTextBlockHeight(context);
    final tileH = w + textH;
    final rows = (itemCount / count).ceil().clamp(1, itemCount);
    final gaps = math.max(0, rows - 1) * gapDp;
    return rows * tileH + gaps + gapDp; // bottom padding
  }

  @override
  Widget build(BuildContext context) {
    final gap = context.gap;

    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.maxWidth;

        final count = _counts[_page];
        final pageH = _pageHeight(
          context,
          maxW,
          gap,
          count,
          widget.items.length,
        );

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: List.generate(_counts.length, (i) {
                final active = _page == i;
                return Padding(
                  padding: EdgeInsets.only(left: i == 0 ? 0 : 8),
                  child: GestureDetector(
                    onTap: () => _controller.animateToPage(
                      i,
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOut,
                    ),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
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

            SizedBox(
              height: pageH,
              child: PageView.builder(
                controller: _controller,
                onPageChanged: (p) => setState(() => _page = p),
                itemCount: _counts.length,
                itemBuilder: (context, idx) {
                  final c = _counts[idx];
                  final ratio = _aspectForCount(context, maxW, gap, c);

                  return GridView.builder(
                    key: PageStorageKey('grid-$c'),
                    physics:
                        const NeverScrollableScrollPhysics(), // no inner scroll
                    primary: false,
                    shrinkWrap: true,
                    padding: EdgeInsets.only(bottom: gap),
                    itemCount: widget.items.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: c,
                      crossAxisSpacing: gap,
                      mainAxisSpacing: gap,
                      childAspectRatio:
                          ratio, // matches LockedImage + text block
                    ),
                    itemBuilder: (context, i) => GridCard(
                      item: widget.items[i],
                      onTap: () => widget.onItemTap(widget.items[i]),
                    ),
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
