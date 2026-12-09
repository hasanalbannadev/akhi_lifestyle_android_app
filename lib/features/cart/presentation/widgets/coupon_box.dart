import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/network/api_exception.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/features/cart/presentation/widgets/apply_pill.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/app_text_field.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/coupon_provider.dart';

/// Coupon input. Validates against the backend; keeps the code in [couponCodeProvider].
class CouponBox extends ConsumerStatefulWidget {
  const CouponBox(
      {super.key, required this.subtotal, this.title = 'Use Coupon Code', this.compact = false});

  final double subtotal;
  final String title;
  final bool compact; // cart style: one row, field opens on Apply

  @override
  ConsumerState<CouponBox> createState() => _CouponBoxState();
}

class _CouponBoxState extends ConsumerState<CouponBox> {
  final _ctrl = TextEditingController();
  String? _error;
  bool _busy = false;
  bool _open = false;

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Future<void> _apply() async {
    final code = _ctrl.text.trim();
    if (code.isEmpty) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final r = await ref.read(cartRepositoryProvider).validateCoupon(code, widget.subtotal);
      ref.read(couponCodeProvider.notifier).state = r.code;
      _ctrl.clear();
    } catch (e) {
      _error = errorText(e);
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final applied = ref.watch(couponCodeProvider);
    if (widget.compact && !_open && applied == null) {
      return Container(
        padding: const EdgeInsets.fromLTRB(14, 10, 10, 10),
        decoration: BoxDecoration(
            color: AppColors.pinkBg, borderRadius: BorderRadius.circular(12)),
        child: Row(children: [
          Expanded(
              child: Text(widget.title,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13))),
          ApplyPill(onTap: () => setState(() => _open = true)),
        ]),
      );
    }
    return Container(
      padding: EdgeInsets.all(widget.compact ? 12 : 0),
      decoration: BoxDecoration(
        color: widget.compact ? AppColors.pinkBg : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title,
              style: widget.compact
                  ? const TextStyle(fontWeight: FontWeight.w600)
                  : GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          if (applied != null)
            Chip(
              avatar: const Icon(Icons.local_offer, size: 16, color: AppColors.success),
              label: Text('$applied applied'),
              onDeleted: () => ref.read(couponCodeProvider.notifier).state = null,
            )
          else
            Row(children: [
              Expanded(child: AppTextField(controller: _ctrl, hint: 'Enter code')),
              const SizedBox(width: 8),
              ApplyPill(onTap: _apply, busy: _busy, height: 44),
            ]),
          if (_error != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(_error!, style: const TextStyle(color: AppColors.danger, fontSize: 12)),
            ),
          if (widget.subtotal > 0 && applied == null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text('Cart total ${taka(widget.subtotal)}',
                  style: const TextStyle(fontSize: 11, color: AppColors.muted)),
            ),
        ],
      ),
    );
  }
}
