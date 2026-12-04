import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/app_text_field.dart';
import 'package:akhi_lifestyle/features/orders/domain/entities/order.dart';
import 'package:akhi_lifestyle/features/orders/presentation/providers/orders_provider.dart';
import 'package:akhi_lifestyle/features/orders/presentation/widgets/order_body.dart';

/// Guests can track an order with its number + phone.
class TrackOrderScreen extends ConsumerStatefulWidget {
  const TrackOrderScreen({super.key});

  @override
  ConsumerState<TrackOrderScreen> createState() => _TrackState();
}

class _TrackState extends ConsumerState<TrackOrderScreen> {
  final _form = GlobalKey<FormState>();
  final _no = TextEditingController();
  final _phone = TextEditingController();
  Order? _order;
  bool _busy = false;

  @override
  void dispose() {
    _no.dispose();
    _phone.dispose();
    super.dispose();
  }

  Future<void> _track() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      final o = await ref
          .read(ordersRepositoryProvider)
          .track(_no.text.trim().replaceAll('#', ''), normalizePhone(_phone.text));
      if (mounted) setState(() => _order = o);
    } catch (e) {
      if (mounted) showError(context, e);
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Track Order')),
        body: ListView(padding: const EdgeInsets.all(16), children: [
          Form(
            key: _form,
            child: Column(children: [
              AppTextField(
                controller: _no,
                label: 'Order number',
                prefixIcon: Icons.receipt_long_outlined,
                validator: (v) => (v ?? '').trim().isEmpty ? 'Enter your order number' : null,
              ),
              const SizedBox(height: 12),
              AppTextField(
                controller: _phone,
                label: 'Phone number',
                hint: '01XXXXXXXXX',
                prefixIcon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
                validator: (v) => isValidBdPhone(v ?? '') ? null : 'Enter a valid phone number',
              ),
              const SizedBox(height: 16),
              AppButton(label: 'Track', loading: _busy, onPressed: _track),
            ]),
          ),
          if (_order != null) ...[const SizedBox(height: 24), OrderBody(_order!)],
        ]),
      );
}
