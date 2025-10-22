import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/config/responsive.dart';
import '../../../core/providers/items_provider.dart';
import '../../../core/models/content_item.dart';
import '../widgets/featured_carousel.dart';
import '../widgets/paged_grid_section.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featured = ref.watch(featuredItemsProvider);
    final gridItems = ref.watch(gridItemsProvider);

    void openDetails(ContentItem item) {
      context.pushNamed('item', extra: item);
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Your App')),
      body: ListView(
        // This is the ONLY vertical scroll now.
        padding: EdgeInsets.symmetric(horizontal: context.gap, vertical: context.gap),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          Padding(
            padding: EdgeInsets.only(bottom: context.gap / 2),
            child: Text(
              'Featured',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),

          // Horizontal auto-scrolling carousel (no vertical scroll inside)
          FeaturedCarousel(items: featured, onItemTap: openDetails),

          SizedBox(height: context.gap * 1.5),

          Padding(
            padding: EdgeInsets.only(bottom: context.gap),
            child: Text(
              'Browse All',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),

          // Page 1 → 3 cols, Page 2 → 2 cols, Page 3 → 1 col
          // Each page renders its grid to full height (no inner vertical scrolling).
          PagedGridSection(items: gridItems, onItemTap: openDetails),
        ],
      ),
    );
  }
}
