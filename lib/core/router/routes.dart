/// Route paths + helpers. Always navigate through these.
class Routes {
  static const splash = '/splash';
  static const onboarding = '/onboarding';
  static const login = '/login';
  static const otp = '/otp';

  // Bottom-nav tabs
  static const home = '/home';
  static const categories = '/categories';
  static const cart = '/cart';
  static const wishlist = '/wishlist';
  static const profile = '/profile';

  static const search = '/search';
  static const checkout = '/checkout';
  static const orders = '/orders';
  static const track = '/track';
  static const addresses = '/addresses';
  static const addressForm = '/address-form';
  static const editProfile = '/edit-profile';
  static const payments = '/payments';
  static const returns = '/returns';
  static const myReviews = '/my-reviews';
  static const notifications = '/notifications';
  static const support = '/support';
  static const supportChat = '/support-chat';
  static const offers = '/offers';
  static const settings = '/settings';
  static const payWeb = '/pay-web';
  static const webPage = '/page';

  static String loginFrom(String from) =>
      '/login?from=${Uri.encodeComponent(from)}';
  /// Same rule as the website's safeNext(): only in-app paths, default = account.
  static String safeNext(String? n) =>
      n != null && n.startsWith('/') && !n.startsWith('//') ? n : profile;

  static String otpPath(String phone, {String? from}) =>
      '/otp?phone=${Uri.encodeComponent(phone)}'
      '${from == null ? '' : '&from=${Uri.encodeComponent(from)}'}';

  static String productPath(String slug) => '/product/$slug';
  static String orderPath(String orderNo) => '/order/$orderNo';
  static String orderSuccessPath(String orderNo) => '/order-success/$orderNo';
  static String returnRequestPath(String orderNo) => '/return-request/$orderNo';
  static String offerPath(String slug) => '/offer/$slug';

  /// A page of the shop website shown inside the app (about, privacy, ...).
  static String webPagePath(String path, String title) =>
      '/page?path=${Uri.encodeComponent(path)}&title=${Uri.encodeComponent(title)}';

  /// Product listing (category / search / all products).
  static String shopPath({String? category, String? query, String? title}) {
    final p = <String, String>{
      if (category != null) 'category': category,
      if (query != null) 'q': query,
      if (title != null) 'title': title,
    };
    return Uri(path: '/shop', queryParameters: p.isEmpty ? null : p).toString();
  }

  /// Screens that need a logged-in customer.
  static const protected = <String>[
    checkout, orders, addresses, addressForm, editProfile, payments, returns,
    myReviews, notifications, supportChat, settings, '/order/', '/order-success/',
    '/return-request/', payWeb,
  ];
}
