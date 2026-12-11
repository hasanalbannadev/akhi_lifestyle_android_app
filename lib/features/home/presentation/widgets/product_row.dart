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
        async.when(
          loading: () => const SizedBox(
              height: 200,
              child: Center(child: CircularProgressIndicator(color: AppColors.primary))),
          error: (e, _) => SizedBox(
            height: 120,
            child: Center(
              child: TextButton(
                onPressed: () => ref.invalidate(provider),
                child: const Text('Could not load. Tap to retry'),
              ),
            ),
          ),
          // 2 per row, every product the API returns; the page scrolls down
          data: (items) => GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: items.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: .66,
            ),
            itemBuilder: (_, i) => ProductCard(product: items[i]),
          ),
        ),
      ],
    );
  }
}
