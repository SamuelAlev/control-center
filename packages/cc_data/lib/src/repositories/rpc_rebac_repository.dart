import 'package:cc_data/src/repositories/document_wire_codec.dart';
import 'package:cc_domain/core/domain/authz/rebac_client_repository.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_permission.dart';
import 'package:cc_rpc/cc_rpc.dart';

export 'package:cc_domain/core/domain/authz/rebac_client_repository.dart'
    show DocumentGrantsWatchState, RebacGrantsWatchState;

/// Client RPC bridge for Zanzibar ReBAC permissions (`rebac.*`).
class RpcRebacRepository implements RebacClientRepository {
  /// Creates an [RpcRebacRepository] over [_client] for workspace [_workspaceId].
  RpcRebacRepository(this._client, this._workspaceId);

  final RemoteRpcClient _client;

  // Sent with every call. The client would otherwise fill in whichever
  // workspace is on screen at that instant, which is not always the one the
  // caller is asking about (a deep link lands before the switch does).
  final String _workspaceId;

  @override
  Future<bool> check({
    required RebacObject object,
    required String permission,
    RebacSubject? subject,
  }) async {
    final data = await _client.call('rebac.check', {
      'workspace_id': _workspaceId,
      'object_type': object.type,
      'object_id': object.id,
      'permission': permission,
      if (subject != null) 'subject': subject.toJson(),
    });
    return data['allowed'] == true;
  }

  @override
  Future<List<RebacGrantView>> listObjectGrants(RebacObject object) async {
    final data = await _client.call('rebac.listGrants', {
      'workspace_id': _workspaceId,
      'object_type': object.type,
      'object_id': object.id,
    });
    return ((data['grants'] as List?) ?? const [])
        .whereType<Map<Object?, Object?>>()
        .map((m) => rebacGrantViewFromWire(m.cast<String, dynamic>()))
        .toList();
  }

  @override
  Future<void> grantObject({
    required RebacObject object,
    required String relation,
    required RebacSubject subject,
  }) async {
    await _client.call('rebac.grant', {
      'workspace_id': _workspaceId,
      'object_type': object.type,
      'object_id': object.id,
      'relation': relation,
      'subject': subject.toJson(),
    });
  }

  @override
  Future<void> revokeObject({
    required RebacObject object,
    required String relation,
    required RebacSubject subject,
  }) async {
    await _client.call('rebac.revoke', {
      'workspace_id': _workspaceId,
      'object_type': object.type,
      'object_id': object.id,
      'relation': relation,
      'subject': subject.toJson(),
    });
  }

  @override
  Stream<RebacGrantsWatchState> watchObjectGrants(RebacObject object) => _client
      .subscribe('rebac.watchGrants', {
        'workspace_id': _workspaceId,
        'object_type': object.type,
        'object_id': object.id,
      })
      .map((data) {
        final grants = ((data['grants'] as List?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map((m) => rebacGrantViewFromWire(m.cast<String, dynamic>()))
            .toList();
        return RebacGrantsWatchState(
          grants: grants,
          denied: data['denied'] == true,
        );
      });

  @override
  Future<List<DocumentGrantView>> listGrants(String documentId) async => [
    for (final g in await listObjectGrants(RebacObject.document(documentId)))
      DocumentGrantView(
        tuple: g.tuple,
        inherited: g.inherited,
        sourceDocumentId: g.sourceObject?.id,
        sourceDocumentTitle: g.sourceTitle,
      ),
  ];

  @override
  Future<void> grant({
    required String documentId,
    required DocumentRelation relation,
    required RebacSubject subject,
  }) => grantObject(
    object: RebacObject.document(documentId),
    relation: relation.storageName,
    subject: subject,
  );

  @override
  Future<void> revoke({
    required String documentId,
    required DocumentRelation relation,
    required RebacSubject subject,
  }) => revokeObject(
    object: RebacObject.document(documentId),
    relation: relation.storageName,
    subject: subject,
  );

  @override
  Stream<DocumentGrantsWatchState> watchGrants(String documentId) =>
      watchObjectGrants(RebacObject.document(documentId)).map(
        (state) => DocumentGrantsWatchState(
          grants: [
            for (final g in state.grants)
              DocumentGrantView(
                tuple: g.tuple,
                inherited: g.inherited,
                sourceDocumentId: g.sourceObject?.id,
                sourceDocumentTitle: g.sourceTitle,
              ),
          ],
          denied: state.denied,
        ),
      );
}
