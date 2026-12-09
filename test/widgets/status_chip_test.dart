import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/core/theme/app_colors.dart';
import 'package:akhi_lifestyle/core/widgets/status_chip.dart';
import '../helpers/pump_app.dart';

Color? _bg(WidgetTester t, String label) {
  final box = t.widget<Container>(
      find.ancestor(of: find.text(label), matching: find.byType(Container)).first);
  return (box.decoration as BoxDecoration).color;
}

Color? _fg(WidgetTester t, String label) =>
    t.widget<Text>(find.text(label)).style?.color;

void main() {
  testWidgets('pending is orange, shipped is blue, delivered is green', (tester) async {
    await pumpApp(
      tester,
      Column(children: [
        StatusChip.status('pending'),
        StatusChip.status('shipped'),
        StatusChip.status('delivered'),
      ]),
    );
    expect(_bg(tester, 'Pending'), AppColors.warningSoft);
    expect(_fg(tester, 'Pending'), AppColors.warning);
    expect(_bg(tester, 'Shipped'), AppColors.infoSoft);
    expect(_fg(tester, 'Shipped'), AppColors.info);
    expect(_bg(tester, 'Delivered'), AppColors.successSoft);
    expect(_fg(tester, 'Delivered'), AppColors.success);
  });

  testWidgets('failure states are red', (tester) async {
    await pumpApp(tester, StatusChip.status('cancelled'));
    expect(_bg(tester, 'Cancelled'), AppColors.dangerSoft);
  });

  testWidgets('payment and return statuses get readable labels', (tester) async {
    await pumpApp(
      tester,
      Column(children: [
        StatusChip.status('pending_verification'),
        StatusChip.status('pickup'),
      ]),
    );
    expect(find.text('Verifying'), findsOneWidget);
    expect(find.text('Pickup in progress'), findsOneWidget);
  });

  testWidgets('unknown status is prettified with the default pink look', (tester) async {
    await pumpApp(tester, StatusChip.status('on_hold'));
    expect(find.text('On hold'), findsOneWidget);
    expect(_bg(tester, 'On hold'), AppColors.pinkBg);
  });

  testWidgets('custom label overrides the mapped text', (tester) async {
    await pumpApp(tester, StatusChip.status('paid', label: 'Payment done'));
    expect(find.text('Payment done'), findsOneWidget);
  });
}
