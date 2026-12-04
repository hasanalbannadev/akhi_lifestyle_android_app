import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/catalog_extras.dart';

Suggestion suggestionFromJson(Map<String, dynamic> j) => Suggestion(
      name: asStr(j['name']),
      slug: asStr(j['slug']),
      code: asStrOrNull(j['code']),
    );

ReviewsPage reviewsPageFromJson(Map<String, dynamic> j) => ReviewsPage(
      average: asDoubleOrNull(j['average']),
      count: asInt(j['count']),
      items: asMapList(j['items'])
          .map((e) => ReviewItem(
                rating: asInt(e['rating']),
                comment: asStrOrNull(e['comment']),
                images: asStrList(e['images']),
                reply: asStrOrNull(e['reply']),
                createdAt: asStr(e['created_at']),
                name: asStr(e['name'], 'Customer'),
              ))
          .toList(),
    );

DeliveryZone deliveryZoneFromJson(Map<String, dynamic> j) => DeliveryZone(
      name: asStr(j['name']),
      districts: asStrList(j['districts']),
      fee: asDouble(j['fee']),
      freeOver: asDoubleOrNull(j['free_over']),
    );
