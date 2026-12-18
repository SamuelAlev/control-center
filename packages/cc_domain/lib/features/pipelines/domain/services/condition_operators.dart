import 'dart:convert';

/// The comparison operators a `pipeline.condition` predicate understands, in
/// the order the editor offers them. Named once because three places must
/// agree: the body that evaluates them, the validator that rejects an unknown
/// one and the editor that lists them.
const List<String> kConditionComparisonOps = [
  'exists',
  'notExists',
  'empty',
  'notEmpty',
  'equals',
  'notEquals',
  'contains',
  'gt',
  'lt',
];

/// The operators that read only the left operand.
const Set<String> kConditionUnaryOps = {
  'exists',
  'notExists',
  'empty',
  'notEmpty',
};

/// Whether [value] holds nothing to work on: null, blank text, an empty
/// collection, or text that is an empty JSON value (`[]`, `{}`, `null`, `""`).
///
/// What `exists` cannot say. A step that lists things prints `[]` when it
/// found none, and that is text, so it "exists"; routing on it would send a
/// run down the branch that works on the list with nothing in the list.
bool conditionValueIsEmpty(Object? value) {
  if (value == null) {
    return true;
  }
  if (value is Iterable) {
    return value.isEmpty;
  }
  if (value is Map) {
    return value.isEmpty;
  }
  if (value is! String) {
    return false;
  }
  final text = value.trim();
  if (text.isEmpty) {
    return true;
  }
  // Only text that can be an empty JSON value is worth parsing.
  if (text.length > 64 || !'[{n"'.contains(text[0])) {
    return false;
  }
  try {
    final decoded = jsonDecode(text);
    return decoded == null ||
        (decoded is String && decoded.trim().isEmpty) ||
        (decoded is Iterable && decoded.isEmpty) ||
        (decoded is Map && decoded.isEmpty);
  } on FormatException {
    return false;
  }
}
