import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Filter | Sort buttons pinned to the bottom (as in the design).
class ShopBottomBar extends StatelessWidget {
  const ShopBottomBar({
    super.key,
    required this.onFilter,
    required this.onSort,
    this.filterActive = false,
  });

  final VoidCallback onFilter;
  final VoidCallback onSort;
  final bool filterActive;

  static final _style = OutlinedButton.styleFrom(
    backgroundColor: Colors.white,
    foregroundColor: AppColors.ink,
    side: const BorderSide(color: AppColors.line),
    elevation: 2,
    shadowColor: const Color(0x33E62A78),
    padding: const EdgeInsets.symmetric(vertical: 12),
  );

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: SafeArea(
          top: false,
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: _style,
                  onPressed: onFilter,
                  icon: Icon(filterActive ? Icons.filter_alt : Icons.tune_rounded, size: 18),
                  label: const Text('Filter'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: OutlinedButton.icon(
                  style: _style,
                  onPressed: onSort,
                  icon: const Icon(Icons.north_east_rounded, size: 18),
                  label: const Text('Sort'),
                ),
              ),
            ],
          ),
        ),
      );
}
