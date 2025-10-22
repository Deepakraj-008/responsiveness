import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../core/models/content_item.dart';
import '../../../core/config/responsive.dart';

class GridCard extends StatelessWidget {
  final ContentItem item;
  final VoidCallback? onTap;
  const GridCard({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    final columns = context.gridColumns;
    final columnWidth = (context.screenWidth - (context.gap * (columns + 1))) / columns;
    final cacheW = (columnWidth * context.dpr).round();

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image is fixed by layout (aspect) and not tied to text scale
            Expanded(
              child: Hero(
                tag: 'item:${item.id}',
                child: CachedNetworkImage(
                  imageUrl: item.imageUrl,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  memCacheWidth: cacheW,
                  placeholder: (_, __) => const Center(child: CircularProgressIndicator(strokeWidth: 1.5)),
                  errorWidget: (_, __, ___) => const Center(child: Icon(Icons.broken_image_outlined)),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
              child: AutoSizeText(
                item.title,
                maxLines: 1,
                minFontSize: 9,
                stepGranularity: 0.5,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: AutoSizeText(
                item.description,
                maxLines: 2,
                minFontSize: 8,
                stepGranularity: 0.5,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
