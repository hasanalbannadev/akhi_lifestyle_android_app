import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/widgets/product_card.dart';
import 'package:akhi_lifestyle/features/home/presentation/providers/home_providers.dart';

class OfferDetailScreen extends ConsumerWidget {
  const OfferDetailScreen({super.key, required this.slug});

  final String slug;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(offerDetailProvider(slug));
    return Scaffold(
      appBar: AppBar(title: Text(async.valueOrNull?.offer.title ?? 'Offer')),
      body: AsyncView(
        value: async,
        onRetry: () => ref.invalidate(offerDetailProvider(slug)),
        builder: (d) => CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: AspectRatio(
                aspectRatio: 2,
                child: AppImage(d.offer.bannerUrl, width: double.infinity),
              ),
            ),
            if (d.products.isEmpty)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyState(icon: Icons.inventory_2_outlined, title: 'No products in this offer'),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.all(16),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: .66,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => ProductCard(product: d.products[i]),
                    childCount: d.products.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
