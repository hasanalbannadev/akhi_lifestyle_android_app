class Suggestion {
  const Suggestion({required this.name, required this.slug, this.code});

  final String name;
  final String slug;
  final String? code;
}

class ReviewItem {
  const ReviewItem({
    required this.rating,
    this.comment,
    this.images = const [],
    this.reply,
    required this.createdAt,
    required this.name,
  });

  final int rating;
  final String? comment;
  final List<String> images;
  final String? reply;
  final String createdAt;
  final String name;
}

class ReviewsPage {
  const ReviewsPage({this.average, required this.count, required this.items});

  final double? average;
  final int count;
  final List<ReviewItem> items;
}

class DeliveryZone {
  const DeliveryZone({
    required this.name,
    required this.districts,
    required this.fee,
    this.freeOver,
  });

  final String name;
  final List<String> districts;
  final double fee;
  final double? freeOver;
}
