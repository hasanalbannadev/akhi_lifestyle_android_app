import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';

/// Home categories: one row by default, with a "See more" tile at the end of
/// that same row. Tapping it shows every category (more rows) and the tile
/// becomes "See less" at the end of the list.
class CategoryCircles extends ConsumerStatefulWidget {
  const CategoryCircles({super.key});

  @override
  ConsumerState<CategoryCircles> createState() => _CategoryCirclesState();
}

class _CategoryCirclesState extends ConsumerState<CategoryCircles> {
  static const _perRow = 5; // 4 categories + the "See more" tile
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final cats = (ref.watch(categoriesProvider).valueOrNull ?? const [])
        .where((c) => c.parentId == null && c.isActive)
        .toList();
    if (cats.isEmpty) return const SizedBox.shrink();
    final hasMore = cats.length > _perRow - 1;
    final shown = _expanded || !hasMore ? cats : cats.take(_perRow - 1).toList();
    final tiles = <Widget>[
      for (final c in shown)
        _Tile(
          label: c.name,
          onTap: () => context.push(Routes.shopPath(category: c.slug, title: c.name)),
          child: AppImage(c.imageUrl),
        ),
      if (hasMore)
        _Tile(
          label: _expanded ? 'See less' : 'See more',
          onTap: () => setState(() => _expanded = !_expanded),
          highlight: true,
          child: Icon(_expanded ? Icons.keyboard_arrow_up_rounded : Icons.keyboard_arrow_down_rounded,
              color: AppColors.primary, size: 30),
        ),
    ];
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 0),
      crossAxisCount: _perRow,
      mainAxisSpacing: 2,
      crossAxisSpacing: 4,
      childAspectRatio: 62 / 84,
      children: tiles,
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({required this.label, required this.onTap, required this.child, this.highlight = false});

  final String label;
  final VoidCallback onTap;
  final Widget child;
  final bool highlight;

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 52,
              height: 52,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.pinkBg,
                border: highlight ? Border.all(color: AppColors.primary, width: 1.2) : null,
              ),
              clipBehavior: Clip.antiAlias,
              child: child,
            ),
            const SizedBox(height: 4),
            Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: highlight ? AppColors.primary : null)),
          ],
        ),
      );
}
