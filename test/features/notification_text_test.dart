import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/features/notifications/data/notif_source.dart';

void main() {
  group('orderNotifText', () {
    test('known statuses', () {
      expect(orderNotifText('AL123', 'shipped'), 'Your order #AL123 is shipped!');
      expect(orderNotifText('AL123', 'delivered'), 'Your order #AL123 is delivered');
      expect(orderNotifText('AL123', 'cancelled'), 'Your order #AL123 was cancelled');
    });
    test('unknown status falls back to a readable sentence', () {
      expect(orderNotifText('AL1', 'on_hold'), 'Your order #AL1 is on hold');
    });
  });

  group('returnNotifText', () {
    test('known statuses', () {
      expect(returnNotifText('approved'), 'Return request approved');
      expect(returnNotifText('refunded'), 'Refund completed');
    });
    test('unknown status', () {
      expect(returnNotifText('in_review'), 'Return request in review');
    });
  });

  group('notifId', () {
    test('is stable for the same key', () {
      expect(notifId('o:AL123'), notifId('o:AL123'));
    });
    test('is positive and differs between keys', () {
      expect(notifId('o:AL123'), greaterThan(0));
      expect(notifId('o:AL123'), isNot(notifId('o:AL124')));
      expect(notifId('support'), greaterThan(0));
    });
  });
}
