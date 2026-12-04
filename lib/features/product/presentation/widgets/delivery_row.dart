import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:akhi_lifestyle/core/constants/districts.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/catalog_extras.dart';
import 'package:akhi_lifestyle/features/catalog/presentation/providers/catalog_providers.dart';

/// "Delivery: 2-3 Days" + a district picker that shows the delivery charge.
class DeliveryRow extends ConsumerStatefulWidget {
  const DeliveryRow({super.key});

  @override
  ConsumerState<DeliveryRow> createState() => _DeliveryRowState();
}

class _DeliveryRowState extends ConsumerState<DeliveryRow> {
  String? _district;

  String _fee(List<DeliveryZone> zones) {
    for (final z in zones) {
      if (z.districts.contains(_district)) {
        final free = z.freeOver == null ? '' : ' · Free over ${taka(z.freeOver)}';
        return 'Delivery charge ${taka(z.fee)}$free';
      }
    }
    return 'Delivery charge shown at checkout';
  }

  @override
  Widget build(BuildContext context) {
    final zones = ref.watch(deliveryZonesProvider).valueOrNull ?? const <DeliveryZone>[];
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.blush,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(children: [
            Icon(Icons.local_shipping_outlined, size: 18, color: AppColors.primary),
            SizedBox(width: 8),
            Text('Delivery: 2-3 Days', style: TextStyle(fontWeight: FontWeight.w600)),
          ]),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            value: _district,
            isExpanded: true,
            decoration: const InputDecoration(hintText: 'Select your district'),
            items: [for (final d in kDistricts) DropdownMenuItem(value: d, child: Text(d))],
            onChanged: (v) => setState(() => _district = v),
          ),
          if (_district != null)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(_fee(zones), style: const TextStyle(color: AppColors.muted)),
            ),
        ],
      ),
    );
  }
}
