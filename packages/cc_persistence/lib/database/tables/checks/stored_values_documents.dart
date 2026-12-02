/// Check-constraint value lists for document & ReBAC tables.
abstract final class DocumentsStoredValues {
  /// Valid `documents.kind` values.
  static const List<String> documentKind = ['text', 'canvas', 'blocks'];

  /// Valid `documents.created_by_type` / `updated_by_type` values.
  static const List<String> principalKind = ['user', 'agent', 'system'];

  /// Valid `documents.icon_type` values (when non-null).
  static const List<String> iconType = ['icon', 'emoji'];
}
