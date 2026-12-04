import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';

class PriceTag extends StatelessWidget {
  const PriceTag({super.key, required this.price, this.compareAt, this.large = false});

  final double price;
  final double? compareAt;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final off = discountPercent(price, compareAt);
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 6,
      runSpacing: 2,
      children: [
        Text(taka(price),
            style: TextStyle(
              fontSize: large ? 22 : 15,
              fontWeight: FontWeight.w800,
              color: AppColors.primary,
            )),
        if (off > 0)
          Text(taka(compareAt),
              style: TextStyle(
                fontSize: large ? 14 : 12,
                color: AppColors.muted,
                decoration: TextDecoration.lineThrough,
              )),
        if (off > 0)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text('-$off%',
                style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary)),
          ),
      ],
    );
  }
}
