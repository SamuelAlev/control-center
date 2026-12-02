// The `@[doc:<id>:<label>]` reference: one vocabulary, shared by both ends.
//
// The composer's document mention writes it into the message, the sent
// message stores it verbatim, every client draws it as a chip, and the SERVER
// reads it back to hand the agent the document a person pointed at. All of
// them have to agree on the same characters, so the grammar lives here, beside
// the `@[file:…]` reference, rather than in the widget that typed it first.
//
// The label is the title at the moment of the mention, with `]` taken out and
// `:` turned into a space so the token stays parseable. It is a display
// string only: the id is what anything resolves, and only after checking the
// reader may see that document.
library;

/// Matches one `@[doc:<id>:<label>]` reference: group 1 is the id, group 2 the
/// label.
final RegExp docRefPattern = RegExp(r'@\[doc:([^:\]]+):([^\]]+)\]');

/// Builds the reference token for document [id] titled [title].
///
/// A title made only of characters the token cannot carry falls back to the
/// id, so the token is always one [docRefPattern] matches.
String docRefToken(String id, String title) {
  final cleaned = title.replaceAll(']', '').replaceAll(':', ' ');
  return '@[doc:$id:${cleaned.trim().isEmpty ? id : cleaned}]';
}

/// One document reference found in message text.
class DocRefMatch {
  /// Creates a [DocRefMatch].
  DocRefMatch({
    required this.id,
    required this.label,
    required this.start,
    required this.end,
  }) {
    if (id.isEmpty) {
      throw ArgumentError.value(id, 'id', 'must not be empty');
    }
    if (start < 0 || end <= start) {
      throw ArgumentError('Invalid range $start..$end');
    }
  }

  /// The referenced document's id.
  final String id;

  /// The title captured when the reference was written.
  final String label;

  /// Index of the token's first character.
  final int start;

  /// Index just past the token's last character.
  final int end;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DocRefMatch &&
          id == other.id &&
          label == other.label &&
          start == other.start &&
          end == other.end;

  @override
  int get hashCode => Object.hash(id, label, start, end);
}

/// Every document reference in [text], in order.
List<DocRefMatch> findDocRefs(String text) {
  if (!text.contains('@[doc:')) {
    return const [];
  }
  return [
    for (final m in docRefPattern.allMatches(text))
      DocRefMatch(
        id: m.group(1)!,
        label: m.group(2)!,
        start: m.start,
        end: m.end,
      ),
  ];
}
