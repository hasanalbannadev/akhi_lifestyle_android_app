import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/promo_popup.dart';

/// The endpoint returns JSON null when no campaign is live.
PromoPopup? promoPopupFromJson(dynamic raw) {
  if (raw is! Map) return null;
  final j = asMap(raw);
  return PromoPopup(
    id: asInt(j['id']),
    code: asStrOrNull(j['code']),
    label: asStr(j['label']),
    title: asStrOrNull(j['title']),
    text: asStrOrNull(j['text']),
    image: asStrOrNull(j['image']),
    buttonText: asStrOrNull(j['button_text']),
    link: asStrOrNull(j['link']),
    seconds: asInt(j['seconds'], 2),
    bannerOnly: asBool(j['banner_only']),
  );
}
