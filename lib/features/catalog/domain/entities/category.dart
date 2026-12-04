class Category {
  const Category({
    required this.id,
    required this.name,
    required this.slug,
    this.parentId,
    this.imageUrl,
    this.sortOrder = 0,
    this.isActive = true,
  });

  final int id;
  final String name;
  final String slug;
  final int? parentId;
  final String? imageUrl;
  final int sortOrder;
  final bool isActive;
}
