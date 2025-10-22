import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/config/responsive.dart';
import '../../../core/models/content_item.dart';
import 'horizontal_card.dart';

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
      _ctrl.animateToPage(_index, duration: widget.animDuration, curve: Curves.easeOut);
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
    final cardHeight = context.horizRowHeight;
    final gap = context.gap;

    return SizedBox(
      height: cardHeight,
      child: PageView.builder(
        controller: _ctrl,
        itemCount: widget.items.length,
        onPageChanged: (i) => _index = i,
        padEnds: false,
        itemBuilder: (context, i) {
          final item = widget.items[i];
          return Padding(
            padding: EdgeInsets.only(right: gap),
            child: HorizontalCard(
              item: item,
              height: cardHeight,
              onTap: () => widget.onItemTap(item),
            ),
          );
        },
      ),
    );
  }
}
