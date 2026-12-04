import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';

/// Text box + photo attach + send button (max 3 photos).
class ChatComposer extends StatelessWidget {
  const ChatComposer({
    super.key,
    required this.controller,
    required this.photos,
    required this.busy,
    required this.onAttach,
    required this.onRemovePhoto,
    required this.onSend,
  });

  final TextEditingController controller;
  final List<String> photos;
  final bool busy;
  final VoidCallback onAttach;
  final ValueChanged<String> onRemovePhoto;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.fromLTRB(8, 6, 8, 6),
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.line)),
        ),
        child: SafeArea(
          top: false,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            if (photos.isNotEmpty)
              SizedBox(
                height: 64,
                child: ListView(scrollDirection: Axis.horizontal, children: [
                  for (final u in photos)
                    GestureDetector(
                      onTap: () => onRemovePhoto(u),
                      child: Padding(
                        padding: const EdgeInsets.only(right: 6, bottom: 4),
                        child: SizedBox(width: 56, height: 56, child: AppImage(u, radius: 8)),
                      ),
                    ),
                ]),
              ),
            Row(children: [
              IconButton(
                onPressed: photos.length < 3 && !busy ? onAttach : null,
                icon: const Icon(Icons.add_a_photo_outlined, color: AppColors.primary),
              ),
              Expanded(
                child: TextField(
                  controller: controller,
                  maxLength: 1500,
                  minLines: 1,
                  maxLines: 4,
                  decoration: const InputDecoration(hintText: 'Type a message', counterText: ''),
                ),
              ),
              IconButton(
                onPressed: busy ? null : onSend,
                icon: const Icon(Icons.send_rounded, color: AppColors.primary),
              ),
            ]),
          ]),
        ),
      );
}
