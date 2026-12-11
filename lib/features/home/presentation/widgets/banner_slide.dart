import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/banner.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/fit_banner.dart';

/// One hero banner. Like the website it shows only the admin's picture
/// (fills its box) - no text is laid over it.
class BannerSlide extends StatelessWidget {
  const BannerSlide({super.key, required this.banner});

  final HomeBanner banner;

  @override
  Widget build(BuildContext context) => FitBanner(
        image: banner.imageUrl,
        link: banner.linkUrl,
        height: 210,
        margin: const EdgeInsets.symmetric(horizontal: 16),
      );
}
