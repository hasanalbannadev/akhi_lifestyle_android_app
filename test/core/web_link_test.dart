import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/utils/web_link.dart';

void main() {
  group('appRouteForLink maps website paths to app screens', () {
    test('shop, category and product', () {
      expect(appRouteForLink('/shop'), Routes.shopPath());
      expect(appRouteForLink('/shop?q=kurti'), Routes.shopPath(query: 'kurti'));
      expect(appRouteForLink('/category/bags'), Routes.shopPath(category: 'bags'));
      expect(appRouteForLink('/product/red-bag'), Routes.productPath('red-bag'));
    });

    test('offers', () {
      expect(appRouteForLink('/offers'), Routes.offers);
      expect(appRouteForLink('/offers/eid-sale'), Routes.offerPath('eid-sale'));
    });

    test('account pages', () {
      expect(appRouteForLink('/account/orders'), Routes.orders);
      expect(appRouteForLink('/account/addresses'), Routes.addresses);
      expect(appRouteForLink('/account'), Routes.profile);
    });

    test('static pages open inside the app', () {
      expect(appRouteForLink('/privacy'), Routes.webPagePath('/privacy', 'Privacy Policy'));
      expect(appRouteForLink('/about'), Routes.webPagePath('/about', 'About Us'));
    });

    test('root, cart and unknown paths', () {
      expect(appRouteForLink('/'), Routes.home);
      expect(appRouteForLink('/cart'), Routes.cart);
      expect(appRouteForLink('/something-new'), isNull);
    });

    test('full website URL is understood by its path', () {
      expect(appRouteForLink('https://akhilifestyle.com/category/bags'),
          Routes.shopPath(category: 'bags'));
    });
  });
}
