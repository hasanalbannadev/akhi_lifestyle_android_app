import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/constants/app_strings.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';

class PriceFilter {
  const PriceFilter(this.min, this.max);

  final int? min;
  final int? max;

  bool get isClear => min == null && max == null;
}

Widget _title(String t) => Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
      child: Text(t,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
    );

/// Returns the chosen range (or a clear filter), or null if dismissed.
Future<PriceFilter?> showPriceFilterSheet(
  BuildContext context, {
  int? min,
  int? max,
}) {
  return showModalBottomSheet<PriceFilter>(
    context: context,
    showDragHandle: true,
    builder: (c) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title('Filter by price'),
          for (final e in AppStrings.priceRanges.entries)
            ListTile(
              title: Text(e.key),
              trailing: (e.value[0] == min && e.value[1] == max)
                  ? const Icon(Icons.check_circle, color: AppColors.primary)
                  : const Icon(Icons.circle_outlined, color: AppColors.line),
              onTap: () => Navigator.pop(c, PriceFilter(e.value[0], e.value[1])),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: AppButton(
              label: 'Clear filter',
              outlined: true,
              onPressed: () => Navigator.pop(c, const PriceFilter(null, null)),
            ),
          ),
        ],
      ),
    ),
  );
}

/// Returns the chosen sort key, or null if dismissed.
Future<String?> showSortSheet(BuildContext context, String current) {
  return showModalBottomSheet<String>(
    context: context,
    showDragHandle: true,
    builder: (c) => SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _title('Sort by'),
          for (final e in AppStrings.sortOptions.entries)
            ListTile(
              title: Text(e.value),
              trailing: e.key == current
                  ? const Icon(Icons.check_circle, color: AppColors.primary)
                  : const Icon(Icons.circle_outlined, color: AppColors.line),
              onTap: () => Navigator.pop(c, e.key),
            ),
          const SizedBox(height: 8),
        ],
      ),
    ),
  );
}
