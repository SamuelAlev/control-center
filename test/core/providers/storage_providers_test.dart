import 'package:control_center/core/providers/storage_providers.dart';
import 'package:flutter_test/flutter_test.dart';

/// A preferences facade over a raw backing whose [key] holds [raw] exactly as
/// a hand-edited store (localStorage, defaults, registry) could hold it.
AppPreferences _withRaw(String key, String raw) =>
    AppPreferences(InMemoryStorage()..set(key, raw));

void main() {
  group('AppPreferences.getStringList', () {
    test('round-trips a written list', () async {
      final prefs = AppPreferences.inMemory();
      await prefs.setStringList('k', ['a', 'b']);
      expect(prefs.getStringList('k'), ['a', 'b']);
    });

    test('is null when the key is absent', () {
      expect(AppPreferences.inMemory().getStringList('k'), isNull);
    });

    test('reads a value that is not JSON as absent', () {
      expect(_withRaw('k', 'not json [').getStringList('k'), isNull);
    });

    test('reads a JSON value that is not an array as absent', () {
      expect(_withRaw('k', '{"a": 1}').getStringList('k'), isNull);
      expect(_withRaw('k', '"a"').getStringList('k'), isNull);
    });

    test('skips array elements that are not strings', () {
      expect(_withRaw('k', '["a", 1, null, "b"]').getStringList('k'), [
        'a',
        'b',
      ]);
    });
  });
}
