import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/constants/districts.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/utils/snack.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/app_text_field.dart';
import 'package:akhi_lifestyle/features/account/domain/entities/address.dart';
import 'package:akhi_lifestyle/features/account/presentation/providers/address_provider.dart';
import 'package:akhi_lifestyle/features/account/presentation/widgets/label_chips.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';

class AddressFormScreen extends ConsumerStatefulWidget {
  const AddressFormScreen({super.key, this.address});

  final Address? address;

  @override
  ConsumerState<AddressFormScreen> createState() => _AddressFormScreenState();
}

class _AddressFormScreenState extends ConsumerState<AddressFormScreen> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _name;
  late final TextEditingController _phone;
  late final TextEditingController _area;
  late final TextEditingController _line;
  late String _label;
  String? _district;
  late bool _default;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final a = widget.address;
    final u = ref.read(authProvider).valueOrNull;
    _name = TextEditingController(text: a?.recipientName ?? u?.name ?? '');
    _phone = TextEditingController(text: a?.phone ?? u?.phone ?? '');
    _area = TextEditingController(text: a?.area ?? '');
    _line = TextEditingController(text: a?.addressLine ?? '');
    _label = a?.label ?? 'Home';
    _district = kDistricts.contains(a?.district) ? a?.district : null;
    _default = a?.isDefault ?? false;
  }

  @override
  void dispose() {
    for (final c in [_name, _phone, _area, _line]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _required(String? v) =>
      (v == null || v.trim().isEmpty) ? 'This field is required' : null;

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await ref.read(addressesProvider.notifier).save(Address(
            id: widget.address?.id ?? 0,
            label: _label,
            recipientName: _name.text.trim(),
            phone: _phone.text.trim(),
            district: _district!,
            area: _area.text.trim().isEmpty ? null : _area.text.trim(),
            addressLine: _line.text.trim(),
            isDefault: _default,
          ));
      if (mounted) context.pop();
    } catch (e) {
      if (mounted) showError(context, e);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final gap = const SizedBox(height: 14);
    return Scaffold(
      appBar: AppBar(
          title: Text(widget.address == null ? 'Add Address' : 'Edit Address')),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            LabelChips(value: _label, onChanged: (v) => setState(() => _label = v)),
            gap,
            AppTextField(
                controller: _name, label: 'Recipient name', validator: _required),
            gap,
            AppTextField(
              controller: _phone,
              label: 'Mobile number',
              keyboardType: TextInputType.phone,
              validator: (v) =>
                  isValidBdPhone(v ?? '') ? null : 'Enter a valid mobile number',
            ),
            gap,
            DropdownButtonFormField<String>(
              value: _district,
              isExpanded: true,
              decoration: const InputDecoration(labelText: 'District'),
              items: [
                for (final d in kDistricts)
                  DropdownMenuItem(value: d, child: Text(d)),
              ],
              onChanged: (v) => setState(() => _district = v),
              validator: (v) => v == null ? 'Select a district' : null,
            ),
            gap,
            AppTextField(controller: _area, label: 'Area / Thana (optional)'),
            gap,
            AppTextField(
                controller: _line,
                label: 'Full address (house, road)',
                maxLines: 2,
                validator: _required),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _default,
              onChanged: (v) => setState(() => _default = v),
              title: const Text('Set as default address'),
            ),
            const SizedBox(height: 8),
            AppButton(label: 'Save Address', onPressed: _save, loading: _busy),
          ],
        ),
      ),
    );
  }
}
