import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';
import 'package:akhi_lifestyle/features/support/domain/product_msg.dart';

/// Product sent by the shop in the chat: picture, name, price and "View & order".
/// Live product data is used when it loads, the message text otherwise.
class ProductMsgCard extends ConsumerWidget {
  const ProductMsgCard({super.key, required this.msg});

  final ProductMsg msg;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = ref.watch(productProvider(msg.slug)).valueOrNull;
    final price = p == null ? msg.price : '${p.price.round()} Tk';
    return GestureDetector(
      onTap: () => context.push(Routes.productPath(msg.slug)),
      child: Container(
        width: 210,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.line),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AspectRatio(aspectRatio: 1, child: AppImage(p?.mainImage, fit: BoxFit.contain)),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(p?.name ?? msg.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: AppColors.ink)),
              const SizedBox(height: 2),
              Text(price, style: const TextStyle(fontWeight: FontWeight.w700, color: AppColors.primary)),
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(8)),
                child: const Text('View & order',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13)),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}
