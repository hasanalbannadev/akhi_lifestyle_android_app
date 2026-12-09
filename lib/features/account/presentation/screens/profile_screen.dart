import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/router/routes.dart';
import 'package:akhi_lifestyle/core/utils/dialogs.dart';
import 'package:akhi_lifestyle/core/network/api_exception.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/core/widgets/async_view.dart';
import 'package:akhi_lifestyle/features/account/presentation/widgets/guest_login_card.dart';
import 'package:akhi_lifestyle/features/account/presentation/widgets/profile_header.dart';
import 'package:akhi_lifestyle/features/account/presentation/widgets/profile_menu_tile.dart';
import 'package:akhi_lifestyle/features/auth/domain/entities/user.dart';
import 'package:akhi_lifestyle/features/auth/presentation/providers/auth_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authProvider);
    return Scaffold(
      body: SafeArea(
        child: auth.when(
          loading: () => const LoaderView(),
          error: (e, _) => ErrorView(
              message: errorText(e), onRetry: () => ref.invalidate(authProvider)),
          data: (user) => ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              const SizedBox(height: 20),
              if (user == null)
                GuestLoginCard(
                    onLogin: () => context.push(Routes.loginFrom(Routes.profile)))
              else
                ProfileHeader(
                    user: user, onEdit: () => context.push(Routes.editProfile)),
              const SizedBox(height: 12),
              ..._menu(context, user != null),
              if (user != null) _logout(context, ref),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _menu(BuildContext context, bool loggedIn) {
    Widget t(IconData i, String l, VoidCallback f) =>
        ProfileMenuTile(icon: i, label: l, onTap: f);
    if (!loggedIn) {
      return [
        t(Icons.local_shipping_outlined, 'Track Order', () => context.push(Routes.track)),
        t(Icons.headset_mic_outlined, 'Support', () => context.push(Routes.support)),
      ];
    }
    return [
      _card([
        t(Icons.receipt_long_rounded, 'My Orders', () => context.push(Routes.orders)),
        t(Icons.favorite_rounded, 'Wishlist', () => context.go(Routes.wishlist)),
        t(Icons.location_on_rounded, 'Addresses', () => context.push(Routes.addresses)),
        t(Icons.credit_card_rounded, 'Payment Methods', () => context.push(Routes.payments)),
        t(Icons.assignment_return_rounded, 'Returns & Refunds', () => context.push(Routes.returns)),
        t(Icons.headset_mic_rounded, 'Support', () => context.push(Routes.support)),
        t(Icons.settings_rounded, 'Settings', () => context.push(Routes.settings)),
      ]),
    ];
  }

  Widget _card(List<Widget> tiles) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(color: Color(0x14E62A78), blurRadius: 12, offset: Offset(0, 3)),
          ],
        ),
        child: Column(children: [
          for (var i = 0; i < tiles.length; i++) ...[
            if (i > 0) const Divider(height: 1, indent: 52, endIndent: 12),
            tiles[i],
          ],
        ]),
      );

  Widget _logout(BuildContext context, WidgetRef ref) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
        child: AppButton(
          label: 'Logout',
          outlined: true,
          icon: Icons.logout_rounded,
          onPressed: () async {
            final ok = await confirmDialog(context,
                title: 'Logout?', message: 'You can login again anytime.');
            if (ok) await ref.read(authProvider.notifier).logout();
          },
        ),
      );
}

// Keeps the User import used for documentation of the data type.
typedef ProfileUser = User;
