import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/features/support/presentation/providers/support_provider.dart';
import 'package:akhi_lifestyle/features/support/presentation/widgets/contact_button.dart';

class SupportScreen extends ConsumerWidget {
  const SupportScreen({super.key});

  String? _pick(String fromConfig, String? fromShop) =>
      fromConfig.isNotEmpty ? fromConfig : (fromShop == null || fromShop.isEmpty ? null : fromShop);

  String? _whatsapp(String? v) {
    if (v == null) return null;
    if (v.startsWith('http')) return v;
    var d = v.replaceAll(RegExp(r'[^0-9]'), '');
    if (d.startsWith('01')) d = '88$d';
    return d.isEmpty ? null : 'https://wa.me/$d';
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final social = ref.watch(shopSocialProvider).valueOrNull ?? const <String, String>{};
    final phone = _pick(AppConfig.supportPhone, social['phone']);
    return Scaffold(
      appBar: AppBar(title: const Text('Support')),
      body: ListView(padding: const EdgeInsets.all(24), children: [
        const SizedBox(height: 12),
        const CircleAvatar(
          radius: 52,
          backgroundColor: AppColors.primarySoft,
          child: Icon(Icons.support_agent_rounded, size: 60, color: AppColors.primary),
        ),
        const SizedBox(height: 16),
        const Text('Need Help?',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        const SizedBox(height: 4),
        const Text("We're here for you!",
            textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)),
        const SizedBox(height: 24),
        AppButton(
          label: 'Live Chat',
          icon: Icons.chat_bubble_outline_rounded,
          onPressed: () => context.push(Routes.supportChat),
        ),
        const SizedBox(height: 12),
        ContactButton(
          label: 'Chat on Messenger',
          icon: Icons.messenger_outline_rounded,
          color: const Color(0xFF1877F2),
          url: _pick(AppConfig.messengerUrl, social['messenger']),
        ),
        const SizedBox(height: 12),
        ContactButton(
          label: 'WhatsApp Us',
          icon: Icons.chat_rounded,
          color: const Color(0xFF25D366),
          url: _whatsapp(_pick(AppConfig.whatsappNumber, social['whatsapp'])),
        ),
        const SizedBox(height: 12),
        ContactButton(
          label: phone == null ? 'Call Us' : 'Call Us: $phone',
          icon: Icons.call_outlined,
          color: AppColors.primary,
          url: phone == null ? null : 'tel:$phone',
          outlined: true,
        ),
      ]),
    );
  }
}
