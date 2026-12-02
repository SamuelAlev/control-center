/// Storage and domain kind of a workspace document.
enum DocumentKind {
  /// Rich Markdown text document edited with live Markdown styling.
  text,

  /// Excalidraw-compatible diagramming canvas serialized as `.markdraw`.
  canvas,

  /// Typed block document (reserved for Phase-0 Artifacts unification).
  blocks;

  /// Storage representation in SQLite / wire JSON.
  String get storageName => name;

  /// Parses a stored or wire [DocumentKind], defaulting to [text].
  static DocumentKind fromStorage(String? raw) => switch (raw) {
    'canvas' => DocumentKind.canvas,
    'blocks' => DocumentKind.blocks,
    _ => DocumentKind.text,
  };

  /// Parses strictly; returns null if [raw] is unrecognized.
  static DocumentKind? tryParse(String? raw) => switch (raw) {
    'text' => DocumentKind.text,
    'canvas' => DocumentKind.canvas,
    'blocks' => DocumentKind.blocks,
    _ => null,
  };
}
