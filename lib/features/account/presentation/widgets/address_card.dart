import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';

enum AddressAction { edit, makeDefault, delete }

class AddressCard extends StatelessWidget {
  const AddressCard({super.key, required this.address, required this.onAction});

  final Address address;
  final ValueChanged<AddressAction> onAction;

  IconData get _icon {
    switch ((address.label ?? '').toLowerCase()) {
      case 'office':
        return Icons.business_center_rounded;
      case 'home':
        return Icons.home_rounded;
      default:
        return Icons.location_on_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(14, 12, 4, 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: address.isDefault ? AppColors.primary : AppColors.line,
            width: address.isDefault ? 1.6 : 1),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(_icon, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [
                  Text(address.label ?? 'Address',
                      style: const TextStyle(fontWeight: FontWeight.w800)),
                  if (address.isDefault) ...[
                    const SizedBox(width: 6),
                    const Icon(Icons.check_circle_rounded,
                        size: 16, color: AppColors.primary),
                  ],
                ]),
                const SizedBox(height: 2),
                Text('${address.recipientName} · ${address.phone}',
                    style: const TextStyle(fontSize: 13)),
                Text(address.oneLine,
                    style: const TextStyle(fontSize: 13, color: AppColors.muted)),
              ],
            ),
          ),
          PopupMenuButton<AddressAction>(
            onSelected: onAction,
            itemBuilder: (_) => [
              const PopupMenuItem(value: AddressAction.edit, child: Text('Edit')),
              if (!address.isDefault)
                const PopupMenuItem(
                    value: AddressAction.makeDefault, child: Text('Set as default')),
              const PopupMenuItem(value: AddressAction.delete, child: Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }
}
