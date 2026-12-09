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

  void _actions(BuildContext context) => showModalBottomSheet<void>(
        context: context,
        builder: (c) => SafeArea(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            for (final (a, label, icon) in [
              (AddressAction.edit, 'Edit', Icons.edit_outlined),
              if (!address.isDefault)
                (AddressAction.makeDefault, 'Set as default', Icons.check_circle_outline),
              (AddressAction.delete, 'Delete', Icons.delete_outline_rounded),
            ])
              ListTile(
                leading: Icon(icon, color: AppColors.primary),
                title: Text(label),
                onTap: () {
                  Navigator.pop(c);
                  onAction(a);
                },
              ),
          ]),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final d = address.isDefault;
    return GestureDetector(
      onTap: () => _actions(context),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: d ? const Color(0xFFFEF1F8) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: d ? const Color(0xFFF7B6D4) : AppColors.line),
          boxShadow: const [
            BoxShadow(color: Color(0x12E62A78), blurRadius: 10, offset: Offset(0, 3)),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: const BoxDecoration(
                  color: AppColors.pinkBg, shape: BoxShape.circle),
              child: Icon(_icon, color: AppColors.primary, size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(address.label ?? 'Address',
                      style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                  const SizedBox(height: 2),
                  Text(address.oneLine,
                      style: const TextStyle(fontSize: 12.5, color: AppColors.ink)),
                  Text('${address.recipientName} · ${address.phone}',
                      style: const TextStyle(fontSize: 12, color: AppColors.muted)),
                ],
              ),
            ),
            Icon(d ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                size: 20, color: d ? AppColors.primary : AppColors.muted),
          ],
        ),
      ),
    );
  }
}
