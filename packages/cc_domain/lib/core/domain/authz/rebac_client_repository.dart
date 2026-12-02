import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_permission.dart';

/// Live watch state for Zanzibar ReBAC grants on a resource.
class RebacGrantsWatchState {
  /// Creates a [RebacGrantsWatchState].
  const RebacGrantsWatchState({
    this.grants = const [],
    this.denied = false,
  });

  /// Visible grants (direct and inherited).
  final List<RebacGrantView> grants;

  /// True if the caller lost access to view grants.
  final bool denied;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! RebacGrantsWatchState ||
        runtimeType != other.runtimeType ||
        denied != other.denied ||
        grants.length != other.grants.length) {
      return false;
    }
    for (var i = 0; i < grants.length; i++) {
      if (grants[i] != other.grants[i]) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(denied, Object.hashAll(grants));
}

/// Live watch state for a document's Zanzibar ReBAC grants.
class DocumentGrantsWatchState {
  /// Creates a [DocumentGrantsWatchState].
  const DocumentGrantsWatchState({
    this.grants = const [],
    this.denied = false,
  });

  /// Visible grants (direct and inherited).
  final List<DocumentGrantView> grants;

  /// True if the caller lost access to view grants.
  final bool denied;

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! DocumentGrantsWatchState ||
        runtimeType != other.runtimeType ||
        denied != other.denied ||
        grants.length != other.grants.length) {
      return false;
    }
    for (var i = 0; i < grants.length; i++) {
      if (grants[i] != other.grants[i]) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(denied, Object.hashAll(grants));
}

/// Client-side workspace-bound Zanzibar ReBAC permissions repository port
/// implemented by `cc_data` over JSON-RPC (`rebac.*`).
abstract interface class RebacClientRepository {
  /// Checks whether [subject] (defaulting to the current caller) holds
  /// [permission] on [object].
  Future<bool> check({
    required RebacObject object,
    required String permission,
    RebacSubject? subject,
  });

  /// Lists direct and inherited grants on any [object].
  Future<List<RebacGrantView>> listObjectGrants(RebacObject object);

  /// Grants [relation] on [object] to [subject].
  Future<void> grantObject({
    required RebacObject object,
    required String relation,
    required RebacSubject subject,
  });

  /// Revokes [relation] on [object] from [subject].
  Future<void> revokeObject({
    required RebacObject object,
    required String relation,
    required RebacSubject subject,
  });

  /// Subscribes to grants on any [object].
  Stream<RebacGrantsWatchState> watchObjectGrants(RebacObject object);

  /// Lists direct and inherited grants on `document:<documentId>`.
  Future<List<DocumentGrantView>> listGrants(String documentId);

  /// Grants [relation] (`owner`, `editor`, `viewer`) on `document:<documentId>`
  /// to [subject].
  Future<void> grant({
    required String documentId,
    required DocumentRelation relation,
    required RebacSubject subject,
  });

  /// Revokes [relation] on `document:<documentId>` from [subject].
  Future<void> revoke({
    required String documentId,
    required DocumentRelation relation,
    required RebacSubject subject,
  });

  /// Subscribes to grants on `document:<documentId>`.
  Stream<DocumentGrantsWatchState> watchGrants(String documentId);
}
