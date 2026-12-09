import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/constants/app_strings.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';

class StatusChip extends StatelessWidget {
  const StatusChip({super.key, required this.label, this.bg, this.fg});

  /// Picks colours by status key (order / payment / return status).
  factory StatusChip.status(String status, {String? label}) {
    final (bg, fg) = _colors(status);
    final text = label ??
        AppStrings.orderStatus[status] ??
        AppStrings.paymentStatus[status] ??
        AppStrings.returnStatus[status] ??
        prettify(status);
    return StatusChip(label: text, bg: bg, fg: fg);
  }

  final String label;
  final Color? bg;
  final Color? fg;

  static (Color, Color) _colors(String s) {
    switch (s) {
      case 'pending':
      case 'pending_verification':
      case 'requested':
      case 'unpaid':
        return (AppColors.warningSoft, AppColors.warning);
      case 'confirmed':
      case 'processing':
      case 'approved':
      case 'pickup':
      case 'shipped':
        return (AppColors.infoSoft, AppColors.info);
      case 'delivered':
      case 'paid':
      case 'received':
      case 'refunded':
        return (AppColors.successSoft, AppColors.success);
      case 'cancelled':
      case 'failed':
      case 'rejected':
      case 'returned':
        return (AppColors.dangerSoft, AppColors.danger);
      default:
        return (AppColors.pinkBg, AppColors.primary);
    }
  }

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: bg ?? AppColors.pinkBg,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(label,
            style: TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: fg ?? AppColors.primary,
            )),
      );
}
