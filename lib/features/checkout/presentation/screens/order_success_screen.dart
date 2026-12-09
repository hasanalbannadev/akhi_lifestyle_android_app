import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/widgets/success_badge.dart';

class OrderSuccessScreen extends StatelessWidget {
  const OrderSuccessScreen({super.key, required this.orderNo});

  final String orderNo;

  @override
  Widget build(BuildContext context) => Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SuccessBadge(),
                const SizedBox(height: 8),
                const Text('Order Placed Successfully!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text('Order No: #$orderNo', style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15)),
                const SizedBox(height: 12),
                const Text('Thank you for shopping with us.\nWe\'ll notify you soon.',
                    textAlign: TextAlign.center, style: TextStyle(color: AppColors.ink, fontSize: 13.5)),
                const SizedBox(height: 28),
                AppButton(
                  label: 'Track Order',
                  onPressed: () => context.go(Routes.orderPath(orderNo)),
                ),
                const SizedBox(height: 12),
                AppButton(
                  label: 'Continue Shopping',
                  neutral: true,
                  onPressed: () => context.go(Routes.home),
                ),
              ],
            ),
          ),
        ),
      );
}
