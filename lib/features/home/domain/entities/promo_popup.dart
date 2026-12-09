/// Live pop-up campaign from GET /coupons/popup (a coupon code, or banner only).
class PromoPopup {
  const PromoPopup({
    required this.id,
    this.code,
    this.label = '',
    this.title,
    this.text,
    this.image,
    this.buttonText,
    this.link,
    this.seconds = 2,
    this.bannerOnly = false,
  });

  final int id;
  final String? code;
  final String label;
  final String? title;
  final String? text;
  final String? image;
  final String? buttonText;
  final String? link;
  final int seconds;
  final bool bannerOnly;

  bool get hasCode => !bannerOnly && (code ?? '').isNotEmpty;
}
