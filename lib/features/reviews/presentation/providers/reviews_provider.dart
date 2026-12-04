import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';
import 'package:akhi_lifestyle/features/reviews/data/repositories/reviews_repository_impl.dart';
import 'package:akhi_lifestyle/features/reviews/domain/entities/my_review.dart';
import 'package:akhi_lifestyle/features/reviews/domain/repositories/reviews_repository.dart';

final reviewsRepositoryProvider = Provider<ReviewsRepository>(
  (ref) => ReviewsRepositoryImpl(ref.watch(apiClientProvider)),
);

final myReviewsProvider = FutureProvider.autoDispose<List<MyReview>>((ref) async {
  if (!ref.watch(isLoggedInProvider)) return const [];
  return ref.watch(reviewsRepositoryProvider).mine();
});
