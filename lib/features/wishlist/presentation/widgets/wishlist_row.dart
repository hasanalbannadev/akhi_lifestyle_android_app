import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/core/widgets/price_tag.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';

class WishlistRow extends StatelessWidget {
  const WishlistRow({super.key, required this.product, required this.onDelete, required this.onMove});

  final Product product;
  final VoidCallback onDelete;
  final VoidCallback onMove;

  @override
  Widget build(BuildContext context) {
    final p = product;
    return InkWell(
      onTap: () => context.push(Routes.productPath(p.slug)),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          border: Border.all(color: AppColors.line),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            SizedBox(width: 72, height: 72, child: AppImage(p.mainImage, radius: 10)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  PriceTag(price: p.price, compareAt: p.compareAtPrice),
                  if (p.inStock)
                    TextButton(
                      onPressed: onMove,
                      style: TextButton.styleFrom(
                          padding: EdgeInsets.zero, minimumSize: const Size(0, 28)),
                      child: const Text('Move to cart'),
                    ),
                ],
              ),
            ),
            IconButton(
              onPressed: onDelete,
              icon: const Icon(Icons.delete_outline_rounded, color: AppColors.primary),
            ),
          ],
        ),
      ),
    );
  }
}
