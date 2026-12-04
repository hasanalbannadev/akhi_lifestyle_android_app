import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';

/// Shown to guests on screens that need an account.
class GuestLoginCard extends StatelessWidget {
  const GuestLoginCard({super.key, required this.onLogin, this.message});

  final VoidCallback onLogin;
  final String? message;

  @override
  Widget build(BuildContext context) => Container(
        margin: const EdgeInsets.all(16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.blush,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.line),
        ),
        child: Column(
          children: [
            const Icon(Icons.account_circle_rounded,
                size: 56, color: AppColors.primary),
            const SizedBox(height: 10),
            const Text('Welcome to Akhi Lifestyle',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800)),
            const SizedBox(height: 4),
            Text(message ?? 'Login to see your orders, wishlist and more.',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppColors.muted)),
            const SizedBox(height: 14),
            AppButton(label: 'Login / Sign up', onPressed: onLogin),
          ],
        ),
      );
}
