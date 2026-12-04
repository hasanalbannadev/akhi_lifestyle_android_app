import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/image_url.dart';

class AppImage extends StatelessWidget {
  const AppImage(
    this.url, {
    super.key,
    this.fit = BoxFit.cover,
    this.width,
    this.height,
    this.radius = 0,
  });

  final String? url;
  final BoxFit fit;
  final double? width;
  final double? height;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final u = imageUrl(url);
    final box = u == null
        ? _placeholder()
        : CachedNetworkImage(
            imageUrl: u,
            fit: fit,
            width: width,
            height: height,
            placeholder: (_, __) => Container(color: AppColors.blush),
            errorWidget: (_, __, ___) => _placeholder(),
          );
    return radius == 0
        ? box
        : ClipRRect(borderRadius: BorderRadius.circular(radius), child: box);
  }

  Widget _placeholder() => Container(
        width: width,
        height: height,
        color: AppColors.blush,
        alignment: Alignment.center,
        child: const Icon(Icons.shopping_bag_outlined,
            color: AppColors.primary, size: 32),
      );
}
