import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';

/// Shop's minimum order amount (GET /shop/info -> min_order_amount); 0 = none.
final minOrderAmountProvider = FutureProvider<double>((ref) async {
  try {
    final j = asMap(await ref.watch(apiClientProvider).get('/shop/info'));
    return asDouble(j['min_order_amount']);
  } catch (_) {
    return 0;
  }
});
