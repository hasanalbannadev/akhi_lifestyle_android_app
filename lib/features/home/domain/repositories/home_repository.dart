import 'package:akhi_lifestyle/features/home/domain/entities/banner.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/offer.dart';

abstract class HomeRepository {
  Future<List<HomeBanner>> banners(String placement);
  Future<List<Offer>> offers();
  Future<OfferDetail> offer(String slug);
}
