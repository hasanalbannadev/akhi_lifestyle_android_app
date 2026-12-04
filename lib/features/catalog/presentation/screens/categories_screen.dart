import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/core/widgets/pink_app_bar.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/category.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/widgets/category_tabs.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/widgets/category_tile.dart';

class CategoriesScreen extends ConsumerStatefulWidget {
  const CategoriesScreen({super.key});

  @override
  ConsumerState<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends ConsumerState<CategoriesScreen> {
  int? _selected; // root category id, null = All

  List<Category> _visible(List<Category> all, List<Category> roots) {
    if (_selected == null) return roots;
    final kids = all.where((c) => c.parentId == _selected && c.isActive).toList();
    if (kids.isNotEmpty) return kids;
    return roots.where((c) => c.id == _selected).toList();
  }

  @override
  Widget build(BuildContext context) {
    final async = ref.watch(categoriesProvider);
    return Scaffold(
      appBar: PinkAppBar(
        title: 'Categories',
        actions: [
          IconButton(
            onPressed: () => context.push(Routes.search),
            icon: const Icon(Icons.search),
          ),
        ],
      ),
      body: AsyncView<List<Category>>(
        value: async,
        onRetry: () => ref.invalidate(categoriesProvider),
        builder: (all) {
          final roots =
              all.where((c) => c.parentId == null && c.isActive).toList();
          final shown = _visible(all, roots);
          return Column(
            children: [
              CategoryTabs(
                roots: roots,
                selected: _selected,
                onSelect: (id) => setState(() => _selected = id),
              ),
              Expanded(
                child: shown.isEmpty
                    ? const EmptyState(
                        icon: Icons.category_outlined,
                        title: 'No categories yet')
                    : RefreshIndicator(
                        onRefresh: () async {
                          ref.invalidate(categoriesProvider);
                        },
                        child: GridView.builder(
                          padding: const EdgeInsets.all(16),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: .88,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                          ),
                          itemCount: shown.length,
                          itemBuilder: (_, i) => CategoryTile(category: shown[i]),
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}
