import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/content_item.dart';

/// Featured = 16:9 images with featured_* text
final featuredItemsProvider = Provider<List<ContentItem>>((ref) {
  return List.generate(300, (i) {
    return ContentItem(
      id: 'f$i',
      titleKey: 'featuredItemTitle',
      titleArgs: ['$i'],
      descKey: 'featuredItemDesc',
      descArgs: ['$i'],
      imageUrl: 'https://picsum.photos/seed/feat$i/800/450',
    );
  });
});

/// Grid = square thumbs with grid_* text
final gridItemsProvider = Provider<List<ContentItem>>((ref) {
  return List.generate(600, (i) {
    return ContentItem(
      id: 'g$i',
      titleKey: 'itemTitle',
      titleArgs: ['$i'],
      descKey: 'gridItemDesc',
      descArgs: ['$i'],
      imageUrl: 'https://picsum.photos/seed/grid$i/600/600',
    );
  });
});
