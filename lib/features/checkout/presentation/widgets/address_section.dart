import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';

class AddressSection extends StatelessWidget {
  const AddressSection({super.key, required this.addresses, required this.selected, required this.onPick});

  final List<Address> addresses;
  final Address? selected;
  final ValueChanged<Address> onPick;

  void _change(BuildContext context) => showModalBottomSheet<void>(
        context: context,
        builder: (c) => SafeArea(
          child: ListView(
            shrinkWrap: true,
            children: [
              for (final a in addresses)
                ListTile(
                  leading: Icon(a.id == selected?.id
                      ? Icons.radio_button_checked
                      : Icons.radio_button_off, color: AppColors.primary),
                  title: Text(a.label ?? a.recipientName),
                  subtitle: Text(a.oneLine),
                  onTap: () {
                    onPick(a);
                    Navigator.pop(c);
                  },
                ),
              ListTile(
                leading: const Icon(Icons.add, color: AppColors.primary),
                title: const Text('Add New Address'),
                onTap: () {
                  Navigator.pop(c);
                  context.push(Routes.addressForm);
                },
              ),
            ],
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final a = selected;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Color(0x14E62A78), blurRadius: 10, offset: Offset(0, 3)),
        ],
      ),
      child: a == null
          ? Row(children: [
              const Expanded(child: Text('No saved address yet')),
              TextButton(
                onPressed: () => context.push(Routes.addressForm),
                child: const Text('+ Add'),
              ),
            ])
          : Row(children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(a.label ?? a.recipientName,
                        style: const TextStyle(fontWeight: FontWeight.w700)),
                    Text(a.oneLine, style: const TextStyle(color: AppColors.muted, fontSize: 13)),
                  ],
                ),
              ),
              TextButton(
                  onPressed: () => _change(context),
                  child: const Text('Change',
                      style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600))),
            ]),
    );
  }
}
