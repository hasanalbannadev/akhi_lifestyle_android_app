import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/features/catalog/domain/entities/product.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/return_policy_tile.dart';
import 'package:akhi_lifestyle/features/product/presentation/widgets/share_button.dart';
import '../helpers/pump_app.dart';

void main() {
  test('share message holds the product name and its website link', () {
    const p = Product(id: 1, name: 'Red Bag', slug: 'red-bag', price: 850, stock: 3);
    final m = ShareButton.message(p);
    expect(m, contains('Red Bag'));
    expect(m, endsWith('/product/red-bag'));
  });

  testWidgets('return policy opens to show the three website rules', (tester) async {
    await pumpApp(tester, const ReturnPolicyTile());
    expect(find.text('Return Policy'), findsOneWidget);
    await tester.tap(find.text('Return Policy'));
    await tester.pumpAndSettle();
    for (final r in ReturnPolicyTile.rules) {
      expect(find.text(r), findsOneWidget);
    }
  });
}
