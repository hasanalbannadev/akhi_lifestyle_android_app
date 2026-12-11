import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/utils/web_link.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/promo_popup.dart';

class PromoPopupDialog extends StatelessWidget {
  const PromoPopupDialog({super.key, required this.popup});

  final PromoPopup popup;

  void _open(BuildContext context) {
    final link = popup.link;
    Navigator.of(context).pop();
    openWebLink(context, link);
  }

  @override
  Widget build(BuildContext context) {
    final p = popup;
    return Dialog(
      insetPadding: const EdgeInsets.all(24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Stack(children: [
            if ((p.image ?? '').isNotEmpty)
              AppImage(p.image, fit: BoxFit.fitWidth, width: double.infinity),
            Positioned(
              right: 4,
              top: 4,
              child: IconButton(
                style: IconButton.styleFrom(backgroundColor: Colors.white70),
                icon: const Icon(Icons.close_rounded),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          ]),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              if ((p.title ?? '').isNotEmpty)
                Text(p.title!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
              if ((p.text ?? '').isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(p.text!, textAlign: TextAlign.center, style: const TextStyle(color: AppColors.muted)),
              ],
              if (p.hasCode) ...[
                const SizedBox(height: 12),
                _CodeChip(code: p.code!, label: p.label),
              ],
              if ((p.buttonText ?? '').isNotEmpty) ...[
                const SizedBox(height: 14),
                AppButton(label: p.buttonText!, onPressed: () => _open(context)),
              ],
            ]),
          ),
        ]),
      ),
    );
  }
}

class _CodeChip extends StatelessWidget {
  const _CodeChip({required this.code, required this.label});

  final String code;
  final String label;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: () {
          Clipboard.setData(ClipboardData(text: code));
          showSnack(context, 'Code $code copied');
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: AppColors.pinkBg,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: AppColors.primary),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(code, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
            if (label.isNotEmpty) Text('  •  $label'),
            const SizedBox(width: 8),
            const Icon(Icons.copy_rounded, size: 16, color: AppColors.primary),
          ]),
        ),
      );
}
