import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';

/// Round "share" button (name + website link of the product).
class ShareButton extends StatelessWidget {
  const ShareButton({super.key, required this.product, this.size = 32});

  final Product product;
  final double size;

  static String message(Product p) =>
      '${p.name} - ${AppConfig.shopName}\n${AppConfig.siteUrl}/product/${p.slug}';

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => Share.share(message(product), subject: product.name),
        child: Container(
          width: size,
          height: size,
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          child: Icon(Icons.share_rounded, size: size * .5, color: Colors.black87),
        ),
      );
}
