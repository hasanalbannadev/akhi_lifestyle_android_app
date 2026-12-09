import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/features/cart/data/models/cart_model.dart';
import 'package:akhi_lifestyle/features/catalog/data/models/category_model.dart';
import 'package:akhi_lifestyle/features/catalog/data/models/product_model.dart';
import 'package:akhi_lifestyle/features/orders/data/models/order_model.dart';

void main() {
  group('ProductModel.fromJson', () {
    final json = {
      'id': 7,
      'category_id': '3',
      'name': 'Embroidered Kurti',
      'slug': 'embroidered-kurti',
      'price': '1250.00', // Decimal sent as a string
      'compare_at_price': 1800,
      'stock': 5,
      'images': [
        {'id': 1, 'url': '/uploads/a.jpg', 'sort_order': 0},
        {'id': 2, 'url': '/uploads/b.jpg', 'sort_order': 1},
      ],
      'colors': [
        {'id': 9, 'name': 'Pink', 'hex': '#E62A78', 'stock': 2, 'images': ['/uploads/c.jpg']},
      ],
      'free_delivery_methods': ['cod'],
    };

    test('parses numbers sent as strings', () {
      final p = ProductModel.fromJson(json);
      expect(p.id, 7);
      expect(p.categoryId, 3);
      expect(p.price, 1250.0);
      expect(p.compareAtPrice, 1800.0);
    });
    test('parses images, colours and free delivery', () {
      final p = ProductModel.fromJson(json);
      expect(p.images.length, 2);
      expect(p.mainImage, '/uploads/a.jpg');
      expect(p.colors.single.name, 'Pink');
      expect(p.colors.single.images, ['/uploads/c.jpg']);
      expect(p.freeDeliveryMethods, ['cod']);
      expect(p.inStock, isTrue);
    });
    test('survives a nearly empty payload', () {
      final p = ProductModel.fromJson({'id': 1, 'name': 'X', 'slug': 'x'});
      expect(p.price, 0);
      expect(p.compareAtPrice, isNull);
      expect(p.mainImage, isNull);
      expect(p.inStock, isFalse);
      expect(p.colors, isEmpty);
    });
    test('list() ignores junk', () {
      expect(ProductModel.list([{'id': 1, 'name': 'A', 'slug': 'a'}, 'junk']).length, 1);
      expect(ProductModel.list(null), isEmpty);
    });
  });

  test('CategoryModel.fromJson', () {
    final c = CategoryModel.fromJson({'id': 2, 'name': 'Women', 'slug': 'women', 'image_url': '/uploads/w.jpg'});
    expect(c.slug, 'women');
    expect(c.imageUrl, '/uploads/w.jpg');
    expect(c.parentId, isNull);
    expect(c.isActive, isTrue);
  });

  group('OrderModel', () {
    OrderModel order(Map<String, dynamic> extra) => OrderModel.fromJson({
          'order_no': 'AL123',
          'status': 'pending',
          'payment_method': 'cod',
          'payment_status': 'unpaid',
          'subtotal': '2000',
          'shipping_fee': '100',
          'discount': '0',
          'total': '2100',
          'ship_name': 'Hasan',
          'ship_phone': '01712345678',
          'ship_district': 'Dhaka',
          'ship_address': '123 Sweet Home',
          'created_at': '2025-07-12T10:00:00',
          ...extra,
        });

    test('parses totals and items', () {
      final o = order({
        'items': [
          {'name': 'Kurti', 'unit_price': '1000', 'quantity': 2, 'color_name': 'Pink'},
        ],
      });
      expect(o.total, 2100);
      expect(o.items.single.lineTotal, 2000);
      expect(o.items.single.colorName, 'Pink');
    });
    test('displayNo prefers the invoice number', () {
      expect(order({}).displayNo, 'AL123');
      expect(order({'invoice_no': 'INV-9'}).displayNo, 'INV-9');
      expect(order({'invoice_no': ''}).displayNo, 'AL123');
    });
    test('status helpers', () {
      expect(order({}).canCancel, isTrue);
      expect(order({'status': 'delivered'}).isDelivered, isTrue);
      expect(order({'status': 'cancelled'}).isClosed, isTrue);
    });
    test('payment helpers', () {
      expect(order({}).needsPayment, isFalse); // COD never needs online payment
      expect(order({'payment_method': 'bkash'}).needsPayment, isTrue);
      expect(order({'payment_method': 'bkash'}).isManualPay, isTrue);
      expect(order({'payment_method': 'sslcommerz'}).isManualPay, isFalse);
      expect(order({'payment_method': 'bkash', 'payment_status': 'paid'}).needsPayment, isFalse);
      expect(order({'payment_method': 'bkash', 'status': 'cancelled'}).needsPayment, isFalse);
    });
    test('shipLine joins address parts', () {
      expect(order({'ship_area': 'Mirpur'}).shipLine, '123 Sweet Home, Mirpur, Dhaka');
    });
    test('hasReturn follows return_info', () {
      expect(order({}).hasReturn, isFalse);
      expect(order({'return_info': {'s': 1}}).hasReturn, isTrue);
    });
  });

  group('cart parsing', () {
    test('cartViewFromJson', () {
      final v = cartViewFromJson({
        'items': [
          {'product_id': 1, 'name': 'Bag', 'slug': 'bag', 'unit_price': '850', 'quantity': 2, 'line_total': '1700'},
        ],
        'subtotal': '1700',
        'count': 2,
      });
      expect(v.items.single.lineTotal, 1700);
      expect(v.items.single.inStock, isTrue);
      expect(v.count, 2);
    });
    test('cartViewFromJson tolerates null', () {
      expect(cartViewFromJson(null).items, isEmpty);
      expect(cartViewFromJson(null).subtotal, 0);
    });
    test('cartSummaryFromJson keeps shipping null until a district is chosen', () {
      final s = cartSummaryFromJson({
        'subtotal': '2000',
        'discount': '100',
        'total': '1900',
        'count': 2,
        'free_by_method': {'cod': true, 'bkash': false},
      });
      expect(s.shippingFee, isNull);
      expect(s.freeByMethod, {'cod': true, 'bkash': false});
      expect(s.total, 1900);
    });
  });
}
