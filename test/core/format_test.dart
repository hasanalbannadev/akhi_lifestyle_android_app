import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';

void main() {
  group('taka', () {
    test('formats with thousands separators', () {
      expect(taka(1250), '৳1,250');
      expect(taka(2100), '৳2,100');
      expect(taka(1234567), '৳1,234,567');
    });
    test('handles small, zero, null and negative values', () {
      expect(taka(850), '৳850');
      expect(taka(0), '৳0');
      expect(taka(null), '৳0');
      expect(taka(-1500), '৳-1,500');
    });
    test('rounds decimals', () => expect(taka(99.6), '৳100'));
  });

  group('discountPercent', () {
    test('computes percentage off', () => expect(discountPercent(1250, 1800), 31));
    test('is zero without a compare price', () {
      expect(discountPercent(500, null), 0);
      expect(discountPercent(500, 500), 0);
      expect(discountPercent(500, 400), 0);
    });
  });

  group('phone helpers', () {
    test('normalizePhone strips spaces, dashes and country code', () {
      expect(normalizePhone('+8801712345678'), '01712345678');
      expect(normalizePhone('8801712345678'), '01712345678');
      expect(normalizePhone('0171-234 5678'), '01712345678');
    });
    test('isValidBdPhone accepts valid numbers', () {
      expect(isValidBdPhone('01712345678'), isTrue);
      expect(isValidBdPhone('+8801912345678'), isTrue);
      expect(isValidBdPhone('01312345678'), isTrue);
    });
    test('isValidBdPhone rejects bad numbers', () {
      expect(isValidBdPhone(''), isFalse);
      expect(isValidBdPhone('01212345678'), isFalse); // 012 is not a BD operator
      expect(isValidBdPhone('0171234567'), isFalse); // too short
      expect(isValidBdPhone('017123456789'), isFalse); // too long
      expect(isValidBdPhone('abc'), isFalse);
    });
    test('prettyPhone formats like the design', () {
      expect(prettyPhone('01712345678'), '+880 1712 345678');
      expect(prettyPhone('+8801712345678'), '+880 1712 345678');
      expect(prettyPhone('123'), '123');
    });
  });

  group('dates', () {
    test('formatDate', () {
      expect(formatDate('2025-07-12T10:00:00'), '12 Jul, 2025');
      expect(formatDate(null), '');
      expect(formatDate('not a date'), '');
    });
    test('formatDate with time uses 12 hour clock', () {
      expect(formatDate('2025-07-12T15:05:00', withTime: true), '12 Jul, 2025 · 3:05 PM');
      expect(formatDate('2025-07-12T00:09:00', withTime: true), '12 Jul, 2025 · 12:09 AM');
    });
    test('timeAgo buckets', () {
      String ago(Duration d) => timeAgo(DateTime.now().subtract(d).toIso8601String());
      expect(ago(const Duration(seconds: 10)), 'Just now');
      expect(ago(const Duration(minutes: 5)), '5 min ago');
      expect(ago(const Duration(hours: 2)), '2 hours ago');
      expect(ago(const Duration(days: 3)), '3 days ago');
      expect(timeAgo(null), '');
    });
  });

  test('prettify', () {
    expect(prettify('in_transit'), 'In transit');
    expect(prettify('paid'), 'Paid');
    expect(prettify(''), '');
    expect(prettify(null), '');
  });
}
