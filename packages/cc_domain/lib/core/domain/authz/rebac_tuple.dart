import 'package:cc_domain/core/domain/authz/rebac_ref.dart';

/// A single Zanzibar-inspired relationship tuple stored in `rebac_tuples`.
///
/// Represents `(object, relation, subject)` inside [workspaceId].
class RebacTuple {
  /// Creates a [RebacTuple].
  RebacTuple({
    required this.workspaceId,
    required this.object,
    required this.relation,
    required this.subject,
    this.grantedBy,
    required this.createdAt,
  }) {
    if (workspaceId.trim().isEmpty) {
      throw ArgumentError.value(workspaceId, 'workspaceId', 'Must not be empty');
    }
    if (relation.trim().isEmpty) {
      throw ArgumentError.value(relation, 'relation', 'Must not be empty');
    }
  }

  /// Owning workspace.
  final String workspaceId;

  /// Target resource (e.g. `document:<id>`, `space:<id>`).
  final RebacObject object;

  /// Direct relation name (`owner`, `editor`, `viewer`, `parent`, ...).
  final String relation;

  /// Granted principal or userset (`user:<id>`, `workspace:<id>#member`, etc.).
  final RebacSubject subject;

  /// Principal string that created this grant, if recorded.
  final String? grantedBy;

  /// When this tuple was created.
  final DateTime createdAt;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RebacTuple &&
          runtimeType == other.runtimeType &&
          workspaceId == other.workspaceId &&
          object == other.object &&
          relation == other.relation &&
          subject == other.subject &&
          grantedBy == other.grantedBy &&
          createdAt == other.createdAt;

  @override
  int get hashCode => Object.hash(
    workspaceId,
    object,
    relation,
    subject,
    grantedBy,
    createdAt,
  );
}

/// One expanded ReBAC grant entry (direct or inherited along a parent edge).
class RebacGrantView {
  /// Creates a [RebacGrantView].
  const RebacGrantView({
    required this.tuple,
    this.inherited = false,
    this.sourceObject,
    this.sourceTitle,
  });

  /// Underlying ReBAC tuple.
  final RebacTuple tuple;

  /// True when inherited from an ancestor/parent object.
  final bool inherited;

  /// Source object when [inherited] is true.
  final RebacObject? sourceObject;

  /// Optional display title of [sourceObject].
  final String? sourceTitle;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RebacGrantView &&
          runtimeType == other.runtimeType &&
          tuple == other.tuple &&
          inherited == other.inherited &&
          sourceObject == other.sourceObject &&
          sourceTitle == other.sourceTitle;

  @override
  int get hashCode =>
      Object.hash(tuple, inherited, sourceObject, sourceTitle);
}
