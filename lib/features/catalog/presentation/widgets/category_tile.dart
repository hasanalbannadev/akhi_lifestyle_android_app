import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/category.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';

/// Soft pink card: image on top, bold name and "(count)" underneath.
class CategoryTile extends ConsumerWidget {
  const CategoryTile({super.key, required this.category});

  final Category category;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(categoryCountProvider(category.slug)).valueOrNull;
    return GestureDetector(
      onTap: () => context.push(
          Routes.shopPath(category: category.slug, title: category.name)),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.pinkBg,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(color: Color(0x14E62A78), blurRadius: 8, offset: Offset(0, 3)),
          ],
        ),
        padding: const EdgeInsets.all(6),
        child: Column(
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity,
                child: AppImage(category.imageUrl, radius: 8, fit: BoxFit.contain),
              ),
            ),
            const SizedBox(height: 6),
            Text(category.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 13)),
            if (count != null)
              Text('($count)',
                  style: const TextStyle(fontSize: 11, color: AppColors.muted)),
            const SizedBox(height: 4),
          ],
        ),
      ),
    );
  }
}
