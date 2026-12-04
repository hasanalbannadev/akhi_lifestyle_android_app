import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/reviews/domain/entities/my_review.dart';

class MyReviewModel extends MyReview {
  const MyReviewModel({
    required super.id,
    required super.product,
    required super.slug,
    required super.rating,
    super.comment,
    super.images,
    super.reply,
    super.isVisible,
    required super.createdAt,
  });

  factory MyReviewModel.fromJson(Map<String, dynamic> j) => MyReviewModel(
        id: asInt(j['id']),
        product: asStr(j['product']),
        slug: asStr(j['slug']),
        rating: asInt(j['rating']),
        comment: asStrOrNull(j['comment']),
        images: asStrList(j['images']),
        reply: asStrOrNull(j['reply']),
        isVisible: asBool(j['is_visible'], true),
        createdAt: asStr(j['created_at']),
      );
}
