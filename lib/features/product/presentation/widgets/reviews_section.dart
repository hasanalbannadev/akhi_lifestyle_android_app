import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/review_tile.dart';
import 'package:akhi_lifestyle/features/reviews/presentation/widgets/review_form_sheet.dart';

class ReviewsSection extends ConsumerWidget {
  const ReviewsSection({super.key, required this.slug, required this.name});

  final String slug;
  final String name;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final data = ref.watch(productReviewsProvider(slug)).valueOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          Expanded(
            child: Text('Reviews${data == null ? '' : ' (${data.count})'}',
                style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
          ),
          TextButton(
            onPressed: () {
              if (!ref.read(isLoggedInProvider)) {
                context.push(Routes.loginFrom(Routes.productPath(slug)));
              } else {
                showReviewForm(context, slug: slug, productName: name);
              }
            },
            child: const Text('Write a review'),
          ),
        ]),
        if (data == null || data.items.isEmpty)
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Text('No reviews yet.', style: TextStyle(color: AppColors.muted)),
          )
        else
          for (final r in data.items) ReviewTile(r),
      ],
    );
  }
}
