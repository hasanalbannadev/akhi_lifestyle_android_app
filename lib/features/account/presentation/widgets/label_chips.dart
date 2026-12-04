import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

class LabelChips extends StatelessWidget {
  const LabelChips({super.key, required this.value, required this.onChanged});

  final String value;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 8,
        children: [
          for (final l in const ['Home', 'Office', 'Other'])
            ChoiceChip(
              label: Text(l),
              selected: value == l,
              selectedColor: AppColors.primarySoft,
              labelStyle: TextStyle(
                  fontWeight: FontWeight.w700,
                  color: value == l ? AppColors.primary : AppColors.ink),
              onSelected: (_) => onChanged(l),
            ),
        ],
      );
}
