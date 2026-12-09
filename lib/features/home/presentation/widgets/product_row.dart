import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/section_header.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/widgets/product_card.dart';

/// Titled horizontal list of products for a FutureProvider.
class ProductRow extends ConsumerWidget {
  const ProductRow({
    super.key,
    required this.title,
    required this.provider,
    this.onSeeAll,
  });

  final String title;
  final FutureProvider<List<Product>> provider;
  final VoidCallback? onSeeAll;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(provider);
    // nothing to show (e.g. no best sellers yet): hide the whole section
    if (async.valueOrNull?.isEmpty ?? false) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionHeader(title: title, onSeeAll: onSeeAll),
        SizedBox(
          height: 230,
          child: async.when(
            loading: () => const Center(
                child: CircularProgressIndicator(color: AppColors.primary)),
            error: (e, _) => Center(
              child: TextButton(
                onPressed: () => ref.invalidate(provider),
                child: const Text('Could not load. Tap to retry'),
              ),
            ),
            data: (items) => items.isEmpty
                ? const Center(
                    child: Text('Nothing here yet',
                        style: TextStyle(color: AppColors.muted)))
                : ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: items.length,
                    separatorBuilder: (_, __) => const SizedBox(width: 12),
                    itemBuilder: (_, i) =>
                        SizedBox(width: 150, child: ProductCard(product: items[i])),
                  ),
          ),
        ),
      ],
    );
  }
}
