// lib/features/home/widgets/featured_carousel.dart
import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/config/responsive.dart';
import '../../../core/models/content_item.dart';
import 'horizontal_card.dart';

double _textBlockHeight(BuildContext context) {
  // Approx space for: title(1) + desc(1) + paddings; scales with system text size.
  final ts = MediaQuery.of(context).textScaler.scale(1.0);
  const base =
      110.0; // dp - increased to provide more space and prevent overflow
  return base * ts;
}

class FeaturedCarousel extends StatefulWidget {
  final List<ContentItem> items;
  final void Function(ContentItem) onItemTap;
  final Duration interval;
  final Duration animDuration;

  const FeaturedCarousel({
    super.key,
    required this.items,
    required this.onItemTap,
    this.interval = const Duration(seconds: 3),
    this.animDuration = const Duration(milliseconds: 350),
  });

  @override
  State<FeaturedCarousel> createState() => _FeaturedCarouselState();
}

class _FeaturedCarouselState extends State<FeaturedCarousel> {
  late final PageController _ctrl;
  Timer? _timer;
  int _index = 0;

  @override
  void initState() {
    super.initState();
    _ctrl = PageController(viewportFraction: 0.86);
    _startAuto();
  }

  void _startAuto() {
    _timer?.cancel();
    _timer = Timer.periodic(widget.interval, (_) {
      if (!mounted || widget.items.isEmpty) return;
      _index = (_index + 1) % widget.items.length;
      _ctrl.animateToPage(
        _index,
        duration: widget.animDuration,
        curve: Curves.easeOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final gap = context.gap;
    final cardW = context.horizCardWidth;
    final imageH = cardW * 9 / 16; // logical height used by the row
    // NOTE: clamp() returns num → convert to double.
    final double rowH = (imageH + _textBlockHeight(context))
        .clamp(180.0, 360.0)
        .toDouble();

    return SizedBox(
      height: rowH,
      child: PageView.builder(
        controller: _ctrl,
        padEnds: false,
        itemCount: widget.items.length,
        onPageChanged: (i) => _index = i,
        itemBuilder: (context, i) {
          final item = widget.items[i];
          return Padding(
            padding: EdgeInsets.only(right: gap),
            child: HorizontalCard(
              item: item,
              height: rowH, // double ✅
              onTap: () => widget.onItemTap(item),
            ),
          );
        },
      ),
    );
  }
}
