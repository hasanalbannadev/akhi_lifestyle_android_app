import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_logo.dart';

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    void go(String path) {
      Navigator.pop(context);
      context.push(path);
    }

    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: AppLogo(size: 64)),
            ),
            const Divider(),
            _item(Icons.storefront_outlined, 'Shop', () => go(Routes.shopPath(title: 'All Products'))),
            _item(Icons.local_offer_outlined, 'Offers', () => go(Routes.offers)),
            _item(Icons.local_shipping_outlined, 'Track Order', () => go(Routes.track)),
            _item(Icons.notifications_outlined, 'Notifications', () => go(Routes.notifications)),
            _item(Icons.star_outline_rounded, 'My Reviews', () => go(Routes.myReviews)),
            _item(Icons.assignment_return_outlined, 'Returns & Refunds', () => go(Routes.returns)),
            _item(Icons.headset_mic_outlined, 'Support', () => go(Routes.support)),
          ],
        ),
      ),
    );
  }

  Widget _item(IconData icon, String label, VoidCallback onTap) => ListTile(
        leading: Icon(icon, color: AppColors.primary),
        title: Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.chevron_right, color: AppColors.muted),
        onTap: onTap,
      );
}
