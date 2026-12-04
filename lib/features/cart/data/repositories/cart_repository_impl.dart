import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/cart/data/models/cart_model.dart';
import 'package:akhi_lifestyle/features/cart/domain/entities/cart.dart';
import 'package:akhi_lifestyle/features/cart/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  CartRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<CartView> get() async => cartViewFromJson(await _api.get('/cart', cart: true));

  @override
  Future<CartView> add(int productId, {int quantity = 1, int? colorId}) async =>
      cartViewFromJson(await _api.post('/cart/items',
          body: {'product_id': productId, 'quantity': quantity, 'color_id': colorId},
          cart: true));

  @override
  Future<CartView> setQty(int productId, int quantity, {int colorId = 0}) async =>
      cartViewFromJson(await _api.put('/cart/items/$productId',
          body: {'quantity': quantity}, query: {'color_id': colorId}, cart: true));

  @override
  Future<CartView> remove(int productId, {int colorId = 0}) async =>
      cartViewFromJson(await _api.delete('/cart/items/$productId',
          query: {'color_id': colorId}, cart: true));

  @override
  Future<CartView> clear() async =>
      cartViewFromJson(await _api.delete('/cart', cart: true));

  @override
  Future<CartSummary> summary(
          {String? district, String? couponCode, String? paymentMethod}) async =>
      cartSummaryFromJson(await _api.get('/cart/summary',
          query: {
            'district': district,
            'coupon_code': couponCode,
            'payment_method': paymentMethod,
          },
          cart: true));

  @override
  Future<CouponResult> validateCoupon(String code, double subtotal) async {
    final j = asMap(await _api.post('/coupons/validate',
        body: {'code': code, 'subtotal': subtotal}));
    return CouponResult(code: asStr(j['code'], code), discount: asDouble(j['discount']));
  }
}
