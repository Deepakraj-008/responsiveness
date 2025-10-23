import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:responsivesss/UI/home/widgets/locked_image.dart' show LockedImage;
import 'package:responsivesss/UI/home/widgets/px_box.dart';
import '../../../core/models/content_item.dart';

class GridCard extends StatelessWidget {
  final ContentItem item;
  final VoidCallback? onTap;
  const GridCard({super.key, required this.item, this.onTap});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final tileW = constraints.maxWidth;     // logical dp for THIS tile
        final imgPxW = context.pp(tileW);       // -> physical px
        final imgPxH = imgPxW;                  // 1:1 image (fill width)

        return Card(
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                LockedImage(
                  url: item.imageUrl,
                  widthPx: imgPxW,
                  heightPx: imgPxH,
                  heroTag: 'item:${item.id}',   // stable, NOT localized
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 4),
                  child: AutoSizeText(
                    item.titleKey.tr(args: item.titleArgs),
                    maxLines: 1,
                    minFontSize: 9,
                    stepGranularity: 0.5,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context)
                        .textTheme
                        .titleSmall
                        ?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  child: AutoSizeText(
                    item.descKey.tr(args: item.descArgs),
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
      },
    );
  }
}
