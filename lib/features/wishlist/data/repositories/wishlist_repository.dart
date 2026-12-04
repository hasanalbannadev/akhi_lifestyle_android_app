import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/features/catalog/data/models/product_model.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';

class WishlistRepository {
  WishlistRepository(this._api);

  final ApiClient _api;

  Future<List<Product>> list() async =>
      ProductModel.list(await _api.get('/wishlist', auth: true));

  Future<void> add(int id) => _api.post('/wishlist/$id', auth: true);

  Future<void> remove(int id) => _api.delete('/wishlist/$id', auth: true);

  Future<void> moveToCart(int id) =>
      _api.post('/wishlist/$id/move-to-cart', auth: true, cart: true);
}
