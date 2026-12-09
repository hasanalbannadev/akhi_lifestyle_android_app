import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/widgets/pay_logos.dart';
import 'package:akhi_lifestyle/features/payments/domain/entities/payments.dart';
import 'package:akhi_lifestyle/features/payments/presentation/widgets/manual_pay_fields.dart';

/// Payment method list. Manual accounts expand into account info + inputs.
class PaymentSection extends StatelessWidget {
  const PaymentSection({
    super.key,
    required this.options,
    required this.selected,
    required this.onSelect,
    required this.sender,
    required this.trx,
  });

  final PaymentOptions options;
  final String selected;
  final ValueChanged<String> onSelect;
  final TextEditingController sender;
  final TextEditingController trx;

  Widget _tile(String key, String title, {Widget? trailing}) => RadioListTile<String>(
        value: key,
        groupValue: selected,
        onChanged: (v) => onSelect(v!),
        dense: true,
        contentPadding: EdgeInsets.zero,
        activeColor: AppColors.primary,
        title: Text(title, style: const TextStyle(fontSize: 13.5)),
        secondary: trailing,
      );

  @override
  Widget build(BuildContext context) {
    final account = options.accountFor(selected);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (options.codEnabled) _tile('cod', 'Cash on Delivery'),
        if (options.sslEnabled)
          _tile('sslcommerz', 'SSLCommerz', trailing: const PayLogo('sslcommerz')),
        for (final m in options.methods)
          _tile(m.key, m.title, trailing: PayLogo('${m.key} ${m.title}')),
        if (account != null) ManualPayFields(account: account, sender: sender, trx: trx),
      ],
    );
  }
}
