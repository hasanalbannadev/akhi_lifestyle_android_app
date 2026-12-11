import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/features/pages/presentation/screens/about_screen.dart';
import 'package:akhi_lifestyle/features/pages/presentation/screens/privacy_screen.dart';
import 'package:akhi_lifestyle/features/pages/presentation/screens/terms_screen.dart';
import 'package:akhi_lifestyle/features/pages/presentation/screens/return_policy_screen.dart';
import 'package:akhi_lifestyle/features/pages/presentation/screens/contact_screen.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';
import 'package:akhi_lifestyle/features/account/presentation/screens/address_form_screen.dart';
import 'package:akhi_lifestyle/features/account/presentation/screens/addresses_screen.dart';
import 'package:akhi_lifestyle/features/account/presentation/screens/edit_profile_screen.dart';
import 'package:akhi_lifestyle/features/account/presentation/screens/profile_screen.dart';
import 'package:akhi_lifestyle/features/account/presentation/screens/settings_screen.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/auth/presentation/screens/login_screen.dart';
import 'package:akhi_lifestyle/features/auth/presentation/screens/otp_screen.dart';
import 'package:akhi_lifestyle/features/cart/presentation/screens/cart_screen.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/screens/categories_screen.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/screens/search_screen.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/screens/shop_screen.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/screens/checkout_screen.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/screens/order_success_screen.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/screens/sslcommerz_webview_screen.dart';
import 'package:akhi_lifestyle/features/home/presentation/screens/home_screen.dart';
import 'package:akhi_lifestyle/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:akhi_lifestyle/features/offers/presentation/screens/offer_detail_screen.dart';
import 'package:akhi_lifestyle/features/offers/presentation/screens/offers_screen.dart';
import 'package:akhi_lifestyle/features/onboarding/presentation/onboarding_screen.dart';
import 'package:akhi_lifestyle/features/orders/presentation/screens/order_detail_screen.dart';
import 'package:akhi_lifestyle/features/orders/presentation/screens/orders_screen.dart';
import 'package:akhi_lifestyle/features/orders/presentation/screens/track_order_screen.dart';
import 'package:akhi_lifestyle/features/payments/presentation/screens/payment_history_screen.dart';
import 'package:akhi_lifestyle/features/product/presentation/screens/product_detail_screen.dart';
import 'package:akhi_lifestyle/features/returns/presentation/screens/return_request_screen.dart';
import 'package:akhi_lifestyle/features/returns/presentation/screens/returns_screen.dart';
import 'package:akhi_lifestyle/features/reviews/presentation/screens/my_reviews_screen.dart';
import 'package:akhi_lifestyle/features/shell/presentation/main_shell.dart';
import 'package:akhi_lifestyle/features/splash/presentation/splash_screen.dart';
import 'package:akhi_lifestyle/features/support/presentation/screens/support_chat_screen.dart';
import 'package:akhi_lifestyle/features/support/presentation/screens/support_screen.dart';
import 'package:akhi_lifestyle/features/wishlist/presentation/screens/wishlist_screen.dart';

GoRoute _r(String path, Widget Function(GoRouterState s) b) =>
    GoRoute(path: path, builder: (_, s) => b(s));

StatefulShellBranch _tab(String path, Widget w) =>
    StatefulShellBranch(routes: [GoRoute(path: path, builder: (_, __) => w)]);

final routerProvider = Provider<GoRouter>((ref) {
  final refresh = ValueNotifier<int>(0);
  ref.listen(authProvider, (_, __) => refresh.value++);
  ref.onDispose(refresh.dispose);

  return GoRouter(
    initialLocation: Routes.splash,
    refreshListenable: refresh,
    redirect: (context, state) {
      final auth = ref.read(authProvider);
      if (auth.isLoading) return null;
      final loc = state.uri.path;
      final needsLogin = Routes.protected
          .any((p) => p.endsWith('/') ? loc.startsWith(p) : loc == p);
      if (needsLogin && auth.valueOrNull == null) {
        return Routes.loginFrom(state.uri.toString());
      }
      return null;
    },
    routes: [
      _r(Routes.splash, (_) => const SplashScreen()),
      _r(Routes.onboarding, (_) => const OnboardingScreen()),
      _r(Routes.login, (s) => LoginScreen(from: s.uri.queryParameters['from'])),
      _r(Routes.otp, (s) => OtpScreen(
            phone: s.uri.queryParameters['phone'] ?? '',
            from: s.uri.queryParameters['from'],
          )),
      StatefulShellRoute.indexedStack(
        builder: (_, __, shell) => MainShell(navigationShell: shell),
        branches: [
          _tab(Routes.home, const HomeScreen()),
          _tab(Routes.categories, const CategoriesScreen()),
          _tab(Routes.cart, const CartScreen()),
          _tab(Routes.wishlist, const WishlistScreen()),
          _tab(Routes.profile, const ProfileScreen()),
        ],
      ),
      _r(Routes.search, (_) => const SearchScreen()),
      _r('/shop', (s) => ShopScreen(
            key: ValueKey(s.uri.toString()),
            category: s.uri.queryParameters['category'],
            query: s.uri.queryParameters['q'],
            title: s.uri.queryParameters['title'],
          )),
      _r('/product/:slug', (s) => ProductDetailScreen(slug: s.pathParameters['slug']!)),
      _r(Routes.checkout, (_) => const CheckoutScreen()),
      _r('/order-success/:orderNo', (s) => OrderSuccessScreen(orderNo: s.pathParameters['orderNo']!)),
      _r(Routes.payWeb, (s) {
        final x = (s.extra as Map?) ?? const {};
        return SslCommerzWebViewScreen(
            url: '${x['url'] ?? ''}', orderNo: '${x['orderNo'] ?? ''}');
      }),
      _r(Routes.about, (_) => const AboutScreen()),
      _r(Routes.privacy, (_) => const PrivacyScreen()),
      _r(Routes.terms, (_) => const TermsScreen()),
      _r(Routes.returnPolicy, (_) => const ReturnPolicyScreen()),
      _r(Routes.contact, (_) => const ContactScreen()),
      _r(Routes.orders, (_) => const OrdersScreen()),
      _r('/order/:orderNo', (s) => OrderDetailScreen(orderNo: s.pathParameters['orderNo']!)),
      _r(Routes.track, (_) => const TrackOrderScreen()),
      _r(Routes.returns, (_) => const ReturnsScreen()),
      _r('/return-request/:orderNo', (s) => ReturnRequestScreen(orderNo: s.pathParameters['orderNo']!)),
      _r(Routes.addresses, (_) => const AddressesScreen()),
      _r(Routes.addressForm, (s) => AddressFormScreen(address: s.extra is Address ? s.extra as Address : null)),
      _r(Routes.editProfile, (_) => const EditProfileScreen()),
      _r(Routes.payments, (_) => const PaymentHistoryScreen()),
      _r(Routes.myReviews, (_) => const MyReviewsScreen()),
      _r(Routes.notifications, (_) => const NotificationsScreen()),
      _r(Routes.support, (_) => const SupportScreen()),
      _r(Routes.supportChat, (_) => const SupportChatScreen()),
      _r(Routes.offers, (_) => const OffersScreen()),
      _r('/offer/:slug', (s) => OfferDetailScreen(slug: s.pathParameters['slug']!)),
      _r(Routes.settings, (_) => const SettingsScreen()),
    ],
  );
});
