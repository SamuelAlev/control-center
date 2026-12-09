import 'dart:convert';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart';
import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show BlobStore, blobHashOf;
import 'package:cc_server_core/src/catalog/catalog_wire.dart'
    show requireStringArg;
import 'package:cc_server_core/src/catalog/document_wire.dart';
import 'package:cc_server_core/src/catalog/reemit_on.dart';

/// Builds the `documents.*` RPC operations.
List<RepoOp> buildDocumentOps({
  required DocumentService service,
  BlobStore? blobStore,
}) => [
  RepoOp(
    name: 'documents.create',
    kind: RepoOpKind.mutate,
    requiredArgs: const ['title'],
    handler: (ctx) async {
      final kindRaw = ctx.args['kind'] as String?;
      final kind = kindRaw == null
          ? DocumentKind.text
          : DocumentKind.tryParse(kindRaw);
      if (kind == null || kind == DocumentKind.blocks) {
        throw const ValidationException('kind must be "text" or "canvas".');
      }
      final doc = await service.create(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        title: ctx.args['title'] as String,
        kind: kind,
        content: (ctx.args['content'] as String?) ?? '',
        parentId: ctx.args['parent_id'] as String?,
        icon: DocumentIcon.tryFromJson(ctx.args['icon']),
        shareWithWorkspace: ctx.args['share_with_workspace'] == true,
      );
      return {'document': documentToWire(doc)};
    },
  ),
  RepoOp(
    name: 'documents.get',
    kind: RepoOpKind.read,
    requiredArgs: const ['document_id'],
    handler: (ctx) async {
      final detail = await service.getDetail(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        documentId: ctx.args['document_id'] as String,
        includeDeleted: ctx.args['include_deleted'] == true,
      );
      return {
        'document': documentToWire(detail.document),
        'capabilities': documentCapabilitiesToWire(detail.capabilities),
        if (detail.prefs != null)
          'prefs': documentUserPrefsToWire(detail.prefs!),
        'children': [for (final c in detail.children) documentSummaryToWire(c)],
      };
    },
  ),
  RepoOp(
    name: 'documents.list',
    kind: RepoOpKind.read,
    handler: (ctx) async {
      final kindRaw = ctx.args['kind'] as String?;
      final kind = kindRaw == null ? null : DocumentKind.tryParse(kindRaw);
      final summaries = await service.listSummaries(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        filter: DocumentListFilter.fromWire(ctx.args['filter'] as String?),
        kind: kind,
        parentId: ctx.args['parent_id'] as String?,
        search: ctx.args['search'] as String?,
        includeBlocks: ctx.args['include_blocks'] == true,
      );
      return {
        'documents': [for (final s in summaries) documentSummaryToWire(s)],
      };
    },
  ),
  RepoOp(
    name: 'documents.update',
    kind: RepoOpKind.mutate,
    audited: false,
    requiredArgs: const ['document_id'],
    handler: (ctx) async {
      final clearIcon = ctx.args['clear_icon'] == true;
      final doc = await service.update(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        documentId: ctx.args['document_id'] as String,
        title: ctx.args['title'] as String?,
        content: ctx.args['content'] as String?,
        icon: clearIcon ? null : DocumentIcon.tryFromJson(ctx.args['icon']),
        clearIcon: clearIcon,
        baseRevisionId: ctx.args['base_revision_id'] as String?,
        summary: ctx.args['summary'] as String?,
        forceNewRevision: ctx.args['force_new_revision'] == true,
      );
      return {'document': documentToWire(doc)};
    },
  ),
  RepoOp(
    name: 'documents.updatePreview',
    kind: RepoOpKind.mutate,
    audited: false,
    requiredArgs: const ['document_id', 'blob_ref', 'revision_id'],
    handler: (ctx) async {
      final blobRef = ctx.args['blob_ref'] as String;
      if (blobStore != null) {
        final hash = blobHashOf(blobRef);
        if (hash == null || blobStore.fileFor(ctx.workspaceId!, hash) == null) {
          throw const ValidationException(
            'Preview blob not found in workspace.',
          );
        }
        final mediaType = await blobStore.mediaTypeFor(ctx.workspaceId!, hash);
        if (mediaType != 'image/png') {
          throw const ValidationException('Preview blob must be image/png.');
        }
      }
      final doc = await service.updatePreview(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        documentId: ctx.args['document_id'] as String,
        blobRef: blobRef,
        revisionId: ctx.args['revision_id'] as String,
      );
      return {'document': documentToWire(doc)};
    },
  ),
  RepoOp(
    name: 'documents.move',
    kind: RepoOpKind.mutate,
    requiredArgs: const ['document_id'],
    handler: (ctx) async {
      final doc = await service.move(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        documentId: ctx.args['document_id'] as String,
        parentId: ctx.args['parent_id'] as String?,
      );
      return {'document': documentToWire(doc)};
    },
  ),
  RepoOp(
    name: 'documents.duplicate',
    kind: RepoOpKind.mutate,
    requiredArgs: const ['document_id'],
    handler: (ctx) async {
      final doc = await service.duplicate(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        documentId: ctx.args['document_id'] as String,
        newTitle: ctx.args['title'] as String?,
      );
      return {'document': documentToWire(doc)};
    },
  ),
  RepoOp(
    name: 'documents.delete',
    kind: RepoOpKind.mutate,
    requiredArgs: const ['document_id'],
    handler: (ctx) async {
      await service.delete(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        documentId: ctx.args['document_id'] as String,
        permanent: ctx.args['permanent'] == true,
      );
      return const {'ok': true};
    },
  ),
  RepoOp(
    name: 'documents.restore',
    kind: RepoOpKind.mutate,
    requiredArgs: const ['document_id'],
    handler: (ctx) async {
      final doc = await service.restore(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        documentId: ctx.args['document_id'] as String,
      );
      return {'document': documentToWire(doc)};
    },
  ),
  RepoOp(
    name: 'documents.revisions',
    kind: RepoOpKind.read,
    requiredArgs: const ['document_id'],
    handler: (ctx) async {
      final revisions = await service.listRevisions(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        documentId: ctx.args['document_id'] as String,
      );
      return {
        'revisions': [
          for (final r in revisions)
            documentRevisionToWire(r, includeContent: false),
        ],
      };
    },
  ),
  RepoOp(
    name: 'documents.revision',
    kind: RepoOpKind.read,
    requiredArgs: const ['document_id', 'revision_id'],
    handler: (ctx) async {
      final revision = await service.getRevision(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        documentId: ctx.args['document_id'] as String,
        revisionId: ctx.args['revision_id'] as String,
      );
      return {
        'revision': documentRevisionToWire(revision, includeContent: true),
      };
    },
  ),
  RepoOp(
    name: 'documents.restoreRevision',
    kind: RepoOpKind.mutate,
    requiredArgs: const ['document_id', 'revision_id'],
    handler: (ctx) async {
      final doc = await service.restoreRevision(
        workspaceId: ctx.workspaceId!,
        actor: RebacSubject.user(ctx.userId),
        documentId: ctx.args['document_id'] as String,
        revisionId: ctx.args['revision_id'] as String,
      );
      return {'document': documentToWire(doc)};
    },
  ),
  RepoOp(
    name: 'documents.setPrefs',
    kind: RepoOpKind.mutate,
    audited: false,
    requiredArgs: const ['document_id'],
    handler: (ctx) async {
      final rawViewport = ctx.args['canvas_viewport'];
      final viewport = CanvasViewport.tryFromJson(rawViewport);
      if (rawViewport != null && viewport == null) {
        throw const ValidationException(
          'canvas_viewport needs finite center_x and center_y and a '
          'positive zoom.',
        );
      }
      final prefs = await service.setUserPrefs(
        workspaceId: ctx.workspaceId!,
        userId: ctx.userId,
        documentId: ctx.args['document_id'] as String,
        pinned: ctx.args['pinned'] as bool?,
        favorited: ctx.args['favorited'] as bool?,
        recordView: ctx.args['record_view'] == true,
        canvasViewport: viewport,
      );
      return {'prefs': documentUserPrefsToWire(prefs)};
    },
  ),
];

