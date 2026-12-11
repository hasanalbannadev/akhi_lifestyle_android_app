import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/web_link.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';

/// Banner whose container is exactly as tall as the picture: no blurred bars.
/// With [ratio] the box is fixed (hero 5:1); without it the box hugs the image.
class FitBanner extends StatelessWidget {
  const FitBanner({
    super.key,
    required this.image,
    this.link,
    this.button,
    this.badge,
    this.ratio,
    this.height,
    this.expand = false,
    this.margin = const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
  });

  final String? image;
  final String? link;
  final String? button;
  final String? badge;
  final double? ratio;
  final bool expand; // fill the parent box, whole picture visible
  final double? height; // fixed height: picture is fitted to it (sides may crop)
  final EdgeInsets margin;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => openWebLink(context, link),
        child: Container(
          margin: margin,
          decoration: BoxDecoration(
              color: AppColors.pinkBg, borderRadius: BorderRadius.circular(14)),
          clipBehavior: Clip.antiAlias,
          child: expand
              ? Stack(fit: StackFit.expand, children: [
                  AppImage(image, fit: BoxFit.contain),
                  ..._overlays(),
                ])
              : height != null
              ? SizedBox(
                  height: height,
                  child: Stack(fit: StackFit.expand, children: [
                    AppImage(image, fit: BoxFit.cover),
                    ..._overlays(),
                  ]),
                )
              : ratio == null
              ? Stack(children: [_image(natural: true), ..._overlays()])
              : AspectRatio(
                  aspectRatio: ratio!,
                  child: Stack(fit: StackFit.expand, children: [_image(natural: false), ..._overlays()]),
                ),
        ),
      );

  Widget _image({required bool natural}) => natural
      ? AppImage(image, fit: BoxFit.fitWidth, width: double.infinity)
      : AppImage(image, fit: BoxFit.cover);

  List<Widget> _overlays() => [
        if (badge != null) Positioned(left: 8, top: 8, child: _Pill(badge!)),
        if ((button ?? '').isNotEmpty)
          Positioned(right: 8, top: 0, bottom: 0, child: Center(child: _Pill(button!))),
      ];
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
