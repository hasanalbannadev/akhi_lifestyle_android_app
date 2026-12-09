import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/features/splash/presentation/widgets/splash_logo.dart';
import '../helpers/pump_app.dart';

void main() {
  testWidgets('splash shows the real logo asset in a circle', (tester) async {
    await pumpApp(tester, const SplashLogo());
    await tester.pump(const Duration(milliseconds: 800)); // finish the entrance
    final img = tester.widget<Image>(find.byType(Image));
    expect((img.image as AssetImage).assetName, 'assets/images/logo_circle.png');
    expect(find.byType(ClipOval), findsOneWidget);
    expect(tester.getSize(find.byType(SplashLogo)), const Size(200, 200));
  });
}
