import 'package:cc_domain/cc_domain.dart' show RepoOpKind, ValidationException;
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart'
    show SpaceMemoryActor, SpaceMemoryService;

/// Whether [userId] passes the write gate of space [spaceId] of
/// [workspaceId] (the `post` permission): what the memory's `can_edit`
/// says.
typedef SpaceMemoryCanEdit =
    Future<bool> Function(String workspaceId, String userId, String spaceId);

/// Wire shape of a space memory as the person at the call sees it
/// (`spaceMemory.get` and the others): its text, revision and last writer,
/// [canEdit], and each attachment with its availability, and its title and
/// state only when that person may read it. An attachment they may not read
/// is sent only to someone who can edit the memory (to remove it): to anyone
/// else even its id would say that the ticket or document exists.
Map<String, Object?> spaceMemoryToWire(
  SpaceMemoryView view, {
  required bool canEdit,
}) {
  final memory = view.memory;
  return {
    'space_id': memory.spaceId,
    'content': memory.content,
    'revision': memory.revision,
    'can_edit': canEdit,
    'updated_by': memory.updatedBy,
    'updated_at': memory.updatedAt?.toUtc().toIso8601String(),
    'attachments': [
      for (final entry in view.attachments)
        if (canEdit ||
            entry.availability != SpaceMemoryAttachmentAvailability.notReadable)
          {
            'kind': entry.attachment.kind.wire,
            'ref_id': entry.attachment.refId,
            'title': entry.title,
            'state': entry.state,
            'added_by': entry.attachment.addedBy,
            'added_at': entry.attachment.addedAt.toUtc().toIso8601String(),
            'readable': entry.isReadable,
            'availability': entry.availability.wire,
          },
    ],
  };
}

/// A space's memory as a person reads and changes it.
///
/// - `spaceMemory.get {space_id}` → `{memory}`.
/// - `spaceMemory.watch {space_id}` (watch): `{memory}`, again after every
///   save, attach and detach.
/// - `spaceMemory.save {space_id, content, revision}` → `{memory}`; refused
///   with `space_memory_conflict` (and `current_revision`) when the memory
///   is no longer at `revision`, `space_memory_too_long` over the limit.
/// - `spaceMemory.attach` / `spaceMemory.detach {space_id, kind, ref_id}` →
///   `{memory}`; `kind` is `ticket` or `document`. Attaching is refused with
///   `space_memory_attachments_full` at the limit, and a target the person
///   may not read is not found.
///
/// The service checks that the space is one of the workspace's, then the
/// space gate as the person at the call (read for `get`/`watch`, `post` for
/// the rest), then the limits. Every memory carries `can_edit`, the write
/// gate for that person ([canEdit]).
({List<RepoOp> ops, List<WatchQuery> watches}) buildSpaceMemoryOps({
  required SpaceMemoryService memory,
  required SpaceMemoryCanEdit canEdit,
}) {
  String spaceOf(Map<String, dynamic> args) {
    final spaceId = args['space_id'];
    if (spaceId is! String || spaceId.isEmpty) {
      throw const ValidationException('space_id is required');
    }
    return spaceId;
  }

  SpaceMemoryAttachmentKind kindOf(Map<String, dynamic> args) {
    final kind = SpaceMemoryAttachmentKind.tryFromWire(
      args['kind'] is String ? args['kind'] as String : null,
    );
    if (kind == null) {
      throw const ValidationException('kind must be ticket or document');
    }
    return kind;
  }

  String refOf(Map<String, dynamic> args) {
    final refId = args['ref_id'];
    if (refId is! String || refId.trim().isEmpty) {
      throw const ValidationException('ref_id is required');
    }
    return refId;
  }

  Future<Map<String, dynamic>> envelope(
    String workspaceId,
    String userId,
    SpaceMemoryView view,
  ) async => {
    'memory': spaceMemoryToWire(
      view,
      canEdit: await canEdit(workspaceId, userId, view.memory.spaceId),
    ),
  };

  return (
    ops: [
      RepoOp(
        name: 'spaceMemory.get',
        kind: RepoOpKind.read,
        requiredArgs: const ['space_id'],
        minRole: WorkspaceRole.member,
        handler: (ctx) async {
          final workspaceId = ctx.workspaceId!;
          final view = await memory.read(
            workspaceId: workspaceId,
            spaceId: spaceOf(ctx.args),
            actor: SpaceMemoryActor.person(ctx.userId),
          );
          return envelope(workspaceId, ctx.userId, view);
        },
      ),
      RepoOp(
        name: 'spaceMemory.save',
        kind: RepoOpKind.mutate,
        requiredArgs: const ['space_id', 'content', 'revision'],
        minRole: WorkspaceRole.member,
        handler: (ctx) async {
          final workspaceId = ctx.workspaceId!;
          final content = ctx.args['content'];
          final revision = ctx.args['revision'];
          if (content is! String) {
            throw const ValidationException('content must be a string');
          }
          if (revision is! int) {
            throw const ValidationException(
              'revision must be the revision the memory was read at',
            );
          }
          final view = await memory.save(
            workspaceId: workspaceId,
            spaceId: spaceOf(ctx.args),
            actor: SpaceMemoryActor.person(ctx.userId),
            content: content,
            expectedRevision: revision,
          );
          return envelope(workspaceId, ctx.userId, view);
        },
      ),
      RepoOp(
        name: 'spaceMemory.attach',
        kind: RepoOpKind.mutate,
        requiredArgs: const ['space_id', 'kind', 'ref_id'],
        minRole: WorkspaceRole.member,
        handler: (ctx) async {
          final workspaceId = ctx.workspaceId!;
          final view = await memory.attach(
            workspaceId: workspaceId,
            spaceId: spaceOf(ctx.args),
            actor: SpaceMemoryActor.person(ctx.userId),
            kind: kindOf(ctx.args),
            refId: refOf(ctx.args),
          );
          return envelope(workspaceId, ctx.userId, view);
        },
      ),
      RepoOp(
        name: 'spaceMemory.detach',
        kind: RepoOpKind.mutate,
        requiredArgs: const ['space_id', 'kind', 'ref_id'],
        minRole: WorkspaceRole.member,
        handler: (ctx) async {
          final workspaceId = ctx.workspaceId!;
          final view = await memory.detach(
            workspaceId: workspaceId,
            spaceId: spaceOf(ctx.args),
            actor: SpaceMemoryActor.person(ctx.userId),
            kind: kindOf(ctx.args),
            refId: refOf(ctx.args),
          );
          return envelope(workspaceId, ctx.userId, view);
        },
      ),
    ],
    watches: [
      WatchQuery(
        name: 'spaceMemory.watch',
        minRole: WorkspaceRole.member,
        handler: (ctx) {
          final workspaceId = ctx.workspaceId!;
          return memory
              .watch(
                workspaceId: workspaceId,
                spaceId: spaceOf(ctx.args),
                actor: SpaceMemoryActor.person(ctx.userId),
              )
              .asyncMap((view) => envelope(workspaceId, ctx.userId, view));
        },
      ),
    ],
  );
}
