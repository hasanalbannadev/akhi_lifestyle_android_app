import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// One tappable line in the search lists (icon, text, optional remove).
class SearchRow extends StatelessWidget {
  const SearchRow({
    super.key,
    required this.text,
    required this.onTap,
    this.icon = Icons.search,
    this.onRemove,
  });

  final String text;
  final VoidCallback onTap;
  final IconData icon;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              Icon(icon, size: 18, color: AppColors.muted),
              const SizedBox(width: 14),
              Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
              if (onRemove != null)
                GestureDetector(
                  onTap: onRemove,
                  child: const Icon(Icons.close, size: 18, color: AppColors.muted),
                ),
            ],
          ),
        ),
      );
}

class SearchSectionTitle extends StatelessWidget {
  const SearchSectionTitle(this.title, {super.key, this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        child: Row(
          children: [
            Expanded(
              child: Text(title,
                  style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
            ),
            if (action != null)
              GestureDetector(
                onTap: onAction,
                child: Text(action!,
                    style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5)),
              ),
          ],
        ),
      );
}
