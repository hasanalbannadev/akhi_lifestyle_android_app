import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

class OnboardingData {
  const OnboardingData(this.icon, this.title, this.subtitle);

  final IconData icon;
  final String title;
  final String subtitle;
}

const kOnboardingPages = <OnboardingData>[
  OnboardingData(Icons.checkroom_rounded, 'Trendy Fashion\nJust for You',
      'Discover the latest fashion\nat the best price.'),
  OnboardingData(Icons.local_shipping_rounded, 'Fast & Safe\nDelivery',
      'Cash on delivery or pay online.\nTrack every order easily.'),
  OnboardingData(Icons.favorite_rounded, 'Shop Smart\nLive Stylish',
      'Save your favourites and get\nupdates on your orders.'),
];

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.data});

  final OnboardingData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          flex: 6,
          child: Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(0, 0, 0, 16),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.pinkBg, Colors.white],
              ),
            ),
            child: Center(
              child: Container(
                width: 190,
                height: 190,
                decoration: const BoxDecoration(
                  gradient: AppColors.gradient,
                  shape: BoxShape.circle,
                ),
                child: Icon(data.icon, size: 96, color: Colors.white),
              ),
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                Text(data.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.w800,
                        color: AppColors.primaryDark)),
                const SizedBox(height: 10),
                Text(data.subtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppColors.muted, height: 1.4)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
