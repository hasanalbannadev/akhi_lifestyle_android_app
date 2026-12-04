import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/core/widgets/star_rating.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/catalog_extras.dart';

class ReviewTile extends StatelessWidget {
  const ReviewTile(this.r, {super.key});

  final ReviewItem r;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              CircleAvatar(
                radius: 14,
                backgroundColor: AppColors.primarySoft,
                child: Text(r.name.isEmpty ? '?' : r.name[0].toUpperCase(),
                    style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800)),
              ),
              const SizedBox(width: 8),
              Expanded(child: Text(r.name, style: const TextStyle(fontWeight: FontWeight.w700))),
              Text(formatDate(r.createdAt),
                  style: const TextStyle(fontSize: 11, color: AppColors.muted)),
            ]),
            const SizedBox(height: 4),
            StarRating(r.rating.toDouble()),
            if (r.comment != null && r.comment!.isNotEmpty)
              Padding(padding: const EdgeInsets.only(top: 4), child: Text(r.comment!)),
            if (r.images.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Wrap(spacing: 6, children: [
                  for (final u in r.images)
                    SizedBox(width: 56, height: 56, child: AppImage(u, radius: 8)),
                ]),
              ),
            if (r.reply != null)
              Container(
                margin: const EdgeInsets.only(top: 6),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.blush,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('Shop reply: ${r.reply}', style: const TextStyle(fontSize: 13)),
              ),
          ],
        ),
      );
}
