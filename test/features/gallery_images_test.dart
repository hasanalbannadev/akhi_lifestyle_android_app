import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/gallery_images.dart';

void main() {
  const p = Product(
    id: 1,
    name: 'Bag',
    slug: 'bag',
    price: 10,
    stock: 5,
    images: [ProductImage(id: 1, url: 'a.jpg', sortOrder: 0), ProductImage(id: 2, url: 'b.jpg', sortOrder: 1)],
    colors: [
      ProductColor(id: 7, name: 'Red', stock: 1, images: ['r1.jpg', 'a.jpg']),
      ProductColor(id: 8, name: 'Blue', stock: 1, images: ['b1.jpg']),
    ],
  );

  test('all pictures, chosen colour first, no duplicates', () {
    expect(galleryImages(p, 8), ['b1.jpg', 'a.jpg', 'b.jpg', 'r1.jpg']);
    expect(galleryImages(p, null), ['a.jpg', 'b.jpg', 'r1.jpg', 'b1.jpg']);
  });
}
