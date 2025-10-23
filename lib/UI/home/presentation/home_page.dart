import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../core/config/responsive.dart';
import '../../../core/models/content_item.dart';
import '../../../core/providers/items_provider.dart';
import '../../../core/providers/ui_mode_provider.dart';
import '../widgets/featured_carousel.dart';
import '../widgets/paged_grid_section.dart';
import '../widgets/adaptive_grid_section.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featured = ref.watch(featuredItemsProvider);
    final gridItems = ref.watch(gridItemsProvider);
    final mode = ref.watch(uiModeProvider);

    void openDetails(ContentItem item) => context.pushNamed('item', extra: item);

    return Scaffold(
      appBar: AppBar(
        title: Text('appTitle'.tr()),
        actions: [
          // Small language menu (optional)
          PopupMenuButton<Locale>(
            icon: const Icon(Icons.language),
            onSelected: (loc) => context.setLocale(loc),
            itemBuilder: (_) => const [
              PopupMenuItem(value: Locale('en'), child: Text('English')),
              PopupMenuItem(value: Locale('hi'), child: Text('हिन्दी')),
              PopupMenuItem(value: Locale('te'), child: Text('తెలుగు')),
            ],
          )
        ],
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: context.gap, vertical: context.gap),
        physics: const AlwaysScrollableScrollPhysics(),
        children: [
          // --- Featured ---
          Padding(
            padding: EdgeInsets.only(bottom: context.gap / 2),
            child: Text(
              'featured'.tr(),
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
          FeaturedCarousel(items: featured, onItemTap: openDetails),
          SizedBox(height: context.gap * 1.5),

          // --- Browse + Mode switcher row ---
          Row(
            children: [
              Expanded(
                child: Text(
                  'browseAll'.tr(),
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
             
            ],
          ),
          Row(crossAxisAlignment: CrossAxisAlignment.end,mainAxisAlignment: MainAxisAlignment.end,
            children: [ _ModeSwitch(mode: mode, onChanged: (m) {
                ref.read(uiModeProvider.notifier).state = m;
              }),
            ],
          ),
          SizedBox(height: context.gap),

          // --- Grid area by mode ---
          if (mode == UIMode.original)
            PagedGridSection(items: gridItems, onItemTap: openDetails)
          else
            AdaptiveGridSection(items: gridItems, onItemTap: openDetails),
        ],
      ),
    );
  }
}

class _ModeSwitch extends StatelessWidget {
  final UIMode mode;
  final ValueChanged<UIMode> onChanged;
  const _ModeSwitch({required this.mode, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    // ToggleButtons are widely available; SegmentedButton also works if you prefer.
    return ToggleButtons(
      constraints: const BoxConstraints(minHeight: 36, minWidth: 80),
      borderRadius: BorderRadius.circular(12),
      isSelected: [mode == UIMode.original, mode == UIMode.adaptive],
      onPressed: (i) => onChanged(i == 0 ? UIMode.original : UIMode.adaptive),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text('uiOriginal'.tr()),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Text('uiAdaptive'.tr()),
        ),
      ],
    );
  }
}
