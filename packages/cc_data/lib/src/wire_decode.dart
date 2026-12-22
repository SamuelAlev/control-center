/// Wire→entity decode helpers.
///
/// Decode row-by-row and drop failures: a throw inside `stream.map` errors the
/// whole stream (blank list). Prefer a short list over a dead subscription.
library;

import 'dart:developer' as developer;

import 'package:cc_domain/core/domain/value_objects/run_settings.dart';

/// Decodes [rows] with [decode], dropping any row that will not decode.
///
/// [what] names the entity in the diagnostic. [ArgumentError],
/// [FormatException] and [TypeError] (a wire field cast to a type it does not
/// hold) are treated as "this row is bad" — anything else is a programming
/// error in the decoder itself and is rethrown, because swallowing it would
/// turn a bug into a permanently short list.
List<T> decodeRows<T>(
  Iterable<Map<String, dynamic>> rows,
  T Function(Map<String, dynamic> row) decode, {
  required String what,
}) {
  final out = <T>[];
  var dropped = 0;
  Object? firstError;
  for (final row in rows) {
    try {
      out.add(decode(row));
    } on ArgumentError catch (e) {
      dropped += 1;
      firstError ??= e;
    } on FormatException catch (e) {
      dropped += 1;
      firstError ??= e;
    } on TypeError catch (e) {
      dropped += 1;
      firstError ??= e;
    }
  }
  if (dropped > 0) {
    developer.log(
      'dropped $dropped malformed $what row(s) from the wire: $firstError',
      name: 'cc_data',
      level: 900, // WARNING
    );
  }
  return out;
}

/// The [RunSettings] a wire field carries (`RunSettings.toJson()`), or null
/// when the field is absent, not an object or names no adapter or model.
RunSettings? runSettingsFromWire(Object? raw) =>
    raw is Map ? RunSettings.tryFromJson(raw.cast<String, dynamic>()) : null;

/// The string list a wire field carries, or null when the field is absent or
/// not a list (null and `[]` mean different things for a skill selection).
List<String>? stringListOrNull(Object? raw) =>
    raw is List ? raw.whereType<String>().toList(growable: false) : null;
