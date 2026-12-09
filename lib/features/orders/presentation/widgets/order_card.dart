import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Color(0x14E62A78), blurRadius: 10, offset: Offset(0, 3)),
        ],
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Expanded(
            child: Text('#${o.displayNo}',
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
          ),
          StatusChip.status(o.status),
        ]),
        const SizedBox(height: 4),
        Text('${taka(o.total)} · ${formatDate(o.createdAt)}',
            style: const TextStyle(color: AppColors.ink, fontSize: 12.5)),
        if (open) ...[
          const SizedBox(height: 12),
          OrderTimeline(status: o.status, compact: true),
        ],
        const SizedBox(height: 12),
        AppButton(
          label: open ? 'Track Order' : 'View Details',
          outlined: open,
          neutral: !open,
          height: 42,
          onPressed: () => context.push(Routes.orderPath(o.orderNo)),
        ),
      ]),
    );
  }
}
