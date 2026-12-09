import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/core/widgets/empty_state.dart';
import 'package:akhi_lifestyle/core/widgets/price_tag.dart';
import 'package:akhi_lifestyle/core/widgets/section_header.dart';
import 'package:akhi_lifestyle/core/widgets/star_rating.dart';
import '../helpers/pump_app.dart';

void main() {
  group('PriceTag', () {
    testWidgets('shows only the price without a discount', (tester) async {
      await pumpApp(tester, const PriceTag(price: 850));
      expect(find.text('৳850'), findsOneWidget);
      expect(find.textContaining('%'), findsNothing);
    });

    testWidgets('shows struck-through compare price and percent off', (tester) async {
      await pumpApp(tester, const PriceTag(price: 1250, compareAt: 1800));
      expect(find.text('৳1,250'), findsOneWidget);
      expect(find.text('৳1,800'), findsOneWidget);
      expect(find.text('-31%'), findsOneWidget);
      final old = tester.widget<Text>(find.text('৳1,800'));
      expect(old.style?.decoration, TextDecoration.lineThrough);
    });
  });

  group('SectionHeader', () {
    testWidgets('renders the title and hides See All without a callback', (tester) async {
      await pumpApp(tester, const SectionHeader(title: 'Best Seller'));
      expect(find.text('Best Seller'), findsOneWidget);
      expect(find.text('See All →'), findsNothing);
    });

    testWidgets('See All is tappable', (tester) async {
      var taps = 0;
      await pumpApp(tester, SectionHeader(title: 'Best Seller', onSeeAll: () => taps++));
      await tester.tap(find.text('See All →'));
      expect(taps, 1);
    });
  });

  group('EmptyState', () {
    testWidgets('shows title, subtitle and an action', (tester) async {
      var taps = 0;
      await pumpApp(
        tester,
        EmptyState(
          icon: Icons.favorite_border_rounded,
          title: 'Your wishlist is empty',
          subtitle: 'Save items you love.',
          actionLabel: 'Continue Shopping',
          onAction: () => taps++,
        ),
      );
      expect(find.text('Your wishlist is empty'), findsOneWidget);
      expect(find.text('Save items you love.'), findsOneWidget);
      await tester.tap(find.text('Continue Shopping'));
      expect(taps, 1);
    });

    testWidgets('has no button when no action is given', (tester) async {
      await pumpApp(tester, const EmptyState(icon: Icons.inbox, title: 'Nothing here'));
      expect(find.byType(ElevatedButton), findsNothing);
    });
  });

  testWidgets('StarRating draws five stars', (tester) async {
    await pumpApp(tester, const StarRating(4.5));
    expect(find.byType(Icon), findsNWidgets(5));
  });
}
