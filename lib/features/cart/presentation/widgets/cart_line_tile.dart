import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: const [
          BoxShadow(color: Color(0x14E62A78), blurRadius: 10, offset: Offset(0, 3)),
        ],
      ),
      child: Row(children: [
        InkWell(
          onTap: () => context.push(Routes.productPath(l.slug)),
          child: SizedBox(width: 72, height: 72, child: AppImage(l.image, radius: 10, fit: BoxFit.contain)),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l.name, maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
              if (l.colorName != null)
                Text(l.colorName!, style: const TextStyle(fontSize: 12, color: AppColors.muted)),
              const SizedBox(height: 2),
              Text(taka(l.unitPrice),
                  style: GoogleFonts.poppins(
                      color: AppColors.primary, fontWeight: FontWeight.w700, fontSize: 15)),
              if (!l.inStock)
                const Text('Out of stock',
                    style: TextStyle(color: AppColors.danger, fontSize: 12)),
              Container(
                margin: const EdgeInsets.only(top: 6),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFFE6DAE4)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  _Step(Icons.remove, l.quantity > 1 ? () => onQty(l.quantity - 1) : null),
                  Container(
                    width: 34,
                    alignment: Alignment.center,
                    decoration: const BoxDecoration(
                      border: Border.symmetric(
                          vertical: BorderSide(color: Color(0xFFE6DAE4))),
                    ),
                    child: Text('${l.quantity}',
                        style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13)),
                  ),
                  _Step(Icons.add, l.quantity < 50 ? () => onQty(l.quantity + 1) : null),
                ]),
              ),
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
        child: SizedBox(
          width: 28,
          height: 26,
          child: Icon(icon, size: 15, color: onTap == null ? AppColors.muted : AppColors.primary),
        ),
      );
}
