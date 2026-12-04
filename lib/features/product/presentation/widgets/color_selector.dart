import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';

Color? _hex(String? h) {
  if (h == null) return null;
  final v = int.tryParse(h.replaceAll('#', ''), radix: 16);
  if (v == null) return null;
  return Color(0xFF000000 | v);
}

class ColorSelector extends StatelessWidget {
  const ColorSelector({super.key, required this.colors, required this.selectedId, required this.onSelect});

  final List<ProductColor> colors;
  final int? selectedId;
  final ValueChanged<ProductColor> onSelect;

  @override
  Widget build(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Select Colour', style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final c in colors)
                ChoiceChip(
                  selected: c.id == selectedId,
                  onSelected: c.stock > 0 ? (_) => onSelect(c) : null,
                  avatar: _hex(c.hex) == null
                      ? null
                      : CircleAvatar(backgroundColor: _hex(c.hex), radius: 8),
                  label: Text(c.stock > 0 ? c.name : '${c.name} (out)'),
                  selectedColor: AppColors.primarySoft,
                  side: BorderSide(
                      color: c.id == selectedId ? AppColors.primary : AppColors.line),
                ),
            ],
          ),
        ],
      );
}
