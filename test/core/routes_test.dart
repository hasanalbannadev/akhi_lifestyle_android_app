import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';

void main() {
  group('safeNext (same rule as the website)', () {
    test('keeps in-app paths', () {
      expect(Routes.safeNext('/orders'), '/orders');
      expect(Routes.safeNext('/order/AL123'), '/order/AL123');
    });
    test('falls back to the profile for anything else', () {
      expect(Routes.safeNext(null), Routes.profile);
      expect(Routes.safeNext(''), Routes.profile);
      expect(Routes.safeNext('https://evil.com'), Routes.profile);
      expect(Routes.safeNext('//evil.com'), Routes.profile);
    });
  });

  group('path builders', () {
    test('otpPath encodes the phone and the return path', () {
      final p = Routes.otpPath('01712345678', from: '/checkout');
      final uri = Uri.parse(p);
      expect(uri.path, '/otp');
      expect(uri.queryParameters['phone'], '01712345678');
      expect(uri.queryParameters['from'], '/checkout');
    });
    test('otpPath without from', () {
      expect(Uri.parse(Routes.otpPath('01712345678')).queryParameters.containsKey('from'), isFalse);
    });
    test('shopPath', () {
      expect(Routes.shopPath(), '/shop');
      final uri = Uri.parse(Routes.shopPath(category: 'women', title: 'Women'));
      expect(uri.queryParameters, {'category': 'women', 'title': 'Women'});
      expect(Uri.parse(Routes.shopPath(query: 'kurti')).queryParameters['q'], 'kurti');
    });
    test('detail paths', () {
      expect(Routes.productPath('red-kurti'), '/product/red-kurti');
      expect(Routes.orderPath('AL1'), '/order/AL1');
      expect(Routes.orderSuccessPath('AL1'), '/order-success/AL1');
      expect(Routes.returnRequestPath('AL1'), '/return-request/AL1');
    });
  });

  test('protected screens need login; browsing screens do not', () {
    bool needsLogin(String loc) => Routes.protected.any(loc.startsWith);
    expect(needsLogin(Routes.checkout), isTrue);
    expect(needsLogin(Routes.orders), isTrue);
    expect(needsLogin('/order/AL1'), isTrue);
    expect(needsLogin(Routes.home), isFalse);
    expect(needsLogin(Routes.cart), isFalse);
    expect(needsLogin('/product/red-kurti'), isFalse);
    expect(needsLogin(Routes.track), isFalse);
  });
}
