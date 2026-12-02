/// Evaluated permissions on a document in the Zanzibar ReBAC schema.
enum DocumentPermission {
  /// Read metadata, content, revisions, and grants.
  view,

  /// Edit title, content, icon, parent, or restore revisions.
  edit,

  /// Grant or revoke ReBAC tuples on the document.
  share,

  /// Soft-delete, restore from trash, or permanently delete.
  delete;

  /// Parses from wire string, or null if unrecognized.
  static DocumentPermission? tryParse(String? raw) => switch (raw) {
    'view' => DocumentPermission.view,
    'edit' => DocumentPermission.edit,
    'share' => DocumentPermission.share,
    'delete' => DocumentPermission.delete,
    _ => null,
  };
}

/// Stored direct relation names on `document` objects in `rebac_tuples`.
enum DocumentRelation {
  /// Full control (`view`, `edit`, `share`, `delete`).
  owner,

  /// Read and modify content (`view`, `edit`).
  editor,

  /// Read-only access (`view`).
  viewer,

  /// Structural parent document edge (`edit` and `view` inherit from parent).
  parent;

  /// Storage name in `rebac_tuples.relation`.
  String get storageName => name;

  /// Parses a stored relation string, or null if unknown.
  static DocumentRelation? tryFromStorage(String? raw) => switch (raw) {
    'owner' => DocumentRelation.owner,
    'editor' => DocumentRelation.editor,
    'viewer' => DocumentRelation.viewer,
    'parent' => DocumentRelation.parent,
    _ => null,
  };

  /// Assignable sharing roles (excludes structural `parent`).
  static const List<DocumentRelation> shareableRoles = [
    DocumentRelation.viewer,
    DocumentRelation.editor,
    DocumentRelation.owner,
  ];
}
