import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/category.dart';

/// "All | Women | Men | Kids" style underlined tabs. selected == null -> All.
class CategoryTabs extends StatelessWidget {
  const CategoryTabs({
    super.key,
    required this.roots,
    required this.selected,
    required this.onSelect,
  });

  final List<Category> roots;
  final int? selected;
  final ValueChanged<int?> onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44,
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        children: [
          _tab('All', selected == null, () => onSelect(null)),
          for (final c in roots)
            _tab(c.name, selected == c.id, () => onSelect(c.id)),
        ],
      ),
    );
  }

  Widget _tab(String label, bool active, VoidCallback onTap) => InkWell(
        onTap: onTap,
        child: Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            border: Border(
              bottom: BorderSide(
                  color: active ? AppColors.kit[0] : Colors.transparent,
                  width: 2),
            ),
          ),
          child: Text(label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                color: active ? AppColors.ink : AppColors.ink,
              )),
        ),
      );
}
