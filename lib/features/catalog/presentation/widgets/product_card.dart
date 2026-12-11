import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/core/widgets/price_tag.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/wishlist/presentation/widgets/wishlist_heart.dart';

/// Product tile used by Home, Shop, Search, Wishlist and Offers.
/// Give it a bounded height (grid cell or SizedBox).
class ProductCard extends StatelessWidget {
  const ProductCard({super.key, required this.product});

  final Product product;

  @override
  Widget build(BuildContext context) {
    final p = product;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => context.push(Routes.productPath(p.slug)),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(color: Color(0x14E62A78), blurRadius: 10, offset: Offset(0, 3)),
          ],
        ),
        padding: const EdgeInsets.all(6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: AppImage(p.mainImage, radius: 10, fit: BoxFit.contain),
                  ),
                  Positioned(
                    top: 6,
                    right: 6,
                    child: WishlistHeart(product: p),
                  ),
                  if (!p.inStock)
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white70,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        alignment: Alignment.center,
                        child: const Text('Out of stock',
                            style: TextStyle(
                                fontWeight: FontWeight.w800,
                                color: AppColors.muted)),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text(p.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12.5)),
            const SizedBox(height: 2),
            PriceTag(price: p.price, compareAt: p.compareAtPrice),
          ],
        ),
      ),
    );
  }
}
