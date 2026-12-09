import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';

/// Category cards under the welcome message (like the website chat): tap one to shop it.
class ChatCatalog extends ConsumerWidget {
  const ChatCatalog({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cats = (ref.watch(categoriesProvider).valueOrNull ?? const []).take(10).toList();
    if (cats.isEmpty) return const SizedBox.shrink();
    return SizedBox(
      height: 132,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: cats.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final c = cats[i];
          return GestureDetector(
            onTap: () => context.push(Routes.shopPath(category: c.slug, title: c.name)),
            child: Container(
              width: 96,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.line),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(children: [
                SizedBox(height: 92, width: 96, child: AppImage(c.imageUrl, fit: BoxFit.contain)),
                Padding(
                  padding: const EdgeInsets.all(4),
                  child: Text(c.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                ),
              ]),
            ),
          );
        },
      ),
    );
  }
}
