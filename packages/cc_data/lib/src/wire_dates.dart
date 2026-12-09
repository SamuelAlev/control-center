/// Wire timestamp decoding shared by the RPC repositories.
///
/// The server sends timestamps as ISO-8601 strings. The throwing forms are
/// for rows decoded through `decodeRows`: a string that is not a date is a
/// bad row (a [FormatException]), and it is dropped there.
library;

/// [raw] parsed as a date, or the epoch when the field is absent or not a
/// string. Throws [FormatException] on a string that is not a date.
DateTime wireDateOrEpoch(Object? raw) => raw is String
    ? DateTime.parse(raw)
    : DateTime.fromMillisecondsSinceEpoch(0);

/// [raw] parsed as a date, or null when the field is absent or not a string.
/// Throws [FormatException] on a string that is not a date.
DateTime? wireDateOrNull(Object? raw) =>
    raw is String ? DateTime.parse(raw) : null;

/// [raw] parsed as a date, or null when it is absent, not a string, or not a
/// date.
DateTime? tryWireDate(Object? raw) =>
    raw is String ? DateTime.tryParse(raw) : null;
