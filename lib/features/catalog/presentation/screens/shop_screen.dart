import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/shop_provider.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/widgets/filter_sheets.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/widgets/product_card.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/widgets/shop_bottom_bar.dart';

class ShopScreen extends ConsumerStatefulWidget {
  const ShopScreen({super.key, this.category, this.query, this.title});

  final String? category;
  final String? query;
  final String? title;

  @override
  ConsumerState<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends ConsumerState<ShopScreen> {
  final _scroll = ScrollController();

  ShopArgs get _args => ShopArgs(
      category: widget.category, query: widget.query, title: widget.title);

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      if (_scroll.position.extentAfter < 400) {
        ref.read(shopProvider(_args).notifier).loadMore();
      }
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _filter(ShopState s) async {
    final r = await showPriceFilterSheet(context, min: s.minPrice, max: s.maxPrice);
    if (r == null || !mounted) return;
    final n = ref.read(shopProvider(_args).notifier);
    await n.setPrice(r.min, r.max);
  }

  Future<void> _sort(ShopState s) async {
    final r = await showSortSheet(context, s.sort);
    if (r == null || !mounted) return;
    ref.read(shopProvider(_args).notifier).setSort(r);
  }

  @override
  Widget build(BuildContext context) {
    final s = ref.watch(shopProvider(_args));
    final title = widget.title ?? widget.query ?? widget.category ?? 'Products';
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        actions: [
          IconButton(
              onPressed: () => context.push(Routes.search),
              icon: const Icon(Icons.search)),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: _body(s)),
          if (s.loadingMore) const LinearProgressIndicator(minHeight: 2),
          ShopBottomBar(
            filterActive: s.hasPriceFilter,
            onFilter: () => _filter(s),
            onSort: () => _sort(s),
          ),
        ],
      ),
    );
  }

  Widget _body(ShopState s) {
    if (s.loading) return const LoaderView();
    if (s.error != null) {
      return ErrorView(
        message: s.error!,
        onRetry: () => ref.read(shopProvider(_args).notifier).reload(),
      );
    }
    if (s.items.isEmpty) {
      return const EmptyState(
        icon: Icons.search_off_rounded,
        title: 'No products found',
        subtitle: 'Try a different filter or search.',
      );
    }
    return RefreshIndicator(
      onRefresh: () => ref.read(shopProvider(_args).notifier).reload(),
      child: GridView.builder(
        controller: _scroll,
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: .66,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
        ),
        itemCount: s.items.length,
        itemBuilder: (_, i) => ProductCard(product: s.items[i]),
      ),
    );
  }
}
