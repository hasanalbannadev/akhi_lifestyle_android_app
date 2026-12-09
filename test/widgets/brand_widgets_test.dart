import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/core/config/app_config.dart';
import 'package:akhi_lifestyle/core/widgets/app_logo.dart';
import 'package:akhi_lifestyle/core/widgets/hanger_icon.dart';
import 'package:akhi_lifestyle/features/cart/presentation/widgets/apply_pill.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/widgets/pay_logos.dart';
import 'package:akhi_lifestyle/features/checkout/presentation/widgets/success_badge.dart';
import 'package:akhi_lifestyle/features/onboarding/presentation/widgets/onboarding_page.dart';
import '../helpers/pump_app.dart';

void main() {
  group('AppLogo', () {
    testWidgets('stacks "Akhi" over "Lifestyle" with the hanger mark', (tester) async {
      await pumpApp(tester, const AppLogo());
      expect(find.text('Akhi'), findsOneWidget);
      expect(find.text('Lifestyle'), findsOneWidget);
      expect(find.byType(HangerIcon), findsOneWidget);
      expect(find.text(AppConfig.tagline), findsNothing);
    });

    testWidgets('light variant (splash) also shows the tagline', (tester) async {
      await pumpApp(tester, const AppLogo(light: true));
      expect(find.text(AppConfig.tagline), findsOneWidget);
    });

    testWidgets('showText: false renders only the mark', (tester) async {
      await pumpApp(tester, const AppLogo(showText: false));
      expect(find.text('Akhi'), findsNothing);
      expect(find.byType(HangerIcon), findsOneWidget);
    });
  });

  group('Onboarding', () {
    test('has four pages like the design (four dots)', () {
      expect(kOnboardingPages.length, 4);
      expect(kOnboardingPages.first.title, 'Trendy Fashion\nJust for You');
      expect(kOnboardingPages.first.image, isNotNull);
    });

    testWidgets('page shows its title and subtitle', (tester) async {
      await pumpApp(
        tester,
        SizedBox(
          height: 600,
          width: 360,
          child: OnboardingPage(data: kOnboardingPages[1]),
        ),
      );
      expect(find.text('Fast & Safe\nDelivery'), findsOneWidget);
      expect(find.textContaining('Track every order'), findsOneWidget);
    });
  });

  testWidgets('ApplyPill fires and shows a spinner while busy', (tester) async {
    var taps = 0;
    await pumpApp(tester, ApplyPill(onTap: () => taps++));
    await tester.tap(find.text('Apply'));
    expect(taps, 1);

    await pumpApp(tester, ApplyPill(onTap: () => taps++, busy: true));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.tap(find.byType(ElevatedButton));
    expect(taps, 1);
  });

  testWidgets('SuccessBadge shows the check mark', (tester) async {
    await pumpApp(tester, const SuccessBadge());
    expect(find.byIcon(Icons.check_rounded), findsOneWidget);
  });

  group('PayLogo', () {
    testWidgets('known brands render something', (tester) async {
      await pumpApp(
        tester,
        const Column(children: [
          PayLogo('bkash bKash'),
          PayLogo('nagad Nagad'),
          PayLogo('sslcommerz'),
        ]),
      );
      expect(find.byIcon(Icons.send_rounded), findsOneWidget); // bKash
      expect(find.text('N'), findsOneWidget); // Nagad
      expect(find.text('VISA'), findsOneWidget); // SSLCommerz cards
    });

    testWidgets('cash on delivery has no logo', (tester) async {
      await pumpApp(tester, const PayLogo('cod'));
      expect(find.byType(Icon), findsNothing);
    });
  });
}
