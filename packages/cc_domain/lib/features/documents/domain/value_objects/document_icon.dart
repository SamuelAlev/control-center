/// Custom icon or emoji badge displayed beside a document's title.
class DocumentIcon {
  /// Creates a [DocumentIcon].
  DocumentIcon({
    required this.type,
    required this.value,
    this.color,
  }) {
    if (type != 'icon' && type != 'emoji') {
      throw ArgumentError.value(type, 'type', 'Must be "icon" or "emoji"');
    }
    if (value.trim().isEmpty) {
      throw ArgumentError.value(value, 'value', 'Must not be empty');
    }
  }

  /// `'icon'` (named vector icon key) or `'emoji'` (Unicode grapheme).
  final String type;

  /// Icon key (e.g. `'fileText'`, `'rocket'`) or emoji character.
  final String value;

  /// Optional color key (e.g. `'accent'`, `'blue'`, `'green'`).
  final String? color;

  /// Serializes to JSON.
  Map<String, dynamic> toJson() => {
    'type': type,
    'value': value,
    if (color != null && color!.isNotEmpty) 'color': color,
  };

  /// Parses from JSON, returning null when invalid or absent.
  static DocumentIcon? tryFromJson(Object? raw) {
    if (raw is! Map) {
      return null;
    }
    final type = raw['type'] as String?;
    final value = raw['value'] as String?;
    if ((type != 'icon' && type != 'emoji') ||
        value == null ||
        value.trim().isEmpty) {
      return null;
    }
    final color = raw['color'] as String?;
    return DocumentIcon(
      type: type!,
      value: value,
      color: (color == null || color.isEmpty) ? null : color,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocumentIcon &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          value == other.value &&
          color == other.color;

  @override
  int get hashCode => Object.hash(type, value, color);
}
