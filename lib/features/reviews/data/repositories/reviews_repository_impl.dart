import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/reviews/data/models/my_review_model.dart';
import 'package:akhi_lifestyle/features/reviews/domain/entities/my_review.dart';
import 'package:akhi_lifestyle/features/reviews/domain/repositories/reviews_repository.dart';

class ReviewsRepositoryImpl implements ReviewsRepository {
  ReviewsRepositoryImpl(this._api);

  final ApiClient _api;

  Map<String, dynamic> _body(int r, String c, List<String> i) =>
      {'rating': r, 'comment': c, 'images': i};

  @override
  Future<List<MyReview>> mine() async =>
      asMapList(await _api.get('/me/reviews', auth: true))
          .map(MyReviewModel.fromJson)
          .toList();

  @override
  Future<void> add(String slug, int rating, String comment, List<String> images) =>
      _api.post('/products/$slug/reviews', body: _body(rating, comment, images), auth: true);

  @override
  Future<void> edit(String slug, int rating, String comment, List<String> images) =>
      _api.put('/products/$slug/reviews', body: _body(rating, comment, images), auth: true);

  @override
  Future<String> uploadPhoto(String filePath) async =>
      asStr(asMap(await _api.upload('/me/review-photo', filePath))['url']);

  @override
  Future<void> discardPhoto(String url) =>
      _api.delete('/me/review-photo', query: {'url': url}, auth: true);
}
