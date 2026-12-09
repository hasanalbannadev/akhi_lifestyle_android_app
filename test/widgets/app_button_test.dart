import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import '../helpers/pump_app.dart';

void main() {
  testWidgets('primary button shows its label and fires onPressed', (tester) async {
    var taps = 0;
    await pumpApp(tester, AppButton(label: 'Send OTP', onPressed: () => taps++));
    expect(find.text('Send OTP'), findsOneWidget);
    expect(find.byType(ElevatedButton), findsOneWidget);
    await tester.tap(find.text('Send OTP'));
    expect(taps, 1);
  });

  testWidgets('disabled button ignores taps', (tester) async {
    await pumpApp(tester, const AppButton(label: 'Place Order', onPressed: null));
    final b = tester.widget<ElevatedButton>(find.byType(ElevatedButton));
    expect(b.onPressed, isNull);
  });

  testWidgets('loading shows a spinner and blocks taps', (tester) async {
    var taps = 0;
    await pumpApp(
        tester, AppButton(label: 'Pay', loading: true, onPressed: () => taps++));
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Pay'), findsNothing);
    await tester.tap(find.byType(ElevatedButton));
    expect(taps, 0);
  });

  testWidgets('outlined and neutral variants use OutlinedButton', (tester) async {
    await pumpApp(
      tester,
      Column(children: [
        AppButton(label: 'Secondary', outlined: true, onPressed: () {}),
        AppButton(label: 'Continue Shopping', neutral: true, onPressed: () {}),
      ]),
    );
    expect(find.byType(OutlinedButton), findsNWidgets(2));
    expect(find.byType(ElevatedButton), findsNothing);
  });

  testWidgets('icon is rendered next to the label', (tester) async {
    await pumpApp(
        tester, AppButton(label: 'Add to Cart', icon: Icons.shopping_bag_outlined, neutral: true, onPressed: () {}));
    expect(find.byIcon(Icons.shopping_bag_outlined), findsOneWidget);
    expect(find.text('Add to Cart'), findsOneWidget);
  });
}
