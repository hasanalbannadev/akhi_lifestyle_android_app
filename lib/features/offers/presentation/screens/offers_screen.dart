import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/features/home/domain/entities/offer.dart';
import 'package:akhi_lifestyle/features/home/presentation/providers/home_providers.dart';

class OffersScreen extends ConsumerWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) => Scaffold(
        appBar: AppBar(title: const Text('Offers')),
        body: AsyncView(
          value: ref.watch(offersProvider),
          onRetry: () => ref.invalidate(offersProvider),
          builder: (offers) => offers.isEmpty
              ? const EmptyState(icon: Icons.local_offer_outlined, title: 'No offers right now')
              : RefreshIndicator(
                  onRefresh: () async => ref.invalidate(offersProvider),
                  child: ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: offers.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 14),
                    itemBuilder: (_, i) => _OfferCard(offers[i]),
                  ),
                ),
        ),
      );
}

class _OfferCard extends StatelessWidget {
  const _OfferCard(this.o);

  final Offer o;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: () => context.push(Routes.offerPath(o.slug)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Stack(
            children: [
              AspectRatio(aspectRatio: 2, child: AppImage(o.bannerUrl, width: double.infinity)),
              Positioned(
                left: 12,
                bottom: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(.92),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(o.title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(fontWeight: FontWeight.w800)),
                      ),
                      Text('${o.percent.round()}% OFF · ${o.productCount} items',
                          style: const TextStyle(
                              color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
}
