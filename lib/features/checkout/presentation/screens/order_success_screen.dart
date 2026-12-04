import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';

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
                const CircleAvatar(
                  radius: 48,
                  backgroundColor: AppColors.primary,
                  child: Icon(Icons.check_rounded, color: Colors.white, size: 56),
                ),
                const SizedBox(height: 20),
                const Text('Order Placed Successfully!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                const SizedBox(height: 8),
                Text('Order No: #$orderNo', style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                const Text('Thank you for shopping with us.\nWe\'ll notify you soon.',
                    textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)),
                const SizedBox(height: 28),
                AppButton(
                  label: 'Track Order',
                  onPressed: () => context.go(Routes.orderPath(orderNo)),
                ),
                const SizedBox(height: 12),
                AppButton(
                  label: 'Continue Shopping',
                  outlined: true,
                  onPressed: () => context.go(Routes.home),
                ),
              ],
            ),
          ),
        ),
      );
}
