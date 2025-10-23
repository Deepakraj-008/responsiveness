class ContentItem {
  final String id;
  /// e.g. 'itemTitle', 'featuredItemTitle'
  final String titleKey;
  /// e.g. ['7']
  final List<String> titleArgs;

  /// e.g. 'gridItemDesc', 'featuredItemDesc'
  final String descKey;
  /// e.g. ['7']
  final List<String> descArgs;

  final String imageUrl;

  const ContentItem({
    required this.id,
    required this.titleKey,
    required this.titleArgs,
    required this.descKey,
    required this.descArgs,
    required this.imageUrl,
  });
}
