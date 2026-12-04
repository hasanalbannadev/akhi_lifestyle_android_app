import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_text_field.dart';
import 'package:akhi_lifestyle/features/payments/domain/entities/payments.dart';

String? validateSender(String? v) {
  final t = (v ?? '').trim();
  return t.length < 3 || t.length > 40 ? 'Enter the number you paid from' : null;
}

String? validateTrx(String? v) {
  final t = (v ?? '').trim();
  return t.length < 4 || t.length > 40 ? 'Enter a valid transaction ID' : null;
}

/// Account details + sender number / transaction id inputs for manual
/// (bKash, Nagad, bank...) payments. Must sit inside a [Form].
class ManualPayFields extends StatelessWidget {
  const ManualPayFields({
    super.key,
    required this.account,
    required this.sender,
    required this.trx,
  });

  final PayAccount? account;
  final TextEditingController sender;
  final TextEditingController trx;

  @override
  Widget build(BuildContext context) {
    final a = account;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (a != null) _AccountBox(a),
        const SizedBox(height: 12),
        AppTextField(
          controller: sender,
          label: 'Your sender number',
          hint: '01XXXXXXXXX',
          prefixIcon: Icons.phone_android_rounded,
          keyboardType: TextInputType.phone,
          validator: validateSender,
        ),
        const SizedBox(height: 12),
        AppTextField(
          controller: trx,
          label: 'Transaction ID',
          prefixIcon: Icons.receipt_long_outlined,
          validator: validateTrx,
          inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
        ),
      ],
    );
  }
}

class _AccountBox extends StatelessWidget {
  const _AccountBox(this.a);

  final PayAccount a;

  @override
  Widget build(BuildContext context) {
    final lines = <String>[
      if (a.accountNumber != null) 'Send money to: ${a.accountNumber}',
      if (a.accountName != null) 'Account name: ${a.accountName}',
      if (a.bankName != null) 'Bank: ${a.bankName}',
      if (a.branch != null) 'Branch: ${a.branch}',
      if (a.instructions != null) a.instructions!,
    ];
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.pinkBg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(a.title, style: const TextStyle(fontWeight: FontWeight.w800)),
          for (final l in lines)
            Padding(
              padding: const EdgeInsets.only(top: 3),
              child: Text(l, style: const TextStyle(fontSize: 13)),
            ),
        ],
      ),
    );
  }
}
