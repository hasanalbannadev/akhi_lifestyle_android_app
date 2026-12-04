import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/app_text_field.dart';
import 'package:akhi_lifestyle/features/orders/presentation/providers/orders_provider.dart';
import 'package:akhi_lifestyle/features/returns/presentation/providers/returns_provider.dart';

class ReturnRequestScreen extends ConsumerStatefulWidget {
  const ReturnRequestScreen({super.key, required this.orderNo});

  final String orderNo;

  @override
  ConsumerState<ReturnRequestScreen> createState() => _ReturnRequestState();
}

class _ReturnRequestState extends ConsumerState<ReturnRequestScreen> {
  final _form = GlobalKey<FormState>();
  final _reason = TextEditingController();
  final _bkash = TextEditingController();
  bool _busy = false;

  @override
  void dispose() {
    _reason.dispose();
    _bkash.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await ref.read(returnsRepositoryProvider).request(
          widget.orderNo, _reason.text.trim(), normalizePhone(_bkash.text));
      ref.invalidate(returnsProvider);
      ref.refreshOrder(widget.orderNo);
      if (!mounted) return;
      showSnack(context, 'Return request sent');
      context.go(Routes.returns);
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        showError(context, e);
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Request Return')),
        body: Form(
          key: _form,
          child: ListView(padding: const EdgeInsets.all(16), children: [
            Text('Order #${widget.orderNo}', style: const TextStyle(fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            AppTextField(
              controller: _reason,
              label: 'Reason for return',
              maxLines: 4,
              maxLength: 500,
              validator: (v) => (v ?? '').trim().length < 5 ? 'Please write at least 5 characters' : null,
            ),
            const SizedBox(height: 12),
            AppTextField(
              controller: _bkash,
              label: 'bKash number for refund',
              hint: '01XXXXXXXXX',
              prefixIcon: Icons.phone_android_rounded,
              keyboardType: TextInputType.phone,
              validator: (v) => isValidBdPhone(v ?? '') ? null : 'Enter a valid bKash number',
            ),
            const SizedBox(height: 20),
            AppButton(label: 'Request Return', loading: _busy, onPressed: _submit),
          ]),
        ),
      );
}
