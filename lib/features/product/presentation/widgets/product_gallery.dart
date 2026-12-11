import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/share_button.dart';
import 'package:akhi_lifestyle/features/wishlist/presentation/widgets/wishlist_heart.dart';

/// Swipeable image gallery with back button, heart and "1/N" counter.
class ProductGallery extends StatefulWidget {
  const ProductGallery({super.key, required this.product, required this.images});

  final Product product;
  final List<String> images;

  @override
  State<ProductGallery> createState() => _ProductGalleryState();
}

class _ProductGalleryState extends State<ProductGallery> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final imgs = widget.images.isEmpty ? <String?>[null] : widget.images;
    return SizedBox(
      height: 330,
      child: Stack(
        children: [
          PageView.builder(
            itemCount: imgs.length,
            onPageChanged: (i) => setState(() => _index = i),
            itemBuilder: (_, i) => AppImage(imgs[i], width: double.infinity, fit: BoxFit.contain),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => context.canPop() ? context.pop() : null,
                    child: const CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.white,
                      child: Icon(Icons.arrow_back_rounded, size: 18, color: Colors.black87),
                    ),
                  ),
                  Row(children: [
                    ShareButton(product: widget.product),
                    const SizedBox(width: 8),
                    WishlistHeart(product: widget.product),
                  ]),
                ],
              ),
            ),
          ),
          Positioned(
            right: 12,
            bottom: 12,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0x99231F2B),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text('${_index + 1}/${imgs.length}',
                  style: const TextStyle(color: Colors.white, fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }
}
