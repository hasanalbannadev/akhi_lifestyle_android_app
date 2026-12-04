import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/features/notifications/domain/entities/notif_item.dart';

class NotifTile extends StatelessWidget {
  const NotifTile({
    super.key,
    required this.item,
    required this.unread,
    required this.onTap,
  });

  final NotifItem item;
  final bool unread;
  final VoidCallback onTap;

  (IconData, Color, Color) get _look {
    switch (item.status) {
      case 'delivered':
      case 'refunded':
        return (Icons.check_circle_rounded, AppColors.success, AppColors.successSoft);
      case 'shipped':
        return (Icons.local_shipping_rounded, AppColors.success, AppColors.successSoft);
      case 'cancelled':
      case 'rejected':
      case 'returned':
        return (Icons.cancel_rounded, AppColors.danger, AppColors.dangerSoft);
      case 'approved':
      case 'confirmed':
      case 'processing':
      case 'pickup':
        return (Icons.inventory_2_rounded, AppColors.info, AppColors.infoSoft);
      default:
        return (
          item.isReturn ? Icons.assignment_return_rounded : Icons.receipt_long_rounded,
          AppColors.warning,
          AppColors.warningSoft,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final (icon, fg, bg) = _look;
    return InkWell(
      onTap: onTap,
      child: Container(
        color: unread ? AppColors.blush : Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: Row(
          children: [
            CircleAvatar(
              radius: 20,
              backgroundColor: bg,
              child: Icon(icon, color: fg, size: 22),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.text,
                      style: TextStyle(
                          fontWeight: unread ? FontWeight.w700 : FontWeight.w500)),
                  const SizedBox(height: 2),
                  Text(timeAgo(item.createdAt),
                      style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                ],
              ),
            ),
            if (unread)
              const Icon(Icons.circle, size: 10, color: AppColors.primary),
          ],
        ),
      ),
    );
  }
}
