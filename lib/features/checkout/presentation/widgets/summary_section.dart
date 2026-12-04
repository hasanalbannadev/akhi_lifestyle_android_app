import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/features/cart/domain/entities/cart.dart';

class SummarySection extends StatelessWidget {
  const SummarySection({super.key, required this.summary});

  final CartSummary? summary;

  Widget _row(String l, String v, {bool bold = false, Color? color}) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 3),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text(l, style: TextStyle(fontWeight: bold ? FontWeight.w800 : FontWeight.w500)),
          Text(v,
              style: TextStyle(
                  fontWeight: bold ? FontWeight.w800 : FontWeight.w600,
                  fontSize: bold ? 17 : 14,
                  color: color)),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    final s = summary;
    if (s == null) {
      return const Padding(
        padding: EdgeInsets.all(12),
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      );
    }
    return Column(children: [
      _row('Subtotal', taka(s.subtotal)),
      if (s.discount > 0) _row('Discount', '-${taka(s.discount)}', color: AppColors.success),
      _row('Delivery', s.shippingFee == null ? 'Select address' : (s.shippingFee == 0 ? 'Free' : taka(s.shippingFee))),
      if (s.couponError != null)
        Align(
          alignment: Alignment.centerLeft,
          child: Text(s.couponError!, style: const TextStyle(color: AppColors.danger, fontSize: 12)),
        ),
      const Divider(),
      _row('Total', taka(s.total), bold: true, color: AppColors.primary),
    ]);
  }
}
