import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/core/widgets/app_button.dart';
import 'package:akhi_lifestyle/features/orders/data/models/order_model.dart';
import 'package:akhi_lifestyle/features/orders/presentation/widgets/order_card.dart';
import 'package:akhi_lifestyle/features/orders/presentation/widgets/order_timeline.dart';
import '../helpers/pump_app.dart';

OrderModel _order(String status) => OrderModel.fromJson({
      'order_no': 'AL123',
      'status': status,
      'payment_method': 'cod',
      'payment_status': 'unpaid',
      'subtotal': 2000,
      'shipping_fee': 100,
      'discount': 0,
      'total': 2100,
      'ship_name': 'Hasan',
      'ship_phone': '01712345678',
      'ship_district': 'Dhaka',
      'ship_address': '123 Sweet Home',
      'created_at': '2025-07-12T10:00:00',
    });

void main() {
  group('OrderCard', () {
    testWidgets('an open order shows progress and a Track Order button', (tester) async {
      await pumpApp(tester, SizedBox(width: 360, child: OrderCard(_order('shipped'))));
      expect(find.text('#AL123'), findsOneWidget);
      expect(find.text('Shipped'), findsWidgets); // status chip (+ timeline label)
      expect(find.text('Track Order'), findsOneWidget);
      expect(find.byType(OrderTimeline), findsOneWidget);
      expect(find.textContaining('৳2,100'), findsOneWidget);
      expect(find.textContaining('12 Jul, 2025'), findsOneWidget);
    });

    testWidgets('a delivered order shows View Details and no timeline', (tester) async {
      await pumpApp(tester, SizedBox(width: 360, child: OrderCard(_order('delivered'))));
      expect(find.text('View Details'), findsOneWidget);
      expect(find.text('Track Order'), findsNothing);
      expect(find.byType(OrderTimeline), findsNothing);
      final btn = tester.widget<AppButton>(find.byType(AppButton));
      expect(btn.neutral, isTrue);
    });
  });

  group('OrderTimeline', () {
    testWidgets('compact row shows the four design steps', (tester) async {
      await pumpApp(
        tester,
        const SizedBox(width: 340, child: OrderTimeline(status: 'shipped', compact: true)),
      );
      for (final l in ['Confirmed', 'Packed', 'Shipped', 'Delivered']) {
        expect(find.text(l), findsOneWidget);
      }
      // confirmed, packed and shipped are done -> three check marks
      expect(find.byIcon(Icons.check), findsNWidgets(3));
    });

    testWidgets('a pending order has no completed step in the compact row', (tester) async {
      await pumpApp(
        tester,
        const SizedBox(width: 340, child: OrderTimeline(status: 'pending', compact: true)),
      );
      expect(find.byIcon(Icons.check), findsNothing);
    });

    testWidgets('vertical timeline lists every step with its description', (tester) async {
      await pumpApp(tester, const OrderTimeline(status: 'processing'));
      expect(find.text('Placed'), findsOneWidget);
      expect(find.text('We received your order'), findsOneWidget);
      expect(find.text('Handed over to the courier'), findsOneWidget);
      // placed, confirmed, packed done
      expect(find.byIcon(Icons.check), findsNWidgets(3));
    });
  });
}
