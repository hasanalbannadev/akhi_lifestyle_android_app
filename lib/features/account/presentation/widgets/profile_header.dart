import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:akhi_lifestyle/core/utils/format.dart';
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
        GestureDetector(onTap: onEdit, child: UserAvatar(user: user)),
        const SizedBox(height: 10),
        Text(user.displayName,
            style: GoogleFonts.poppins(fontSize: 17, fontWeight: FontWeight.w600)),
        const SizedBox(height: 2),
        Text(prettyPhone(user.phone),
            style: const TextStyle(color: AppColors.ink, fontSize: 12.5)),
      ],
    );
  }
}
