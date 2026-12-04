import 'package:akhi_lifestyle/features/cart/domain/entities/cart.dart';

abstract class CartRepository {
  Future<CartView> get();
  Future<CartView> add(int productId, {int quantity = 1, int? colorId});
  Future<CartView> setQty(int productId, int quantity, {int colorId = 0});
  Future<CartView> remove(int productId, {int colorId = 0});
  Future<CartView> clear();
  Future<CartSummary> summary({String? district, String? couponCode, String? paymentMethod});
  Future<CouponResult> validateCoupon(String code, double subtotal);
}
