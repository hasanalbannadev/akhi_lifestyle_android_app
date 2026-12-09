import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/web_link.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';

/// Banner like the website's FitBanner: the whole picture is shown (never cropped)
/// and the empty sides are filled with a blurred copy of the same picture.
class FitBanner extends StatelessWidget {
  const FitBanner({
    super.key,
    required this.image,
    this.link,
    this.button,
    this.badge,
    this.ratio = 5 / 1.4,
    this.margin = const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
  });

  final String? image;
  final String? link;
  final String? button;
  final String? badge;
  final double ratio;
  final EdgeInsets margin;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => openWebLink(context, link),
        child: Container(
          margin: margin,
          decoration: BoxDecoration(
              color: AppColors.pinkBg, borderRadius: BorderRadius.circular(14)),
          clipBehavior: Clip.antiAlias,
          child: AspectRatio(
            aspectRatio: ratio,
            child: Stack(fit: StackFit.expand, children: [
              ImageFiltered(
                imageFilter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                child: Transform.scale(scale: 1.15, child: Opacity(opacity: .9, child: AppImage(image))),
              ),
              AppImage(image, fit: BoxFit.contain),
              if (badge != null) Positioned(left: 8, top: 8, child: _Pill(badge!)),
              if ((button ?? '').isNotEmpty)
                Positioned(right: 8, top: 0, bottom: 0, child: Center(child: _Pill(button!))),
            ]),
          ),
        ),
      );
}

class _Pill extends StatelessWidget {
  const _Pill(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Container(
        constraints: const BoxConstraints(maxWidth: 140),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
        child: Text(text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700)),
      );
}
