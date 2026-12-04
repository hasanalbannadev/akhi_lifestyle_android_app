import 'package:akhi_lifestyle/features/reviews/domain/entities/my_review.dart';

abstract class ReviewsRepository {
  Future<List<MyReview>> mine();
  Future<void> add(String slug, int rating, String comment, List<String> images);
  Future<void> edit(String slug, int rating, String comment, List<String> images);
  Future<String> uploadPhoto(String filePath);
  Future<void> discardPhoto(String url);
}
