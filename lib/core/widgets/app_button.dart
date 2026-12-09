import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Primary (pink gradient), secondary (outlined pink) and neutral
/// (white with dark text, e.g. "Continue Shopping") buttons from the UI kit.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.loading = false,
    this.outlined = false,
    this.neutral = false,
    this.icon,
    this.expand = true,
    this.height = 48,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool loading;
  final bool outlined;
  final bool neutral;
  final IconData? icon;
  final bool expand;
  final double height;

  static const _gradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Color(0xFFE9317F), Color(0xFFDD2273)],
  );

  Color get _fg => neutral
      ? AppColors.ink
      : outlined
          ? AppColors.primary
          : Colors.white;

  Widget _content() => loading
      ? SizedBox(
          width: 20,
          height: 20,
          child: CircularProgressIndicator(strokeWidth: 2, color: _fg),
        )
      : Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(icon, size: 18, color: neutral ? AppColors.primary : null),
              const SizedBox(width: 8),
            ],
            Flexible(child: Text(label, overflow: TextOverflow.ellipsis)),
          ],
        );

  @override
  Widget build(BuildContext context) {
    final action = loading ? null : onPressed;
    final radius = BorderRadius.circular(12);
    final plain = outlined || neutral;
    final button = plain
        ? OutlinedButton(
            onPressed: action,
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: _fg,
              side: BorderSide(
                  color: neutral ? const Color(0xFFE6DAE4) : const Color(0xFFF58CB8)),
            ),
            child: _content(),
          )
        : ElevatedButton(
            onPressed: action,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.transparent,
              shadowColor: Colors.transparent,
              disabledBackgroundColor: Colors.transparent,
            ),
            child: _content(),
          );
    return SizedBox(
      width: expand ? double.infinity : null,
      height: height,
      child: plain
          ? button
          : Opacity(
              opacity: onPressed == null && !loading ? .45 : 1,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: _gradient,
                  borderRadius: radius,
                  boxShadow: const [
                    BoxShadow(
                        color: Color(0x40E62A78), blurRadius: 8, offset: Offset(0, 3)),
                  ],
                ),
                child: button,
              ),
            ),
    );
  }
}
