import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/constants/app_strings.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/features/orders/presentation/providers/orders_provider.dart';

void showInvoice(BuildContext context, String orderNo) => showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: .8,
        builder: (_, scroll) => _Invoice(orderNo, scroll),
      ),
    );

class _Invoice extends ConsumerWidget {
  const _Invoice(this.orderNo, this.scroll);

  final String orderNo;
  final ScrollController scroll;

  @override
  Widget build(BuildContext context, WidgetRef ref) => AsyncView(
        value: ref.watch(invoiceProvider(orderNo)),
        onRetry: () => ref.invalidate(invoiceProvider(orderNo)),
        builder: (v) => ListView(controller: scroll, padding: const EdgeInsets.all(20), children: [
          Text('Invoice ${v.invoiceNo}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          Text(formatDate(v.date), style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 12),
          Text('${v.customerName} · ${v.customerPhone}'),
          Text(v.shipTo, style: const TextStyle(color: AppColors.muted)),
          const Divider(height: 24),
          for (final i in v.items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 3),
              child: Row(children: [
                Expanded(child: Text('${i.name} × ${i.quantity}')),
                Text(taka(i.lineTotal)),
              ]),
            ),
          const Divider(height: 24),
          _line('Subtotal', taka(v.subtotal)),
          if (v.discount > 0) _line('Discount', '-${taka(v.discount)}'),
          _line('Delivery', taka(v.shippingFee)),
          _line('Total', taka(v.total), bold: true),
          const SizedBox(height: 8),
          _line('Payment', AppStrings.payLabel(v.paymentMethod, v.paymentLabel)),
        ]),
      );

  Widget _line(String l, String r, {bool bold = false}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(l, style: TextStyle(fontWeight: bold ? FontWeight.w800 : FontWeight.w500)),
          Text(r, style: TextStyle(fontWeight: bold ? FontWeight.w800 : FontWeight.w600)),
        ]),
      );
}
