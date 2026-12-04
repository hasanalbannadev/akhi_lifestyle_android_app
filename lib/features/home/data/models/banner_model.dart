import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/banner.dart';

class BannerModel extends HomeBanner {
  const BannerModel({
    required super.id,
    super.title,
    super.imageUrl,
    super.linkUrl,
    super.subtitle,
    super.buttonText,
    super.placement,
  });

  factory BannerModel.fromJson(Map<String, dynamic> j) => BannerModel(
        id: asInt(j['id']),
        title: asStrOrNull(j['title']),
        imageUrl: asStrOrNull(j['image_url']),
        linkUrl: asStrOrNull(j['link_url']),
        subtitle: asStrOrNull(j['subtitle']),
        buttonText: asStrOrNull(j['button_text']),
        placement: asStrOrNull(j['placement']),
      );
}
