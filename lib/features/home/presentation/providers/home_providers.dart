import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/providers/core_providers.dart';
import 'package:akhi_lifestyle/features/home/data/repositories/home_repository_impl.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/banner.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/offer.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/promo_popup.dart';
import 'package:akhi_lifestyle/features/home/domain/repositories/home_repository.dart';

final homeRepositoryProvider = Provider<HomeRepository>(
  (ref) => HomeRepositoryImpl(ref.watch(apiClientProvider)),
);

/// placement: "hero" | "promo"
final bannersProvider = FutureProvider.family<List<HomeBanner>, String>(
  (ref, placement) => ref.watch(homeRepositoryProvider).banners(placement),
);

final offersProvider = FutureProvider<List<Offer>>(
  (ref) => ref.watch(homeRepositoryProvider).offers(),
);

final offerDetailProvider = FutureProvider.autoDispose.family<OfferDetail, String>(
  (ref, slug) => ref.watch(homeRepositoryProvider).offer(slug),
);

/// Pop-up campaign; failures are silent (the pop-up is optional).
final promoPopupProvider = FutureProvider<PromoPopup?>((ref) async {
  try {
    return await ref.watch(homeRepositoryProvider).popup();
  } catch (_) {
    return null;
  }
});

/// True once the pop-up was shown in this app session (website: once per visit).
final promoShownProvider = StateProvider<bool>((ref) => false);
