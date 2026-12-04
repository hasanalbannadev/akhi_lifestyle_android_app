import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/status_chip.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order.dart';
import 'package:akhi_lifestyle/features/orders/presentation/widgets/order_breakdown.dart';
import 'package:akhi_lifestyle/features/orders/presentation/widgets/order_timeline.dart';

/// Read-only order view shared by Order Details and Track Order.
class OrderBody extends StatelessWidget {
  const OrderBody(this.o, {super.key});

  final Order o;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Expanded(
              child: Text('#${o.displayNo}',
                  style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            ),
            StatusChip.status(o.status),
          ]),
          Text(formatDate(o.createdAt, withTime: true),
              style: const TextStyle(color: AppColors.muted, fontSize: 12)),
          if (o.cancelRequested)
            const Padding(
              padding: EdgeInsets.only(top: 6),
              child: Text('Cancellation requested — waiting for the shop.',
                  style: TextStyle(color: AppColors.warning)),
            ),
          const SizedBox(height: 14),
          if (!o.isClosed) OrderTimeline(status: o.status),
          const Divider(height: 28),
          OrderBreakdown(o),
        ],
      );
}
