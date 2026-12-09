/// A product the shop sent in the chat: 3-4 lines "name / price / .../product/<slug>".
/// Same rule as the website's parseProductMsg(); anything else is a normal message.
class ProductMsg {
  const ProductMsg({required this.name, required this.price, required this.slug});

  final String name;
  final String price;
  final String slug;
}

ProductMsg? parseProductMsg(String? text) {
  if (text == null) return null;
  final lines = text.split('\n').map((l) => l.trim()).where((l) => l.isNotEmpty).toList();
  if (lines.length < 3 || lines.length > 4) return null;
  final m = RegExp(r'^https?://[^/\s]+/product/([^/?#\s]+)/?$', caseSensitive: false)
      .firstMatch(lines.last);
  if (m == null) return null;
  return ProductMsg(name: lines.first, price: lines[1], slug: m.group(1)!);
}
