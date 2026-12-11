import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';

/// Round root-category shortcuts under the banner.
class CategoryCircles extends ConsumerWidget {
  const CategoryCircles({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cats = (ref.watch(categoriesProvider).valueOrNull ?? const [])
        .where((c) => c.parentId == null && c.isActive)
        .toList();
    if (cats.isEmpty) return const SizedBox.shrink();
    // every category, as many rows as needed (4 per row)
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      itemCount: cats.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisExtent: 86,
        crossAxisSpacing: 8,
        mainAxisSpacing: 6,
      ),
      itemBuilder: (_, i) {
        final c = cats[i];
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
    );
  }
}
