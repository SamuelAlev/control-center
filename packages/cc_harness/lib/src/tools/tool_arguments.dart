/// The JSON type an optional tool argument must have when the caller sends it.
enum ArgShape {
  /// A JSON string.
  string,

  /// A JSON number.
  number,

  /// A JSON array.
  list,

  /// A JSON object.
  object,
}

/// The name of the first argument in [shapes] that [arguments] holds with
/// another JSON type, else null. An absent or null argument passes: these are
/// the optional ones, whose absence each tool already handles.
///
/// Arguments come from a model, so `arguments['limit'] as num?` is a
/// `TypeError` the moment it sends `"5"`. A tool asks this before its first
/// cast and refuses a named argument the way it refuses a missing required
/// one: `Missing or invalid argument: <name>`.
String? wrongArgumentType(
  Map<String, dynamic> arguments,
  Map<String, ArgShape> shapes,
) {
  for (final MapEntry(:key, value: shape) in shapes.entries) {
    final value = arguments[key];
    if (value == null) {
      continue;
    }
    final fits = switch (shape) {
      ArgShape.string => value is String,
      ArgShape.number => value is num,
      ArgShape.list => value is List,
      ArgShape.object => value is Map<String, dynamic>,
    };
    if (!fits) {
      return key;
    }
  }
  return null;
}
