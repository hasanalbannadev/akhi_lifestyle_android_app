import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// One tappable contact row (phone / email / address / Messenger).
class ContactCard extends StatelessWidget {
  const ContactCard({super.key, required this.icon, required this.label, required this.value, this.uri});

  final IconData icon;
  final String label;
  final String value;
  final String? uri;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: uri == null ? null : () => launchUrl(Uri.parse(uri!), mode: LaunchMode.externalApplication),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: AppColors.line),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(children: [
              CircleAvatar(
                  radius: 22,
                  backgroundColor: AppColors.blush,
                  child: Icon(icon, color: AppColors.primary)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(label, style: const TextStyle(color: AppColors.muted, fontSize: 13)),
                  Text(value, style: const TextStyle(fontWeight: FontWeight.w700)),
                ]),
              ),
            ]),
          ),
        ),
      );
}
