import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';

/// Shown above the composer while one of my messages is being edited.
class EditBanner extends StatelessWidget {
  const EditBanner({super.key, required this.onCancel});

  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) => Container(
        color: AppColors.pinkBg,
        padding: const EdgeInsets.fromLTRB(14, 4, 4, 4),
        child: Row(children: [
          const Icon(Icons.edit_rounded, size: 16, color: AppColors.primary),
          const SizedBox(width: 8),
          const Expanded(child: Text('Editing message', style: TextStyle(fontSize: 13))),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.close_rounded, size: 18),
            onPressed: onCancel,
          ),
        ]),
      );
}
