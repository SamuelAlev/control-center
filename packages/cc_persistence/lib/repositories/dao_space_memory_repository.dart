import 'package:cc_domain/cc_domain.dart'
    show
        NotFoundException,
        SpaceMemoryConflictException,
        SpaceMemoryRefusedException;
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/memory/domain/repositories/space_memory_repository.dart';
import 'package:cc_persistence/database/daos/space_memory_dao.dart';
import 'package:cc_persistence/database/utils/storage_errors.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';

/// Drift-backed [SpaceMemoryRepository] over each workspace's
/// `space_memories` and `space_memory_attachments`.
///
/// Resolves `_dbs.of(workspaceId).spaceMemoryDao` per call: a space's memory
/// lives in its workspace's own database file. A stored attachment row the
/// entity refuses (a hand edit) is left out of every read.
class DaoSpaceMemoryRepository implements SpaceMemoryRepository {
  /// Creates the repository over the per-workspace databases.
  DaoSpaceMemoryRepository(this._dbs);

  final WorkspaceDatabaseManager _dbs;

  SpaceMemoryDao _dao(String workspaceId) =>
      _dbs.of(workspaceId).spaceMemoryDao;

  @override
  Future<SpaceMemory> get({
    required String workspaceId,
    required String spaceId,
  }) async {
    final dao = _dao(workspaceId);
    final row = await dao.memoryFor(spaceId);
    final attachments = await dao.attachmentsFor(spaceId);
    return _toDomain(workspaceId, spaceId, row, attachments);
  }

  @override
  Stream<SpaceMemory> watch({
    required String workspaceId,
    required String spaceId,
  }) => _dao(workspaceId)
      .watchChanges()
      .asyncMap((_) => get(workspaceId: workspaceId, spaceId: spaceId))
      .distinct();

  @override
  Future<SpaceMemory> save({
    required String workspaceId,
    required String spaceId,
    required String content,
    required int expectedRevision,
    required String updatedBy,
    required DateTime updatedAt,
  }) async {
    final dao = _dao(workspaceId);
    final saved = await _spaceMustExist(
      spaceId,
      () => expectedRevision == 0
          ? dao.insertFirst(
              spaceId: spaceId,
              content: content,
              updatedBy: updatedBy,
              updatedAt: updatedAt,
            )
          : dao.updateIfRevision(
              spaceId: spaceId,
              content: content,
              expectedRevision: expectedRevision,
              updatedBy: updatedBy,
              updatedAt: updatedAt,
            ),
    );
    if (!saved) {
      final current = await dao.memoryFor(spaceId);
      throw SpaceMemoryConflictException(
        currentRevision: current?.revision ?? 0,
      );
    }
    return get(workspaceId: workspaceId, spaceId: spaceId);
  }

  @override
  Future<SpaceMemory> attach({
    required String workspaceId,
    required SpaceMemoryAttachment attachment,
    required int maxAttachments,
  }) async {
    final dao = _dao(workspaceId);
    final spaceId = attachment.spaceId;
    await dao.transaction(() async {
      final held = await dao.attachmentsFor(spaceId);
      if (held.any((row) => _names(row, attachment.kind, attachment.refId))) {
        return;
      }
      if (held.length >= maxAttachments) {
        throw SpaceMemoryRefusedException(
          'The space memory holds $maxAttachments attachments, the most it '
          'can. Detach one first.',
          kind: SpaceMemoryRefusedException.attachmentsFullKind,
        );
      }
      await _spaceMustExist(
        spaceId,
        () => dao.insertAttachment(
          spaceId: spaceId,
          kind: attachment.kind.wire,
          ticketId: attachment.kind == SpaceMemoryAttachmentKind.ticket
              ? attachment.refId
              : null,
          documentId: attachment.kind == SpaceMemoryAttachmentKind.document
              ? attachment.refId
              : null,
          addedBy: attachment.addedBy,
          addedAt: attachment.addedAt,
        ),
      );
    });
    return get(workspaceId: workspaceId, spaceId: spaceId);
  }

  @override
  Future<SpaceMemory> detach({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) async {
    await _dao(workspaceId).deleteAttachment(
      spaceId: spaceId,
      ticketId: kind == SpaceMemoryAttachmentKind.ticket ? refId : null,
      documentId: kind == SpaceMemoryAttachmentKind.document ? refId : null,
    );
    return get(workspaceId: workspaceId, spaceId: spaceId);
  }

  /// Runs [write], answering a key that names no row (the space, the ticket
  /// or the document is not in this workspace) as not found.
  static Future<T> _spaceMustExist<T>(
    String spaceId,
    Future<T> Function() write,
  ) async {
    try {
      return await write();
    } on Object catch (error) {
      final cause = sqliteCauseOf(error);
      if (cause != null && cause.message.contains('FOREIGN KEY')) {
        throw NotFoundException(
          'The space $spaceId or the attached target is not in this '
          'workspace.',
        );
      }
      rethrow;
    }
  }

  static bool _names(
    SpaceMemoryAttachmentsTableData row,
    SpaceMemoryAttachmentKind kind,
    String refId,
  ) => switch (kind) {
    SpaceMemoryAttachmentKind.ticket => row.ticketId == refId,
    SpaceMemoryAttachmentKind.document => row.documentId == refId,
  };

  static SpaceMemory _toDomain(
    String workspaceId,
    String spaceId,
    SpaceMemoriesTableData? row,
    List<SpaceMemoryAttachmentsTableData> rows,
  ) {
    final attachments = <SpaceMemoryAttachment>[];
    for (final r in rows) {
      final kind = SpaceMemoryAttachmentKind.tryFromWire(r.kind);
      final refId = switch (kind) {
        SpaceMemoryAttachmentKind.ticket => r.ticketId,
        SpaceMemoryAttachmentKind.document => r.documentId,
        null => null,
      };
      if (kind == null || refId == null || refId.isEmpty) {
        continue;
      }
      try {
        attachments.add(
          SpaceMemoryAttachment(
            spaceId: spaceId,
            kind: kind,
            refId: refId,
            addedBy: r.addedBy,
            addedAt: r.addedAt.toUtc(),
          ),
        );
      } on ArgumentError {
        continue;
      }
    }
    if (row == null) {
      return SpaceMemory.empty(
        workspaceId: workspaceId,
        spaceId: spaceId,
        attachments: attachments,
      );
    }
    return SpaceMemory(
      workspaceId: workspaceId,
      spaceId: spaceId,
      content: row.content,
      revision: row.revision,
      updatedBy: row.updatedBy,
      updatedAt: row.updatedAt.toUtc(),
      attachments: attachments,
    );
  }
}
