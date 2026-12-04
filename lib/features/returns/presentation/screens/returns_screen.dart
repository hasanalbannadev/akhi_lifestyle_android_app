import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/dialogs.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/features/returns/presentation/providers/returns_provider.dart';
import 'package:akhi_lifestyle/features/returns/presentation/widgets/return_card.dart';

class ReturnsScreen extends ConsumerWidget {
  const ReturnsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
        appBar: AppBar(title: const Text('Return & Refund')),
        body: AsyncView(
          value: ref.watch(returnsProvider),
          onRetry: () => ref.invalidate(returnsProvider),
          builder: (items) => RefreshIndicator(
            onRefresh: () async => ref.refresh(returnsProvider.future),
            child: ListView(padding: const EdgeInsets.all(16), children: [
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.pinkBg,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(children: [
                  const Icon(Icons.inventory_2_outlined, size: 48, color: AppColors.primary),
                  const SizedBox(height: 8),
                  const Text('Easy Return Policy',
                      style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  const Text('Hassle-free return within 7 days of delivery.',
                      textAlign: TextAlign.center, style: TextStyle(color: AppColors.muted)),
                  const SizedBox(height: 12),
                  AppButton(
                    label: 'Request Return',
                    onPressed: () => context.push(Routes.orders),
                  ),
                ]),
              ),
              const SizedBox(height: 16),
              for (final r in items)
                ReturnCard(
                  item: r,
                  onCancel: () async {
                    if (!await confirmDialog(context, title: 'Cancel this return request?')) return;
                    try {
                      await ref.read(returnsRepositoryProvider).cancel(r.id);
                      ref.invalidate(returnsProvider);
                    } catch (e) {
                      if (context.mounted) showError(context, e);
                    }
                  },
                ),
            ]),
          ),
        ),
      );
}
