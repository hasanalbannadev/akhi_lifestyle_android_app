import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/banner.dart';

/// One hero banner card (image + optional text overlay).
class BannerSlide extends StatelessWidget {
  const BannerSlide({super.key, required this.banner, required this.onTap});

  final HomeBanner banner;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final hasText = (banner.title ?? '').isNotEmpty;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: AppColors.pinkBg,
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            AppImage(banner.imageUrl),
            if (hasText)
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xAA000000), Color(0x00000000)],
                  ),
                ),
                padding: const EdgeInsets.all(16),
                alignment: Alignment.centerLeft,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(banner.title!,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800)),
                    if ((banner.subtitle ?? '').isNotEmpty)
                      Text(banner.subtitle!,
                          style: const TextStyle(color: Colors.white)),
                    if ((banner.buttonText ?? '').isNotEmpty) ...[
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: AppColors.primary,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text('${banner.buttonText!} →',
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 12)),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
