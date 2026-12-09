import 'package:cc_harness/tools.dart';
import 'package:test/test.dart';

void main() {
  group('wrongArgumentType', () {
    const shapes = {
      's': ArgShape.string,
      'n': ArgShape.number,
      'l': ArgShape.list,
      'o': ArgShape.object,
    };

    test('passes absent, null and well-typed arguments', () {
      expect(wrongArgumentType(const {}, shapes), isNull);
      expect(wrongArgumentType(const {'s': null, 'n': null}, shapes), isNull);
      expect(
        wrongArgumentType(const {
          's': 'x',
          'n': 1.5,
          'l': [1],
          'o': {'k': 'v'},
        }, shapes),
        isNull,
      );
    });

    test('names the first wrong-typed argument', () {
      for (final (key, value) in [('s', 1), ('n', '1'), ('l', 'a'), ('o', 1)]) {
        expect(wrongArgumentType({key: value}, shapes), key);
      }
    });

    test('ignores arguments it was not asked about', () {
      expect(wrongArgumentType(const {'other': 1}, shapes), isNull);
    });
  });
}
