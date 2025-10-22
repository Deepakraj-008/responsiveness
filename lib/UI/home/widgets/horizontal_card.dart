// Tappable card used by the Featured carousel
import 'package:auto_size_text/auto_size_text.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import '../../../core/models/content_item.dart';
import '../../../core/config/responsive.dart';

class HorizontalCard extends StatelessWidget {
  final ContentItem item;
  final double height;
  final VoidCallback? onTap;

  const HorizontalCard({
    super.key,
    required this.item,
    required this.height,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final width = context.horizCardWidth;
    final cacheW = (width * context.dpr).round();

    return SizedBox(
      width: width,
      height: height,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image size is driven by layout/ratio only (not by text scale)
              Expanded(
                child: Hero(
                  tag: 'item:${item.id}',
                  child: CachedNetworkImage(
                    imageUrl: item.imageUrl,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    memCacheWidth: cacheW,
                    placeholder: (_, __) => const Center(child: CircularProgressIndicator(strokeWidth: 1.5)),
                    errorWidget: (_, __, ___) => const Center(child: Icon(Icons.broken_image_outlined)),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 2),
                child: AutoSizeText(
                  item.title,
                  maxLines: 1,
                  minFontSize: 10,
                  stepGranularity: 0.5,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                child: AutoSizeText(
                  item.description,
                  maxLines: 2,
                  minFontSize: 9,
                  stepGranularity: 0.5,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
