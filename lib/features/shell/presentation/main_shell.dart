import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/features/cart/presentation/providers/cart_provider.dart';

/// Bottom navigation: Home · Category · Cart · Wishlist · Profile.
class MainShell extends ConsumerWidget {
  const MainShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(cartCountProvider);
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        height: 64,
        selectedIndex: navigationShell.currentIndex,
        onDestinationSelected: (i) =>
            navigationShell.goBranch(i, initialLocation: i == navigationShell.currentIndex),
        destinations: [
          const NavigationDestination(
              icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home_rounded), label: 'Home'),
          const NavigationDestination(
              icon: Icon(Icons.apps_rounded), selectedIcon: Icon(Icons.apps_rounded), label: 'Category'),
          NavigationDestination(
            icon: Badge(
                isLabelVisible: count > 0,
                backgroundColor: AppColors.primary,
                label: Text('$count'),
                child: const Icon(Icons.shopping_cart_outlined)),
            selectedIcon: Badge(
                isLabelVisible: count > 0,
                backgroundColor: AppColors.primary,
                label: Text('$count'),
                child: const Icon(Icons.shopping_cart_rounded)),
            label: 'Cart',
          ),
          const NavigationDestination(
              icon: Icon(Icons.favorite_border_rounded), selectedIcon: Icon(Icons.favorite_rounded), label: 'Wishlist'),
          const NavigationDestination(
              icon: Icon(Icons.person_outline_rounded), selectedIcon: Icon(Icons.person_rounded), label: 'Profile'),
        ],
      ),
    );
  }
}
