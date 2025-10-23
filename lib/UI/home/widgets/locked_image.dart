import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'px_box.dart';

/// An image that keeps a *fixed physical size* on screen,
/// regardless of system Font size or Display size.
class LockedImage extends StatelessWidget {
  final String url;
  final double widthPx;     // physical width in px
  final double heightPx;    // physical height in px
  final BoxFit fit;
  final String? heroTag;

  const LockedImage({
    super.key,
    required this.url,
    required this.widthPx,
    required this.heightPx,
    this.fit = BoxFit.cover,
    this.heroTag,
  });

  @override
  Widget build(BuildContext context) {
    final img = CachedNetworkImage(
      imageUrl: url,
      fit: fit,
      width: double.infinity, // will be constrained by PxBox to match logical width
      memCacheWidth: widthPx.round(),
      memCacheHeight: heightPx.round(),
      placeholder: (_, __) => const Center(child: CircularProgressIndicator(strokeWidth: 1.5)),
      errorWidget: (_, __, ___) => const Center(child: Icon(Icons.broken_image_outlined)),
    );

    final content = PxBox(
      widthPx: widthPx,
      heightPx: heightPx,
      child: img,
    );

    if (heroTag != null) {
      return Hero(tag: heroTag!, child: content);
    }
    return content;
  }
}
