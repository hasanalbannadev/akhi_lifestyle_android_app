import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/status_chip.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order.dart';
import 'package:akhi_lifestyle/features/orders/presentation/widgets/order_timeline.dart';

class OrderCard extends StatelessWidget {
  const OrderCard(this.order, {super.key});

  final Order order;

  @override
  Widget build(BuildContext context) {
    final o = order;
    final open = !o.isClosed && !o.isDelivered;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
            child: Text('#${o.displayNo}',
                style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
          ),
          StatusChip.status(o.status),
        ]),
        const SizedBox(height: 4),
        Text('${taka(o.total)} · ${formatDate(o.createdAt)}',
            style: const TextStyle(color: AppColors.muted, fontSize: 13)),
        if (open) ...[
          const SizedBox(height: 12),
          OrderTimeline(status: o.status, compact: true),
        ],
        const SizedBox(height: 12),
        AppButton(
          label: open ? 'Track Order' : 'View Details',
          outlined: !open,
          height: 42,
          onPressed: () => context.push(Routes.orderPath(o.orderNo)),
        ),
      ]),
    );
  }
}
