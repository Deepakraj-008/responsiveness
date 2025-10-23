import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:responsivesss/UI/home/widgets/locked_image.dart';
import 'package:responsivesss/UI/home/widgets/px_box.dart';
import '../../../core/models/content_item.dart';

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
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardW = constraints.maxWidth;
        final imgPxW = context.pp(cardW);
        final imgPxH = imgPxW / (16 / 9);

        return SizedBox(
          width: cardW,
          child: Card(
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
                    heroTag: 'item:${item.id}', // <-- stable
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 12, 2),
                    child: AutoSizeText(
                      item.titleKey.tr(args: item.titleArgs),
                      maxLines: 1,
                      minFontSize: 10,
                      stepGranularity: 0.5,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context)
                          .textTheme
                          .titleSmall
                          ?.copyWith(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                    child: AutoSizeText(
                      item.descKey.tr(args: item.descArgs),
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
      },
    );
  }
}
