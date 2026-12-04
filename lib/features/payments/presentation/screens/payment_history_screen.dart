import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/constants/app_strings.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/core/widgets/status_chip.dart';
import 'package:akhi_lifestyle/features/payments/domain/entities/payments.dart';
import 'package:akhi_lifestyle/features/payments/presentation/providers/payments_provider.dart';

class PaymentHistoryScreen extends ConsumerWidget {
  const PaymentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final rows = ref.watch(paymentHistoryProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Payment History')),
      body: AsyncView<List<PaymentHistoryRow>>(
        value: rows,
        onRetry: () => ref.invalidate(paymentHistoryProvider),
        builder: (list) {
          if (list.isEmpty) {
            return const EmptyState(
              icon: Icons.account_balance_wallet_outlined,
              title: 'No payments yet',
              subtitle: 'Your payments will show up here.',
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              ref.invalidate(paymentHistoryProvider);
              await ref.read(paymentHistoryProvider.future);
            },
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: list.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (_, i) => _PaymentTile(list[i]),
            ),
          );
        },
      ),
    );
  }
}

class _PaymentTile extends StatelessWidget {
  const _PaymentTile(this.r);

  final PaymentHistoryRow r;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(AppStrings.payLabel(r.method, r.label),
                    style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
              StatusChip.status(r.status),
            ],
          ),
          const SizedBox(height: 6),
          Text('Order #${r.invoiceNo ?? r.orderNo}',
              style: const TextStyle(color: AppColors.muted)),
          if (r.trxId != null)
            Text('TrxID: ${r.trxId}',
                style: const TextStyle(color: AppColors.muted, fontSize: 12)),
          const SizedBox(height: 6),
          Row(
            children: [
              Text(taka(r.amount),
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, color: AppColors.primary)),
              const Spacer(),
              Text(formatDate(r.createdAt),
                  style: const TextStyle(color: AppColors.muted, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }
}
