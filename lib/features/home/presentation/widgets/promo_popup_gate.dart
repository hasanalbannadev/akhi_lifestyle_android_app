import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/features/home/presentation/providers/home_providers.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/promo_popup_dialog.dart';

/// Wraps the home page and shows the live promo pop-up once per app session,
/// after the delay the shop configured (like the website).
class PromoPopupGate extends ConsumerStatefulWidget {
  const PromoPopupGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<PromoPopupGate> createState() => _GateState();
}

class _GateState extends ConsumerState<PromoPopupGate> {
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    if (!ref.read(promoShownProvider)) _load();
  }

  Future<void> _load() async {
    final p = await ref.read(promoPopupProvider.future);
    if (p == null || !mounted) return;
    _timer = Timer(Duration(seconds: p.seconds.clamp(1, 30)), () {
      if (!mounted || ref.read(promoShownProvider)) return;
      ref.read(promoShownProvider.notifier).state = true;
      showDialog<void>(context: context, builder: (_) => PromoPopupDialog(popup: p));
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
