import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/content_item.dart';

/// Dummy content for both horizontal list and grid.
final featuredItemsProvider = Provider<List<ContentItem>>((ref) {
  return List.generate(300, (i) {
    return ContentItem(
      id: 'f$i',
      title: 'Featured #$i',
      description: 'A short two-line description for item number $i in featured list.',
      imageUrl: 'https://picsum.photos/seed/feat$i/600/400',
    );
  });
});

final gridItemsProvider = Provider<List<ContentItem>>((ref) {
  return List.generate(500, (i) {
    return ContentItem(
      id: 'g$i',
      title: 'Item #$i',
      description: 'Grid item $i — handy for quick browsing. This text is clamped.',
      imageUrl: 'https://picsum.photos/seed/grid$i/600/600',
    );
  });
});
