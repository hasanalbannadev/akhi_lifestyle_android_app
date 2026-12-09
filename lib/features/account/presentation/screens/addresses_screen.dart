import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/utils/dialogs.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';
import 'package:akhi_lifestyle/features/account/presentation/providers/address_provider.dart';
import 'package:akhi_lifestyle/features/account/presentation/widgets/address_card.dart';

class AddressesScreen extends ConsumerWidget {
  const AddressesScreen({super.key});

  Future<void> _act(BuildContext context, WidgetRef ref, Address a,
      AddressAction action) async {
    final n = ref.read(addressesProvider.notifier);
    try {
      switch (action) {
        case AddressAction.edit:
          context.push(Routes.addressForm, extra: a);
        case AddressAction.makeDefault:
          await n.makeDefault(a.id);
        case AddressAction.delete:
          final ok = await confirmDialog(context, title: 'Delete this address?');
          if (ok) await n.delete(a.id);
      }
    } catch (e) {
      if (context.mounted) showError(context, e);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final list = ref.watch(addressesProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('My Addresses')),
      body: AsyncView<List<Address>>(
        value: list,
        onRetry: () => ref.invalidate(addressesProvider),
        builder: (items) => items.isEmpty
            ? EmptyState(
                icon: Icons.location_off_rounded,
                title: 'No saved addresses',
                subtitle: 'Add an address for faster checkout.',
                actionLabel: '+ Add New Address',
                onAction: () => context.push(Routes.addressForm))
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  for (final a in items)
                    AddressCard(
                        address: a,
                        onAction: (x) => _act(context, ref, a, x)),
                  AppButton(
                    label: '+ Add New Address',
                    outlined: true,
                    onPressed: () => context.push(Routes.addressForm),
                  ),
                ],
              ),
      ),
    );
  }
}
