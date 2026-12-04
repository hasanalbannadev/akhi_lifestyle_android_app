class MyReview {
  const MyReview({
    required this.id,
    required this.product,
    required this.slug,
    required this.rating,
    this.comment,
    this.images = const [],
    this.reply,
    this.isVisible = true,
    required this.createdAt,
  });

  final int id;
  final String product;
  final String slug;
  final int rating;
  final String? comment;
  final List<String> images;
  final String? reply;
  final bool isVisible;
  final String createdAt;
}
