import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Coupon code the customer applied (shared by Cart and Checkout).
final couponCodeProvider = StateProvider<String?>((ref) => null);
