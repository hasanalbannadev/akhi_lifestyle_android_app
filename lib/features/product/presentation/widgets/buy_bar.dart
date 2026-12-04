import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';

/// Sticky bottom bar: Add to Cart (outlined) + Buy Now.
class BuyBar extends StatelessWidget {
  const BuyBar({super.key, required this.enabled, required this.busy, required this.onAdd, required this.onBuy});

  final bool enabled;
  final bool busy;
  final VoidCallback onAdd;
  final VoidCallback onBuy;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: SafeArea(
          top: false,
          child: enabled
              ? Row(children: [
                  Expanded(
                    child: AppButton(
                        label: 'Add to Cart',
                        icon: Icons.shopping_bag_outlined,
                        outlined: true,
                        onPressed: busy ? null : onAdd),
                  ),
                  const SizedBox(width: 12),
                  Expanded(child: AppButton(label: 'Buy Now', loading: busy, onPressed: onBuy)),
                ])
              : const AppButton(label: 'Out of stock', onPressed: null),
        ),
      );
}
