import 'package:cc_data/src/wire_dates.dart';
import 'package:cc_domain/cc_domain.dart'
    show
        AppException,
        SpaceMemoryConflictException,
        SpaceMemoryRefusedException;
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/memory/domain/repositories/space_memory_client_repository.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// A space's memory over `spaceMemory.*`: its markdown text with the
/// revision a save must name, and the tickets and documents attached to it,
/// each as the signed-in person may see it.
///
/// Every answer is `{"memory": {...}}` ([spaceMemorySnapshotFromWire]). A save
/// over a stale revision throws [SpaceMemoryConflictException]; a text over
/// the limit or a full attachment list [SpaceMemoryRefusedException]
/// ([spaceMemoryRefusalOf]).
class RpcSpaceMemoryRepository implements SpaceMemoryClientRepository {
  /// Creates an [RpcSpaceMemoryRepository] over [_client].
  RpcSpaceMemoryRepository(this._client);

  final RemoteRpcClient _client;

  @override
  Stream<SpaceMemorySnapshot> watch({
    required String workspaceId,
    required String spaceId,
  }) => _client
      .subscribe('spaceMemory.watch', {
        'workspace_id': workspaceId,
        'space_id': spaceId,
      })
      .map(
        (data) => spaceMemorySnapshotFromWire(data, workspaceId: workspaceId),
      );

  /// The memory of [spaceId] in [workspaceId].
  Future<SpaceMemorySnapshot> get({
    required String workspaceId,
    required String spaceId,
  }) => _call('spaceMemory.get', workspaceId, {'space_id': spaceId});

  @override
  Future<SpaceMemorySnapshot> save({
    required String workspaceId,
    required String spaceId,
    required String content,
    required int revision,
  }) => _call('spaceMemory.save', workspaceId, {
    'space_id': spaceId,
    'content': content,
    'revision': revision,
  });

  @override
  Future<SpaceMemorySnapshot> attach({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) => _call('spaceMemory.attach', workspaceId, {
    'space_id': spaceId,
    'kind': kind.wire,
    'ref_id': refId,
  });

  @override
  Future<SpaceMemorySnapshot> detach({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) => _call('spaceMemory.detach', workspaceId, {
    'space_id': spaceId,
    'kind': kind.wire,
    'ref_id': refId,
  });

  Future<SpaceMemorySnapshot> _call(
    String op,
    String workspaceId,
    Map<String, dynamic> args,
  ) async {
    final Map<String, dynamic> data;
    try {
      data = await _client.call(op, {'workspace_id': workspaceId, ...args});
    } on RemoteRpcException catch (e) {
      throw spaceMemoryRefusalOf(e) ?? e;
    }
    return spaceMemorySnapshotFromWire(data, workspaceId: workspaceId);
  }
}

/// The [SpaceMemorySnapshot] in `{"memory": {...}}`: the view
/// ([spaceMemoryViewFromWire]) and `memory.can_edit` (absent or not `true`:
/// read-only).
SpaceMemorySnapshot spaceMemorySnapshotFromWire(
  Map<String, dynamic> data, {
  required String workspaceId,
}) => SpaceMemorySnapshot(
  view: spaceMemoryViewFromWire(data, workspaceId: workspaceId),
  canEdit: switch (data['memory']) {
    final Map<dynamic, dynamic> memory => memory['can_edit'] == true,
    _ => false,
  },
);

/// The typed refusal a space memory op answered, or null for any other
/// error: `space_memory_conflict` (with `data.current_revision`) becomes
/// [SpaceMemoryConflictException], `space_memory_too_long` and
/// `space_memory_attachments_full` [SpaceMemoryRefusedException].
AppException? spaceMemoryRefusalOf(RemoteRpcException error) {
  final data = error.data;
  if (data is! Map) {
    return null;
  }
  return switch (data['kind']) {
    SpaceMemoryConflictException.kind => SpaceMemoryConflictException(
      currentRevision: switch (data['current_revision']) {
        final int revision when revision >= 0 => revision,
        _ => 0,
      },
    ),
    final String kind
        when kind == SpaceMemoryRefusedException.tooLongKind ||
            kind == SpaceMemoryRefusedException.attachmentsFullKind =>
      SpaceMemoryRefusedException(error.message, kind: kind),
    _ => null,
  };
}

/// The [SpaceMemoryView] in `{"memory": {...}}`.
///
/// Throws [FormatException] when the memory is absent or malformed. An
/// attachment row that will not decode is dropped; one marked readable
/// without a title reads as not readable.
SpaceMemoryView spaceMemoryViewFromWire(
  Map<String, dynamic> data, {
  required String workspaceId,
}) {
  final raw = data['memory'];
  if (raw is! Map) {
    throw const FormatException('spaceMemory: no memory in the answer');
  }
  final memory = raw.cast<String, dynamic>();
  final spaceId = memory['space_id'];
  final revision = memory['revision'];
  if (spaceId is! String || spaceId.isEmpty || revision is! int) {
    throw const FormatException('spaceMemory: no space_id or revision');
  }
  final views = <SpaceMemoryAttachmentView>[];
  for (final row in (memory['attachments'] as List?) ?? const []) {
    if (row is! Map) {
      continue;
    }
    final view = _attachmentFromWire(row.cast<String, dynamic>(), spaceId);
    if (view != null) {
      views.add(view);
    }
  }
  final content = memory['content'];
  final updatedBy = memory['updated_by'];
  final entity = SpaceMemory(
    workspaceId: workspaceId,
    spaceId: spaceId,
    content: content is String ? content : '',
    revision: revision,
    updatedBy: updatedBy is String && updatedBy.isNotEmpty ? updatedBy : null,
    updatedAt: tryWireDate(memory['updated_at'])?.toUtc(),
    attachments: [for (final view in views) view.attachment],
  );
  return SpaceMemoryView(
    memory: entity,
    attachments: [
      for (final attachment in entity.attachments)
        views.firstWhere((view) => view.attachment == attachment),
    ],
  );
}

SpaceMemoryAttachmentView? _attachmentFromWire(
  Map<String, dynamic> row,
  String spaceId,
) {
  final kindWire = row['kind'];
  final kind = kindWire is String
      ? SpaceMemoryAttachmentKind.tryFromWire(kindWire)
      : null;
  final refId = row['ref_id'];
  final addedBy = row['added_by'];
  final addedAt = tryWireDate(row['added_at']);
  if (kind == null ||
      refId is! String ||
      refId.isEmpty ||
      addedBy is! String ||
      addedBy.isEmpty ||
      addedAt == null) {
    return null;
  }
  final attachment = SpaceMemoryAttachment(
    spaceId: spaceId,
    kind: kind,
    refId: refId,
    addedBy: addedBy,
    addedAt: addedAt.toUtc(),
  );
  final availability = switch (row['availability']) {
    final String wire => SpaceMemoryAttachmentAvailability.tryFromWire(wire),
    _ => null,
  };
  final title = row['title'];
  final state = row['state'];
  if (availability == SpaceMemoryAttachmentAvailability.missing) {
    return SpaceMemoryAttachmentView.missing(attachment);
  }
  final readable =
      availability == SpaceMemoryAttachmentAvailability.readable ||
      (availability == null && row['readable'] == true);
  if (readable && title is String && title.isNotEmpty) {
    return SpaceMemoryAttachmentView.readable(
      attachment: attachment,
      title: title,
      state: state is String ? state : '',
    );
  }
  return SpaceMemoryAttachmentView.notReadable(attachment);
}
