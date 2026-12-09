import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Same three rules the website shows in the product "Return policy" tab.
class ReturnPolicyTile extends StatelessWidget {
  const ReturnPolicyTile({super.key});

  static const rules = [
    'If the product has a problem after delivery, request a return from your account.',
    'The product must be unused and in its original packaging.',
    'Once the return is approved, the refund process starts.',
  ];

  @override
  Widget build(BuildContext context) => Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.zero,
          childrenPadding: const EdgeInsets.only(bottom: 8),
          iconColor: AppColors.primary,
          title: const Text('Return Policy', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
          children: [
            for (final r in rules)
              Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('•  '),
                  Expanded(child: Text(r)),
                ]),
              ),
          ],
        ),
      );
}
