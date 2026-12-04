import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';

/// Big rounded contact button. Opens [url] externally; shows a note when empty.
class ContactButton extends StatelessWidget {
  const ContactButton({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.url,
    this.outlined = false,
  });

  final String label;
  final IconData icon;
  final Color color;
  final String? url;
  final bool outlined;

  Future<void> _open(BuildContext context) async {
    final u = url;
    if (u == null || u.isEmpty) {
      showSnack(context, 'Not available right now', error: true);
      return;
    }
    final ok = await launchUrl(Uri.parse(u), mode: LaunchMode.externalApplication);
    if (!ok && context.mounted) showSnack(context, 'Could not open', error: true);
  }

  @override
  Widget build(BuildContext context) {
    final child = Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, size: 20),
      const SizedBox(width: 8),
      Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
    ]);
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: outlined
          ? OutlinedButton(
              onPressed: () => _open(context),
              style: OutlinedButton.styleFrom(foregroundColor: color, side: BorderSide(color: color)),
              child: child)
          : ElevatedButton(
              onPressed: () => _open(context),
              style: ElevatedButton.styleFrom(backgroundColor: color),
              child: child),
    );
  }
}
