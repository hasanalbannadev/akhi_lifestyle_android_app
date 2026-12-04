import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';

class Offer {
  const Offer({
    required this.id,
    required this.title,
    required this.slug,
    this.bannerUrl,
    required this.percent,
    this.endsAt,
    this.productCount = 0,
    this.subtitle,
    this.buttonText,
    this.linkUrl,
  });

  final int id;
  final String title;
  final String slug;
  final String? bannerUrl;
  final double percent;
  final String? endsAt;
  final int productCount;
  final String? subtitle;
  final String? buttonText;
  final String? linkUrl;
}

class OfferDetail {
  const OfferDetail({required this.offer, required this.products});

  final Offer offer;
  final List<Product> products;
}
