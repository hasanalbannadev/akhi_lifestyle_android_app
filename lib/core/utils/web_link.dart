import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';

const _tabs = {Routes.home, Routes.categories, Routes.cart, Routes.wishlist, Routes.profile};

/// Maps a link saved in the admin panel (a website path such as `/category/bags`)
/// to the matching app screen. Returns null when the app has no such screen.
String? appRouteForLink(String link) {
  final u = Uri.tryParse(link.trim());
  if (u == null) return null;
  final seg = u.pathSegments;
  final first = seg.isEmpty ? '' : seg.first;
  final slug = seg.length > 1 ? seg[1] : null;
  switch (first) {
    case '':
      return Routes.home;
    case 'shop':
      return Routes.shopPath(category: u.queryParameters['category'], query: u.queryParameters['q']);
    case 'category':
      return slug == null ? Routes.categories : Routes.shopPath(category: slug);
    case 'categories':
      return Routes.categories;
    case 'product':
      return slug == null ? null : Routes.productPath(slug);
    case 'offers':
      return slug == null ? Routes.offers : Routes.offerPath(slug);
    case 'cart':
      return Routes.cart;
    case 'wishlist':
      return Routes.wishlist;
    case 'track':
      return Routes.track;
    case 'checkout':
      return Routes.checkout;
    case 'contact':
      return Routes.support;
    case 'about':
      return Routes.webPagePath('/about', 'About Us');
    case 'privacy':
      return Routes.webPagePath('/privacy', 'Privacy Policy');
    case 'terms':
      return Routes.webPagePath('/terms', 'Terms & Conditions');
    case 'return-policy':
      return Routes.webPagePath('/return-policy', 'Return Policy');
    case 'account':
      return switch (slug) {
        'orders' => Routes.orders,
        'wishlist' => Routes.wishlist,
        'addresses' => Routes.addresses,
        'returns' => Routes.returns,
        'payments' => Routes.payments,
        'reviews' => Routes.myReviews,
        'notifications' => Routes.notifications,
        'support' => Routes.supportChat,
        _ => Routes.profile,
      };
  }
  return null;
}

/// Opens an admin-provided link: the shop's own website paths open inside the
/// app, other http(s) links open in the browser.
Future<void> openWebLink(BuildContext context, String? link) async {
  final l = (link ?? '').trim();
  if (l.isEmpty) return;
  final isHttp = l.startsWith('http');
  final site = Uri.parse(AppConfig.siteUrl).host.replaceFirst('www.', '');
  final host = isHttp ? (Uri.tryParse(l)?.host ?? '').replaceFirst('www.', '') : site;
  if (isHttp && host != site) {
    await launchUrl(Uri.parse(l), mode: LaunchMode.externalApplication);
    return;
  }
  final route = appRouteForLink(l);
  if (route == null) return;
  _tabs.contains(route) ? context.go(route) : context.push(route);
}
