import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/features/support/domain/product_msg.dart';

void main() {
  group('parseProductMsg (shop sends a product in the chat)', () {
    test('name / price / link becomes a product card', () {
      final m = parseProductMsg('Red Handbag\n850 Tk\nhttps://akhilifestyle.com/product/red-handbag');
      expect(m!.name, 'Red Handbag');
      expect(m.price, '850 Tk');
      expect(m.slug, 'red-handbag');
    });

    test('four lines (extra note) still works and blank lines are ignored', () {
      final m = parseProductMsg('Bag\n\n500 Tk\nNew!\nhttps://x.com/product/bag/');
      expect(m!.slug, 'bag');
    });

    test('normal messages are not product cards', () {
      expect(parseProductMsg(null), isNull);
      expect(parseProductMsg('Hello'), isNull);
      expect(parseProductMsg('a\nb\nhttps://x.com/shop'), isNull);
      expect(parseProductMsg('a\nb\nc\nd\nhttps://x.com/product/s'), isNull);
    });
  });
}
