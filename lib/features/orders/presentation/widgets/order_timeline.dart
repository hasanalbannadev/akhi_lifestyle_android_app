import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/constants/app_strings.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Order progress. [compact] = 4 dots in a row (list cards), else vertical.
class OrderTimeline extends StatelessWidget {
  const OrderTimeline({super.key, required this.status, this.compact = false});

  final String status;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final steps = compact
        ? const ['confirmed', 'processing', 'shipped', 'delivered']
        : AppStrings.orderSteps;
    // "pending" = placed but nothing confirmed yet -> compact row shows none done.
    final idx = steps.indexOf(status);
    return compact ? _row(steps, idx) : _column(steps, idx < 0 ? 0 : idx);
  }

  Widget _dot(bool done) => Container(
        width: 18,
        height: 18,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: done ? AppColors.primary : const Color(0xFFB9B0BE),
          border: Border.all(color: done ? AppColors.primary : const Color(0xFFB9B0BE), width: 2),
        ),
        child: done ? const Icon(Icons.check, size: 11, color: Colors.white) : null,
      );

  Widget _row(List<String> steps, int idx) => Row(children: [
        for (var i = 0; i < steps.length; i++) ...[
          Column(children: [
            _dot(i <= idx),
            const SizedBox(height: 4),
            Text(AppStrings.orderStepLabel[steps[i]] ?? '',
                style: const TextStyle(fontSize: 9.5, color: AppColors.ink)),
          ]),
          if (i < steps.length - 1)
            Expanded(
              child: Container(
                height: 2,
                margin: const EdgeInsets.only(bottom: 14),
                color: i < idx ? AppColors.primary : AppColors.line,
              ),
            ),
        ],
      ]);

  Widget _column(List<String> steps, int idx) => Column(children: [
        for (var i = 0; i < steps.length; i++)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _dot(i <= idx),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(AppStrings.orderStepLabel[steps[i]] ?? '',
                      style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: i <= idx ? AppColors.ink : AppColors.muted)),
                  Text(AppStrings.orderStepDesc[steps[i]] ?? '',
                      style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                ]),
              ),
            ]),
          ),
      ]);
}
