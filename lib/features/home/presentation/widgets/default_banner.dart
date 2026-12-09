import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Pink "Up to 50% OFF" hero shown when the shop has no banners yet.
class DefaultBanner extends StatelessWidget {
  const DefaultBanner({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(
                colors: [Color(0xFFFBC7DF), Color(0xFFF77AAE), Color(0xFFF2509A)]),
          ),
          child: Row(
            children: [
              const Expanded(child: _Copy()),
              Image.asset('assets/images/home_banner_model.png',
                  height: double.infinity, fit: BoxFit.cover),
            ],
          ),
        ),
      );
}

class _Copy extends StatelessWidget {
  const _Copy();

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(left: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Up to', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
            Text('50% OFF',
                style: GoogleFonts.poppins(
                    fontSize: 28, height: 1.1, fontWeight: FontWeight.w800,
                    color: const Color(0xFFE5156F))),
            Text('On Fashion',
                style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w700)),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                  color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
              child: const Text('Shop Now →',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w700, fontSize: 11)),
            ),
          ],
        ),
      );
}
