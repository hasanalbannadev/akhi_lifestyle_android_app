import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';

/// Home categories: one row by default; "See more" reveals every other row.
class CategoryCircles extends ConsumerStatefulWidget {
  const CategoryCircles({super.key});

  @override
  ConsumerState<CategoryCircles> createState() => _CategoryCirclesState();
}

class _CategoryCirclesState extends ConsumerState<CategoryCircles> {
  static const _perRow = 4;
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final cats = (ref.watch(categoriesProvider).valueOrNull ?? const [])
        .where((c) => c.parentId == null && c.isActive)
        .toList();
    if (cats.isEmpty) return const SizedBox.shrink();
    final hasMore = cats.length > _perRow;
    final shown = _expanded || !hasMore ? cats : cats.take(_perRow).toList();
    return Column(
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
          itemCount: shown.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: _perRow,
            mainAxisExtent: 86,
            crossAxisSpacing: 8,
            mainAxisSpacing: 6,
          ),
          itemBuilder: (_, i) {
            final c = shown[i];
            return GestureDetector(
              onTap: () => context.push(Routes.shopPath(category: c.slug, title: c.name)),
              child: Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: const BoxDecoration(shape: BoxShape.circle, color: AppColors.pinkBg),
                    clipBehavior: Clip.antiAlias,
                    child: AppImage(c.imageUrl),
                  ),
                  const SizedBox(height: 4),
                  Text(c.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                ],
              ),
            );
          },
        ),
        if (hasMore)
          TextButton(
            onPressed: () => setState(() => _expanded = !_expanded),
            child: Text(_expanded ? 'See less ↑' : 'See more ↓',
                style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w600)),
          ),
      ],
    );
  }
}
