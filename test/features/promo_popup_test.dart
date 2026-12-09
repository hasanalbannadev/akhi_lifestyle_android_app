import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/features/home/data/models/promo_popup_model.dart';

void main() {
  group('promoPopupFromJson', () {
    test('null body (no live campaign) gives null', () {
      expect(promoPopupFromJson(null), isNull);
    });

    test('coupon campaign keeps code, label and delay', () {
      final p = promoPopupFromJson({
        'id': '3',
        'code': 'WELCOME10',
        'label': '10% ছাড়',
        'title': 'Welcome',
        'seconds': '5',
        'banner_only': false,
      })!;
      expect(p.id, 3);
      expect(p.hasCode, isTrue);
      expect(p.seconds, 5);
    });

    test('banner-only campaign never shows a code', () {
      final p = promoPopupFromJson({'id': 1, 'code': null, 'banner_only': true})!;
      expect(p.hasCode, isFalse);
      expect(p.seconds, 2);
    });
  });
}
