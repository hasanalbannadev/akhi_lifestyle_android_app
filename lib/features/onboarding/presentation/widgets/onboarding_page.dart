import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

class OnboardingData {
  const OnboardingData(this.title, this.subtitle, {this.image, this.icon});

  final String title;
  final String subtitle;
  final String? image;
  final IconData? icon;
}

const kOnboardingPages = <OnboardingData>[
  OnboardingData('Trendy Fashion\nJust for You',
      'Discover the latest fashion\nat the best price.',
      image: 'assets/images/onboarding_1.png'),
  OnboardingData('Fast & Safe\nDelivery',
      'Cash on delivery or pay online.\nTrack every order easily.',
      icon: Icons.local_shipping_rounded),
  OnboardingData('Secure\nPayment',
      'bKash, Nagad, SSLCommerz or\ncash on delivery - you choose.',
      icon: Icons.verified_user_rounded),
  OnboardingData('Shop Smart\nLive Stylish',
      'Save your favourites and get\nupdates on your orders.',
      icon: Icons.favorite_rounded),
];

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key, required this.data});

  final OnboardingData data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(flex: 11, child: _Hero(data: data)),
        Expanded(
          flex: 6,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                const SizedBox(height: 14),
                Text(data.title,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                        fontSize: 25,
                        height: 1.2,
                        fontWeight: FontWeight.w700,
                        color: AppColors.onboardTitle)),
                const SizedBox(height: 10),
                Text(data.subtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                        fontSize: 14, color: AppColors.ink, height: 1.45)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({required this.data});

  final OnboardingData data;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: AppColors.pinkBg,
      child: data.image != null
          ? Image.asset(data.image!, fit: BoxFit.cover, alignment: Alignment.topCenter)
          : Center(
              child: Container(
                width: 190,
                height: 190,
                decoration: const BoxDecoration(
                    gradient: AppColors.gradient, shape: BoxShape.circle),
                child: Icon(data.icon, size: 96, color: Colors.white),
              ),
            ),
    );
  }
}
