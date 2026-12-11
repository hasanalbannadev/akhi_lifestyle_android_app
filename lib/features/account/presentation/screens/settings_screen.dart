import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/dialogs.dart';
import 'package:akhi_lifestyle/features/account/presentation/widgets/profile_menu_tile.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  static const _key = 'notif_enabled';

  @override
  Widget build(BuildContext context) {
    final prefs = ref.watch(sharedPrefsProvider);
    final on = prefs.getBool(_key) ?? true;
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            value: on,
            activeColor: AppColors.primary,
            secondary: const Icon(Icons.notifications_active_rounded,
                color: AppColors.primary),
            title: const Text('Order notifications',
                style: TextStyle(fontWeight: FontWeight.w600)),
            subtitle: const Text('Get alerts when your order status changes'),
            onChanged: (v) async {
              await prefs.setBool(_key, v);
              if (mounted) setState(() {});
            },
          ),
          const Divider(),
          ProfileMenuTile(
              icon: Icons.assignment_return_rounded,
              label: 'Return & Refund Policy',
              onTap: () => context.push(Routes.returnPolicy)),
          ProfileMenuTile(
              icon: Icons.privacy_tip_rounded,
              label: 'Privacy Policy',
              onTap: () => context.push(Routes.privacy)),
          ProfileMenuTile(
              icon: Icons.gavel_rounded,
              label: 'Terms & Conditions',
              onTap: () => context.push(Routes.terms)),
          ProfileMenuTile(
              icon: Icons.info_outline_rounded,
              label: 'About Us',
              onTap: () => context.push(Routes.about)),
          ProfileMenuTile(
              icon: Icons.call_rounded,
              label: 'Contact Us',
              onTap: () => context.push(Routes.contact)),
          const Divider(),
          ProfileMenuTile(
            icon: Icons.logout_rounded,
            label: 'Logout',
            onTap: () async {
              final ok = await confirmDialog(context, title: 'Logout?');
              if (!ok) return;
              await ref.read(authProvider.notifier).logout();
              if (context.mounted) context.pop();
            },
          ),
          const Padding(
            padding: EdgeInsets.all(24),
            child: Center(
              child: Text('${AppConfig.shopName} · v1.0.0',
                  style: TextStyle(color: AppColors.muted, fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }
}
