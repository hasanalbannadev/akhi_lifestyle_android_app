import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/catalog/data/models/product_model.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/offer.dart';

class OfferModel extends Offer {
  const OfferModel({
    required super.id,
    required super.title,
    required super.slug,
    super.bannerUrl,
    required super.percent,
    super.endsAt,
    super.productCount,
    super.subtitle,
    super.buttonText,
    super.linkUrl,
  });

  factory OfferModel.fromJson(Map<String, dynamic> j) => OfferModel(
        id: asInt(j['id']),
        title: asStr(j['title']),
        slug: asStr(j['slug']),
        bannerUrl: asStrOrNull(j['banner_url']),
        percent: asDouble(j['percent']),
        endsAt: asStrOrNull(j['ends_at']),
        productCount: asInt(j['product_count']),
        subtitle: asStrOrNull(j['subtitle']),
        buttonText: asStrOrNull(j['button_text']),
        linkUrl: asStrOrNull(j['link_url']),
      );
}

OfferDetail offerDetailFromJson(Map<String, dynamic> j) => OfferDetail(
      offer: OfferModel.fromJson(asMap(j['offer'])),
      products: ProductModel.list(j['products']),
    );
