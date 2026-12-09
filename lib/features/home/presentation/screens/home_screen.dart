import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';
import 'package:akhi_lifestyle/features/home/presentation/providers/home_providers.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/banner_slider.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/category_circles.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/home_app_bar.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/home_drawer.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/home_search_bar.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/product_row.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/promo_banners.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/promo_popup_gate.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  Future<void> _refresh(WidgetRef ref) async {
    ref.invalidate(bannersProvider('hero'));
    ref.invalidate(categoriesProvider);
    ref.invalidate(bestSellersProvider);
    ref.invalidate(newArrivalsProvider);
    ref.invalidate(bannersProvider('promo'));
    ref.invalidate(offersProvider);
    try {
      await ref.read(newArrivalsProvider.future);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PromoPopupGate(
      child: Scaffold(
      appBar: const HomeAppBar(),
      drawer: const HomeDrawer(),
      body: RefreshIndicator(
        onRefresh: () => _refresh(ref),
        child: ListView(
          children: [
            const HomeSearchBar(),
            const BannerSlider(),
            const CategoryCircles(),
            ProductRow(
              title: 'Best Seller',
              provider: bestSellersProvider,
              onSeeAll: () =>
                  context.push(Routes.shopPath(title: 'Best Sellers')),
            ),
            ProductRow(
              title: 'New Arrivals',
              provider: newArrivalsProvider,
              onSeeAll: () =>
                  context.push(Routes.shopPath(title: 'New Arrivals')),
            ),
            const PromoBanners(),
            const SizedBox(height: 24),
          ],
        ),
      ),
      ),
    );
  }
}
