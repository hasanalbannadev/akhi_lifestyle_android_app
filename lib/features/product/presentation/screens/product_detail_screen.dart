import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/gallery_images.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/price_tag.dart';
import 'package:akhi_lifestyle/core/widgets/star_rating.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/buy_bar.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/color_selector.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/delivery_row.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/return_policy_tile.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/product_gallery.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/related_products.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/reviews_section.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  const ProductDetailScreen({super.key, required this.slug});

  final String slug;

  @override
  ConsumerState<ProductDetailScreen> createState() => _ProductDetailState();
}

class _ProductDetailState extends ConsumerState<ProductDetailScreen> {
  int? _colorId;
  bool _busy = false;

  int? _effectiveColor(Product p) {
    if (p.colors.isEmpty) return null;
    if (_colorId != null) return _colorId;
    for (final c in p.colors) {
      if (c.stock > 0) return c.id;
    }
    return p.colors.first.id;
  }

  Future<bool> _add(Product p) async {
    setState(() => _busy = true);
    try {
      await ref.read(cartProvider.notifier).add(p.id, colorId: _effectiveColor(p));
      return true;
    } catch (e) {
      if (mounted) showError(context, e);
      return false;
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(productProvider(widget.slug));
    return Scaffold(
      body: SafeArea(
        bottom: false, // keep clock / battery / network icons visible above the gallery
        child: AsyncView(
        value: async,
        onRetry: () => ref.invalidate(productProvider(widget.slug)),
        builder: (p) {
          final cid = _effectiveColor(p);
          final images = galleryImages(p, cid);
          final reviews = ref.watch(productReviewsProvider(widget.slug)).valueOrNull;
          return Column(children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  ProductGallery(key: ValueKey(cid), product: p, images: images),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(p.name,
                            style: GoogleFonts.poppins(fontSize: 17, height: 1.3, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 6),
                        PriceTag(price: p.price, compareAt: p.compareAtPrice, large: true),
                        if (reviews != null && reviews.count > 0) ...[
                          const SizedBox(height: 6),
                          Row(children: [
                            StarRating(reviews.average ?? 0),
                            const SizedBox(width: 6),
                            Text('${(reviews.average ?? 0).toStringAsFixed(1)} (${reviews.count} reviews)',
                                style: const TextStyle(color: AppColors.muted, fontSize: 12)),
                          ]),
                        ],
                        const SizedBox(height: 12),
                        const DeliveryRow(),
                        if (p.colors.isNotEmpty) ...[
                          const SizedBox(height: 14),
                          ColorSelector(
                              colors: p.colors,
                              selectedId: cid,
                              onSelect: (c) => setState(() => _colorId = c.id)),
                        ],
                        if ((p.description ?? '').trim().isNotEmpty) ...[
                          const SizedBox(height: 16),
                          const Text('Description',
                              style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                          const SizedBox(height: 6),
                          Text(p.description!.replaceAll(RegExp(r'<[^>]*>'), ' ').trim()),
                        ],
                        const SizedBox(height: 8),
                        const ReturnPolicyTile(),
                        const SizedBox(height: 8),
                        ReviewsSection(slug: p.slug, name: p.name),
                      ],
                    ),
                  ),
                  RelatedProducts(slug: widget.slug),
                ],
              ),
            ),
            BuyBar(
              enabled: p.inStock,
              busy: _busy,
              onAdd: () async {
                if (await _add(p) && mounted) showSnack(context, 'Added to cart');
              },
              onBuy: () async {
                if (await _add(p) && mounted) context.push(Routes.checkout);
              },
            ),
          ]);
        },
      ),
      ),
    );
  }
}