/// Builds the live `documents.*` subscriptions.
List<WatchQuery> buildDocumentWatches({
  required DocumentService service,
  required DocumentRepository documentRepository,
  required RebacRepository rebacRepository,
}) => [
  WatchQuery(
    name: 'documents.watchList',
    handler: (ctx) {
      final workspaceId = ctx.workspaceId!;
      final filter = DocumentListFilter.fromWire(ctx.args['filter'] as String?);
      final kindRaw = ctx.args['kind'] as String?;
      final kind = kindRaw == null ? null : DocumentKind.tryParse(kindRaw);
      final parentId = ctx.args['parent_id'] as String?;
      final search = ctx.args['search'] as String?;
      final includeBlocks = ctx.args['include_blocks'] == true;
      final actor = RebacSubject.user(ctx.userId);

      return _changedOnly(
        reemitOn(
          documentRepository.watchWorkspaceChanges(workspaceId),
          rebacRepository.watchChanges(workspaceId),
        ).asyncMap((_) async {
          final summaries = await service.listSummaries(
            workspaceId: workspaceId,
            actor: actor,
            filter: filter,
            kind: kind,
            parentId: parentId,
            search: search,
            includeBlocks: includeBlocks,
          );
          return {
            'documents': [for (final s in summaries) documentSummaryToWire(s)],
          };
        }),
      );
    },
  ),
  WatchQuery(
    name: 'documents.watchOne',
    handler: (ctx) {
      final workspaceId = ctx.workspaceId!;
      final documentId = requireStringArg(ctx.args, 'document_id');
      final actor = RebacSubject.user(ctx.userId);

      return _changedOnly(
        reemitOn(
          documentRepository.watchWorkspaceChanges(workspaceId),
          rebacRepository.watchChanges(workspaceId),
        ).asyncMap((_) async {
          try {
            final detail = await service.getDetail(
              workspaceId: workspaceId,
              actor: actor,
              documentId: documentId,
            );
            return {
              'document': documentToWire(detail.document),
              'capabilities': documentCapabilitiesToWire(detail.capabilities),
              if (detail.prefs != null)
                'prefs': documentUserPrefsToWire(detail.prefs!),
              'children': [
                for (final c in detail.children) documentSummaryToWire(c),
              ],
            };
          } on NotFoundException {
            return const {'document': null};
          } on DocumentPermissionDeniedException {
            return const {'document': null, 'denied': true};
          }
        }),
      );
    },
  ),
];

/// [frames] without a frame equal to the one before it.
///
/// Both watches answer every change of any document or grant in the
/// workspace by reading their answer again; most of those changes leave it
/// as it was, and a document's frame carries its whole body.
Stream<Map<String, dynamic>> _changedOnly(Stream<Map<String, dynamic>> frames) {
  String? last;
  return frames.where((frame) {
    final encoded = jsonEncode(frame);
    if (encoded == last) {
      return false;
    }
    last = encoded;
    return true;
  });
}
