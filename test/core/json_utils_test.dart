import 'package:flutter_test/flutter_test.dart';
import 'package:akhi_lifestyle/core/utils/json_utils.dart';

void main() {
  group('numbers (backend may send Decimal strings)', () {
    test('asDouble', () {
      expect(asDouble(12), 12.0);
      expect(asDouble('12.50'), 12.5);
      expect(asDouble('oops'), 0);
      expect(asDouble(null, 7), 7);
    });
    test('asDoubleOrNull', () {
      expect(asDoubleOrNull(null), isNull);
      expect(asDoubleOrNull('3.5'), 3.5);
      expect(asDoubleOrNull('x'), isNull);
    });
    test('asInt', () {
      expect(asInt(4.9), 4);
      expect(asInt('15'), 15);
      expect(asInt('15.0'), 15);
      expect(asInt('x', 3), 3);
      expect(asInt(null), 0);
    });
    test('asIntOrNull', () {
      expect(asIntOrNull(null), isNull);
      expect(asIntOrNull('8'), 8);
      expect(asIntOrNull('x'), isNull);
    });
  });

  group('strings and bools', () {
    test('asStr / asStrOrNull', () {
      expect(asStr(null), '');
      expect(asStr(null, 'x'), 'x');
      expect(asStr(42), '42');
      expect(asStrOrNull(null), isNull);
      expect(asStrOrNull(1), '1');
    });
    test('asBool', () {
      expect(asBool(true), isTrue);
      expect(asBool(1), isTrue);
      expect(asBool(0), isFalse);
      expect(asBool('true'), isFalse);
      expect(asBool(null, true), isTrue);
    });
  });

  group('collections', () {
    test('asMap', () {
      expect(asMap({'a': 1}), {'a': 1});
      expect(asMap('nope'), isEmpty);
    });
    test('asMapList skips non-maps', () {
      expect(asMapList([{'a': 1}, 5, null, {'b': 2}]), [{'a': 1}, {'b': 2}]);
      expect(asMapList('x'), isEmpty);
    });
    test('asStrList', () {
      expect(asStrList([1, 'a']), ['1', 'a']);
      expect(asStrList(null), isEmpty);
    });
  });
}
