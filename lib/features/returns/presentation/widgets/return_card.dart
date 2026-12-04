import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/constants/app_strings.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/status_chip.dart';
import 'package:akhi_lifestyle/features/returns/domain/entities/return_request.dart';

class ReturnCard extends StatelessWidget {
  const ReturnCard({super.key, required this.item, required this.onCancel});

  final ReturnRequest item;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    final r = item;
    final step = AppStrings.returnSteps.indexOf(r.status);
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
            child: Text('Order #${r.displayNo}',
                style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
          StatusChip.status(r.status),
        ]),
        Text(formatDate(r.createdAt), style: const TextStyle(color: AppColors.muted, fontSize: 12)),
        const SizedBox(height: 8),
        Text(r.reason),
        if (r.adminNote != null && r.adminNote!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text('Shop note: ${r.adminNote}',
                style: const TextStyle(color: AppColors.muted, fontSize: 13)),
          ),
        if (step >= 0) ...[
          const SizedBox(height: 12),
          Row(children: [
            for (var i = 0; i < AppStrings.returnSteps.length; i++)
              Expanded(
                child: Column(children: [
                  Container(
                    height: 4,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    color: i <= step ? AppColors.primary : AppColors.line,
                  ),
                  const SizedBox(height: 4),
                  Text(AppStrings.returnStatus[AppStrings.returnSteps[i]] ?? '',
                      textAlign: TextAlign.center,
                      style: const TextStyle(fontSize: 9, color: AppColors.muted)),
                ]),
              ),
          ]),
        ],
        if (r.status == 'refunded')
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
                'Refunded ${taka(r.refundAmount)} to ${r.refundBkash ?? 'bKash'}'
                '${r.refundTrx == null ? '' : ' · TrxID ${r.refundTrx}'}',
                style: const TextStyle(color: AppColors.success, fontWeight: FontWeight.w600)),
          ),
        if (r.canCancel)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(onPressed: onCancel, child: const Text('Cancel request')),
          ),
      ]),
    );
  }
}
