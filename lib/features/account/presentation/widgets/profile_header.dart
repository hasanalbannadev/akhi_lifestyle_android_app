import 'package:flutter/material.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/app_image.dart';
import 'package:akhi_lifestyle/features/auth/domain/entities/user.dart';

/// Round avatar: photo if set, otherwise the first letter.
class UserAvatar extends StatelessWidget {
  const UserAvatar({super.key, required this.user, this.size = 84});

  final User user;
  final double size;

  @override
  Widget build(BuildContext context) {
    final url = user.avatarUrl;
    final initial = user.displayName.characters.first.toUpperCase();
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primarySoft,
        border: Border.all(color: AppColors.primary, width: 2),
      ),
      clipBehavior: Clip.antiAlias,
      alignment: Alignment.center,
      child: (url != null && url.isNotEmpty)
          ? AppImage(url, width: size, height: size)
          : Text(initial,
              style: TextStyle(
                  fontSize: size / 2.4,
                  fontWeight: FontWeight.w800,
                  color: AppColors.primary)),
    );
  }
}

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.user, required this.onEdit});

  final User user;
  final VoidCallback onEdit;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.bottomRight,
          children: [
            UserAvatar(user: user),
            GestureDetector(
              onTap: onEdit,
              child: const CircleAvatar(
                radius: 13,
                backgroundColor: AppColors.primary,
                child: Icon(Icons.edit_rounded, size: 14, color: Colors.white),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Text(user.displayName,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
        const SizedBox(height: 2),
        Text('+88 ${user.phone}', style: const TextStyle(color: AppColors.muted)),
      ],
    );
  }
}
