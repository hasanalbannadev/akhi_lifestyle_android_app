import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/cart/domain/entities/cart.dart';

class CartLineTile extends StatelessWidget {
  const CartLineTile({
    super.key,
    required this.line,
    required this.onQty,
    required this.onRemove,
  });

  final CartLine line;
  final ValueChanged<int> onQty;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final l = line;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.line),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(children: [
        InkWell(
          onTap: () => context.push(Routes.productPath(l.slug)),
          child: SizedBox(width: 72, height: 72, child: AppImage(l.image, radius: 10)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w700)),
              if (l.colorName != null)
                Text(l.colorName!, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
              const SizedBox(height: 2),
              Text(taka(l.unitPrice),
                  style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.w800)),
              if (!l.inStock)
                const Text('Out of stock',
                    style: TextStyle(color: AppColors.danger, fontSize: 12)),
              Row(children: [
                _Step(Icons.remove, l.quantity > 1 ? () => onQty(l.quantity - 1) : null),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: Text('${l.quantity}', style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
                _Step(Icons.add, l.quantity < 50 ? () => onQty(l.quantity + 1) : null),
              ]),
            ],
          ),
        ),
        IconButton(
          onPressed: onRemove,
          icon: const Icon(Icons.delete_outline_rounded, color: AppColors.primary),
        ),
      ]),
    );
  }
}

class _Step extends StatelessWidget {
  const _Step(this.icon, this.onTap);

  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            border: Border.all(color: AppColors.line),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, size: 16, color: onTap == null ? AppColors.muted : AppColors.primary),
        ),
      );
}
