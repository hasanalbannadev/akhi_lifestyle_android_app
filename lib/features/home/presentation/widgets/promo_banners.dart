import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/web_link.dart';
import 'package:akhi_lifestyle/features/home/presentation/providers/home_providers.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/fit_banner.dart';

/// Admin "Promo" banners (below the product rows) and live offer banners,
/// exactly like the website home page. Hidden when there are none.
class PromoBanners extends ConsumerWidget {
  const PromoBanners({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final promos = ref.watch(bannersProvider('promo')).valueOrNull ?? const [];
    final offers = ref.watch(offersProvider).valueOrNull ?? const [];
    return Column(children: [
      for (final b in promos)
        (b.imageUrl ?? '').isNotEmpty
            ? FitBanner(image: b.imageUrl, link: b.linkUrl ?? '/shop', button: b.buttonText)
            : _TextPromo(
                title: b.title ?? '',
                subtitle: b.subtitle,
                button: b.buttonText ?? 'Shop now',
                onTap: () => openWebLink(context, b.linkUrl ?? '/shop')),
      for (final o in offers)
        FitBanner(
          image: o.bannerUrl,
          link: (o.linkUrl ?? '').isNotEmpty ? o.linkUrl : '/offers/${o.slug}',
          button: o.buttonText,
          badge: '${o.percent.toStringAsFixed(o.percent % 1 == 0 ? 0 : 1)}% OFF',
        ),
    ]);
  }
}

class _TextPromo extends StatelessWidget {
  const _TextPromo({required this.title, this.subtitle, required this.button, required this.onTap});

  final String title;
  final String? subtitle;
  final String button;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            gradient: const LinearGradient(colors: [Color(0xFFFBC7DF), AppColors.pinkBg]),
          ),
          child: Row(children: [
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                if ((subtitle ?? '').isNotEmpty)
                  Text(subtitle!,
                      style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w700)),
              ]),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
              child: Text(button,
                  style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)),
            ),
          ]),
        ),
      );
}
