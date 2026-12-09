import 'package:akhi_lifestyle/core/network/api_client.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';
import 'package:akhi_lifestyle/features/home/data/models/banner_model.dart';
import 'package:akhi_lifestyle/features/home/data/models/offer_model.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/banner.dart';
import 'package:akhi_lifestyle/features/home/data/models/promo_popup_model.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/offer.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/promo_popup.dart';
import 'package:akhi_lifestyle/features/home/domain/repositories/home_repository.dart';

class HomeRepositoryImpl implements HomeRepository {
  HomeRepositoryImpl(this._api);

  final ApiClient _api;

  @override
  Future<List<HomeBanner>> banners(String placement) async =>
      asMapList(await _api.get('/banners', query: {'placement': placement}))
          .map(BannerModel.fromJson)
          .toList();

  @override
  Future<List<Offer>> offers() async =>
      asMapList(await _api.get('/offers')).map(OfferModel.fromJson).toList();

  @override
  Future<OfferDetail> offer(String slug) async =>
      offerDetailFromJson(asMap(await _api.get('/offers/$slug')));

  @override
  Future<PromoPopup?> popup() async =>
      promoPopupFromJson(await _api.get('/coupons/popup'));
}
