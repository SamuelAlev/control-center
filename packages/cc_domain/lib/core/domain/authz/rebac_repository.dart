import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';

/// Workspace-scoped store for Zanzibar-inspired ReBAC tuples.
abstract interface class RebacRepository {
  /// Returns every tuple whose target is [object] within [workspaceId].
  Future<List<RebacTuple>> tuplesForObject(
    String workspaceId,
    RebacObject object,
  );

  /// Returns every tuple in [workspaceId] targeting any object of [objectType].
  Future<List<RebacTuple>> tuplesForObjectType(
    String workspaceId,
    String objectType,
  );

  /// Returns every tuple in [workspaceId] mentioning [subject].
  Future<List<RebacTuple>> tuplesForSubject(
    String workspaceId,
    RebacSubject subject, {
    String? objectType,
  });

  /// Idempotently writes [tuple] (replacing any duplicate key).
  Future<void> writeTuple(RebacTuple tuple);

  /// Removes the exact tuple `(object, relation, subject)` in [workspaceId].
  Future<void> deleteTuple(
    String workspaceId,
    RebacObject object,
    String relation,
    RebacSubject subject,
  );

  /// Atomically replaces every tuple with ([object], [relation]) in
  /// [workspaceId] with a single edge to [subject], or clears it when null.
  Future<void> replaceRelation(
    String workspaceId,
    RebacObject object,
    String relation,
    RebacSubject? subject, {
    String? grantedBy,
    DateTime? createdAt,
  });

  /// Deletes every tuple whose target is [object] within [workspaceId].
  Future<void> deleteForObject(String workspaceId, RebacObject object);

  /// Deletes every tuple mentioning [subject] within [workspaceId].
  Future<void> deleteForSubject(String workspaceId, RebacSubject subject);

  /// Deletes tuples matching ([object], [subject]), optionally restricted to
  /// [relations].
  Future<void> deleteForObjectAndSubject(
    String workspaceId,
    RebacObject object,
    RebacSubject subject, {
    Iterable<String>? relations,
  });

  /// Atomically clears [clearRelations] on ([object], [subject]) and optionally
  /// writes [newRelation] for that same pair.
  Future<void> replaceForObjectAndSubject(
    String workspaceId,
    RebacObject object,
    RebacSubject subject, {
    required Iterable<String> clearRelations,
    String? newRelation,
    String? grantedBy,
    DateTime? createdAt,
  });

  /// Watches tuples targeting [object] within [workspaceId].
  Stream<List<RebacTuple>> watchTuplesForObject(
    String workspaceId,
    RebacObject object,
  );

  /// Watches tuples targeting any object of [objectType] within [workspaceId].
  Stream<List<RebacTuple>> watchTuplesForObjectType(
    String workspaceId,
    String objectType,
  );

  /// Watches tuples mentioning [subject] within [workspaceId].
  Stream<List<RebacTuple>> watchTuplesForSubject(
    String workspaceId,
    RebacSubject subject, {
    String? objectType,
  });

  /// Emits whenever any ReBAC tuple changes in [workspaceId].
  Stream<void> watchChanges(String workspaceId);

  /// Runs [action] as one unit in [workspaceId]'s store: every write it makes
  /// there (tuples and the rows they guard) lands together or not at all.
  Future<T> transaction<T>(String workspaceId, Future<T> Function() action);
}
