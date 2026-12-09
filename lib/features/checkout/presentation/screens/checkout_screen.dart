import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';
import 'package:akhi_lifestyle/features/account/presentation/providers/address_provider.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/coupon_provider.dart';
import 'package:akhi_lifestyle/features/cart/presentation/widgets/coupon_box.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/providers/checkout_provider.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/providers/min_order_provider.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/widgets/address_section.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/widgets/payment_section.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/widgets/place_order.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/widgets/summary_section.dart';
import 'package:akhi_lifestyle/features/payments/domain/entities/payments.dart';
import 'package:akhi_lifestyle/features/payments/presentation/providers/payments_provider.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutState();
}

class _CheckoutState extends ConsumerState<CheckoutScreen> {
  final _form = GlobalKey<FormState>();
  final _sender = TextEditingController();
  final _trx = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _sender.dispose();
    _trx.dispose();
    super.dispose();
  }

  String _method(PaymentOptions o) {
    final s = ref.watch(paymentMethodProvider);
    if (s != null && (s == 'cod' ? o.codEnabled : s == 'sslcommerz' ? o.sslEnabled : o.accountFor(s) != null)) return s;
    if (o.codEnabled) return 'cod';
    if (o.sslEnabled) return 'sslcommerz';
    return o.methods.isEmpty ? 'cod' : o.methods.first.key;
  }

  @override
  Widget build(BuildContext context) {
    final options = ref.watch(paymentOptionsProvider);
    final addresses = ref.watch(addressesProvider).valueOrNull ?? const [];
    final address = pickAddress(addresses, ref.watch(selectedAddressIdProvider));
    final cart = ref.watch(cartProvider).valueOrNull;
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout'), actions: [
        IconButton(
          onPressed: () => context.go(Routes.cart),
          icon: const Icon(Icons.shopping_cart_outlined, color: AppColors.primary),
        ),
      ]),
      body: AsyncView<PaymentOptions>(
        value: options,
        onRetry: () => ref.invalidate(paymentOptionsProvider),
        builder: (opt) {
          final method = _method(opt);
          final summary = ref.watch(checkoutSummaryProvider(CheckoutArgs(
            district: address?.district,
            coupon: ref.watch(couponCodeProvider),
            paymentMethod: method,
          )));
          return Form(
            key: _form,
            child: ListView(padding: const EdgeInsets.all(16), children: [
              const _Title('Delivery Address'),
              AddressSection(
                addresses: addresses,
                selected: address,
                onPick: (a) => ref.read(selectedAddressIdProvider.notifier).state = a.id,
              ),
              const SizedBox(height: 16),
              CouponBox(subtotal: cart?.subtotal ?? 0, title: 'Apply Coupon'),
              const SizedBox(height: 16),
              const _Title('Payment Method'),
              PaymentSection(
                options: opt,
                selected: method,
                onSelect: (m) => ref.read(paymentMethodProvider.notifier).state = m,
                sender: _sender,
                trx: _trx,
              ),
              const SizedBox(height: 12),
              SummarySection(summary: summary.valueOrNull),
              const SizedBox(height: 16),
              AppButton(
                label: 'Place Order',
                loading: _busy,
                onPressed: () => _submit(address, method, opt),
              ),
            ]),
          );
        },
      ),
    );
  }

  Future<void> _submit(Address? a, String method, PaymentOptions o) async {
    if (a == null) {
      showSnack(context, 'Please add a delivery address', error: true);
      return;
    }
    if (!_form.currentState!.validate()) return;
    final min = ref.read(minOrderAmountProvider).valueOrNull ?? 0;
    if ((ref.read(cartProvider).valueOrNull?.subtotal ?? 0) < min) {
      showSnack(context, 'Minimum order is ৳${min.toStringAsFixed(0)}', error: true);
      return;
    }
    setState(() => _busy = true);
    try {
      await placeOrder(ref, context,
          address: a,
          method: method,
          manual: o.accountFor(method) != null,
          sender: _sender.text.trim(),
          trx: _trx.text.trim());
    } catch (e) {
      if (mounted) showError(context, e);
    }
    if (mounted) setState(() => _busy = false);
  }
}

class _Title extends StatelessWidget {
  const _Title(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(text, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.ink)),
      );
}
