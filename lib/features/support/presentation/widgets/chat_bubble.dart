import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/support/domain/entities/support_msg.dart';

class ChatBubble extends StatelessWidget {
  const ChatBubble({super.key, this.msg, this.greeting});

  final SupportMsg? msg;
  final String? greeting; // when set, renders the shop greeting bubble

  @override
  Widget build(BuildContext context) {
    final mine = msg?.isMine ?? false;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * .78),
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: mine ? AppColors.primary : AppColors.pinkBg,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (greeting != null)
              Text(greeting!)
            else ...[
              for (final u in msg!.images)
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: SizedBox(width: 160, height: 160, child: AppImage(u, radius: 10)),
                ),
              if ((msg!.text ?? '').isNotEmpty)
                Text(msg!.text!, style: TextStyle(color: mine ? Colors.white : AppColors.ink)),
              const SizedBox(height: 2),
              Text(formatDate(msg!.createdAt, withTime: true),
                  style: TextStyle(fontSize: 10, color: mine ? Colors.white70 : AppColors.muted)),
            ],
          ],
        ),
      ),
    );
  }
}
