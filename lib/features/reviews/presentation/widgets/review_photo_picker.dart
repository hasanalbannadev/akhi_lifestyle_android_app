import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';

/// Photo thumbnails with remove buttons and an "add" tile (max 4).
class ReviewPhotoPicker extends StatelessWidget {
  const ReviewPhotoPicker({
    super.key,
    required this.photos,
    required this.busy,
    required this.onAdd,
    required this.onRemove,
  });

  final List<String> photos;
  final bool busy;
  final VoidCallback onAdd;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) => Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final u in photos)
            Stack(children: [
              SizedBox(width: 64, height: 64, child: AppImage(u, radius: 8)),
              Positioned(
                right: 0,
                top: 0,
                child: GestureDetector(
                  onTap: () => onRemove(u),
                  child: const CircleAvatar(
                      radius: 10,
                      backgroundColor: Colors.black54,
                      child: Icon(Icons.close, size: 12, color: Colors.white)),
                ),
              ),
            ]),
          if (photos.length < 4)
            InkWell(
              onTap: busy ? null : onAdd,
              child: Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  color: AppColors.blush,
                  border: Border.all(color: AppColors.line),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Icon(Icons.add_a_photo_outlined, color: AppColors.primary),
              ),
            ),
        ],
      );
}
