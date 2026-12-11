import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';

/// Every picture of a product for the swipeable gallery: the chosen colour's
/// pictures first, then the product's own pictures and the other colours'.
List<String> galleryImages(Product p, int? colorId) {
  final out = <String>[];
  void add(Iterable<String> urls) {
    for (final u in urls) {
      if (u.isNotEmpty && !out.contains(u)) out.add(u);
    }
  }

  for (final c in p.colors.where((c) => c.id == colorId)) {
    add(c.images);
  }
  add(p.images.map((e) => e.url));
  for (final c in p.colors) {
    add(c.images);
  }
  return out;
}
