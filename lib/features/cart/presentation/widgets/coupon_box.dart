import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/network/api_exception.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/app_text_field.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/coupon_provider.dart';

/// Coupon input. Validates against the backend; keeps the code in [couponCodeProvider].
class CouponBox extends ConsumerStatefulWidget {
  const CouponBox({super.key, required this.subtotal, this.title = 'Use Coupon Code'});

  final double subtotal;
  final String title;

  @override
  ConsumerState<CouponBox> createState() => _CouponBoxState();
}

class _CouponBoxState extends ConsumerState<CouponBox> {
  final _ctrl = TextEditingController();
  String? _error;
  bool _busy = false;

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
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.title, style: const TextStyle(fontWeight: FontWeight.w700)),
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
              SizedBox(
                height: 48,
                child: ElevatedButton(
                  onPressed: _busy ? null : _apply,
                  child: _busy
                      ? const SizedBox(
                          width: 16, height: 16,
                          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                      : const Text('Apply'),
                ),
              ),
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
