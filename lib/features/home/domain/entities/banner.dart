class HomeBanner {
  const HomeBanner({
    required this.id,
    this.title,
    this.imageUrl,
    this.linkUrl,
    this.subtitle,
    this.buttonText,
    this.placement,
  });

  final int id;
  final String? title;
  final String? imageUrl;
  final String? linkUrl;
  final String? subtitle;
  final String? buttonText;
  final String? placement;
}
