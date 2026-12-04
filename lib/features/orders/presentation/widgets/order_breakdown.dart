import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/constants/app_strings.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/status_chip.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order.dart';

Widget _row(String l, Widget v) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
        Text(l, style: const TextStyle(color: AppColors.muted)),
        v,
      ]),
    );

/// Items + totals + shipping + payment info.
class OrderBreakdown extends StatelessWidget {
  const OrderBreakdown(this.o, {super.key});

  final Order o;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Items', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
          for (final i in o.items)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Row(children: [
                Expanded(
                  child: Text('${i.name}${i.colorName == null ? '' : ' (${i.colorName})'} × ${i.quantity}'),
                ),
                Text(taka(i.lineTotal), style: const TextStyle(fontWeight: FontWeight.w600)),
              ]),
            ),
          const Divider(height: 20),
          _row('Subtotal', Text(taka(o.subtotal))),
          if (o.discount > 0) _row('Discount', Text('-${taka(o.discount)}')),
          _row('Delivery', Text(o.shippingFee == 0 ? 'Free' : taka(o.shippingFee))),
          _row('Total', Text(taka(o.total),
              style: const TextStyle(fontWeight: FontWeight.w800, color: AppColors.primary))),
          const Divider(height: 20),
          const Text('Delivery Address', style: TextStyle(fontWeight: FontWeight.w800)),
          Text('${o.shipName} · ${o.shipPhone}'),
          Text(o.shipLine, style: const TextStyle(color: AppColors.muted)),
          const SizedBox(height: 10),
          _row('Payment', Text(AppStrings.payLabel(o.paymentMethod, o.paymentLabel))),
          _row('Payment status', StatusChip.status(o.paymentStatus)),
          if (o.trackingCode != null)
            _row('${o.courier ?? 'Courier'} tracking', SelectableText(o.trackingCode!)),
        ],
      );
}
