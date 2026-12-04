import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/core/widgets/login_prompt.dart';
import 'package:akhi_lifestyle/core/widgets/star_rating.dart';
import 'package:akhi_lifestyle/core/widgets/status_chip.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/reviews/presentation/providers/reviews_provider.dart';
import 'package:akhi_lifestyle/features/reviews/presentation/widgets/review_form_sheet.dart';

class MyReviewsScreen extends ConsumerWidget {
  const MyReviewsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Reviews')),
      body: !ref.watch(isLoggedInProvider)
          ? const LoginPrompt(from: Routes.myReviews)
          : AsyncView(
              value: ref.watch(myReviewsProvider),
              onRetry: () => ref.invalidate(myReviewsProvider),
              builder: (list) => list.isEmpty
                  ? EmptyState(
                      icon: Icons.rate_review_outlined,
                      title: 'No reviews yet',
                      subtitle: 'You can review products after delivery.',
                      actionLabel: 'Continue Shopping',
                      onAction: () => context.go(Routes.home),
                    )
                  : ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: list.length,
                      separatorBuilder: (_, __) => const SizedBox(height: 12),
                      itemBuilder: (_, i) {
                        final r = list[i];
                        return Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.line),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [
                                Expanded(
                                  child: Text(r.product,
                                      style: const TextStyle(fontWeight: FontWeight.w700)),
                                ),
                                if (!r.isVisible)
                                  const StatusChip(label: 'Hidden'),
                                IconButton(
                                  onPressed: () => showReviewForm(context,
                                      slug: r.slug, productName: r.product, existing: r),
                                  icon: const Icon(Icons.edit_outlined, size: 20),
                                ),
                              ]),
                              StarRating(r.rating.toDouble()),
                              if (r.comment != null && r.comment!.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Text(r.comment!),
                                ),
                              if (r.reply != null)
                                Container(
                                  margin: const EdgeInsets.only(top: 8),
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: AppColors.blush,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text('Shop reply: ${r.reply}',
                                      style: const TextStyle(fontSize: 13)),
                                ),
                              const SizedBox(height: 6),
                              Text(formatDate(r.createdAt),
                                  style: const TextStyle(fontSize: 11, color: AppColors.muted)),
                            ],
                          ),
                        );
                      },
                    ),
            ),
    );
  }
}
