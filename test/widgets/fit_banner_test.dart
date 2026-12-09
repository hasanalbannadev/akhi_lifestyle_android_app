import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/features/home/presentation/widgets/fit_banner.dart';
import '../helpers/pump_app.dart';

void main() {
  testWidgets('shows badge and button, keeps the banner ratio', (tester) async {
    await pumpApp(
      tester,
      const SizedBox(
        width: 400,
        child: FitBanner(image: null, button: 'Shop now', badge: '20% OFF', ratio: 4 / 1, margin: EdgeInsets.zero),
      ),
    );
    expect(find.text('Shop now'), findsOneWidget);
    expect(find.text('20% OFF'), findsOneWidget);
    expect(tester.getSize(find.byType(AspectRatio)).aspectRatio, closeTo(4, .01));
  });

  testWidgets('no button text means no button pill', (tester) async {
    await pumpApp(tester, const SizedBox(width: 400, child: FitBanner(image: null)));
    expect(find.byType(Text), findsNothing);
  });
}
