import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order.dart';
import 'package:akhi_lifestyle/features/orders/presentation/providers/orders_provider.dart';
import 'package:akhi_lifestyle/features/payments/presentation/providers/payments_provider.dart';
import 'package:akhi_lifestyle/features/payments/presentation/widgets/manual_pay_fields.dart';

/// Shown on unpaid orders: card payment button or manual (bKash/Nagad) form.
class PayNowCard extends ConsumerStatefulWidget {
  const PayNowCard(this.order, {super.key});

  final Order order;

  @override
  ConsumerState<PayNowCard> createState() => _PayNowState();
}

class _PayNowState extends ConsumerState<PayNowCard> {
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

  Future<void> _pay() async {
    final o = widget.order;
    final repo = ref.read(paymentsRepositoryProvider);
    if (o.isManualPay && !_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      if (o.isManualPay) {
        final msg = await repo.submitManual(o.orderNo, _sender.text.trim(), _trx.text.trim());
        ref.refreshOrder(o.orderNo);
        if (mounted) showSnack(context, msg.isEmpty ? 'Payment submitted' : msg);
      } else {
        final url = await repo.sslcommerzInit(o.orderNo);
        if (mounted) context.push(Routes.payWeb, extra: {'url': url, 'orderNo': o.orderNo});
      }
    } catch (e) {
      if (mounted) showError(context, e);
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final o = widget.order;
    final options = ref.watch(paymentOptionsProvider).valueOrNull;
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Form(
        key: _form,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('Complete your payment', style: TextStyle(fontWeight: FontWeight.w800)),
          if (o.isManualPay)
            ManualPayFields(account: options?.accountFor(o.paymentMethod), sender: _sender, trx: _trx),
          const SizedBox(height: 12),
          AppButton(
            label: o.isManualPay ? 'Submit payment' : 'Pay with card',
            loading: _busy,
            onPressed: _pay,
          ),
        ]),
      ),
    );
  }
}
