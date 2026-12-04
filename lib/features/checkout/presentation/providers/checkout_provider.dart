import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';
import 'package:akhi_lifestyle/features/cart/domain/entities/cart.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';

/// Address the customer picked at checkout (null = use the default one).
final selectedAddressIdProvider = StateProvider<int?>((ref) => null);

/// Chosen payment method key: cod | sslcommerz | pm_<id> (null = first available).
final paymentMethodProvider = StateProvider<String?>((ref) => null);

Address? pickAddress(List<Address> list, int? selectedId) {
  if (list.isEmpty) return null;
  for (final a in list) {
    if (a.id == selectedId) return a;
  }
  for (final a in list) {
    if (a.isDefault) return a;
  }
  return list.first;
}

class CheckoutArgs {
  const CheckoutArgs({this.district, this.coupon, this.paymentMethod});

  final String? district;
  final String? coupon;
  final String? paymentMethod;

  @override
  bool operator ==(Object o) =>
      o is CheckoutArgs &&
      o.district == district &&
      o.coupon == coupon &&
      o.paymentMethod == paymentMethod;

  @override
  int get hashCode => Object.hash(district, coupon, paymentMethod);
}

final checkoutSummaryProvider =
    FutureProvider.autoDispose.family<CartSummary, CheckoutArgs>(
  (ref, a) => ref.watch(cartRepositoryProvider).summary(
        district: a.district,
        couponCode: a.coupon,
        paymentMethod: a.paymentMethod,
      ),
);
