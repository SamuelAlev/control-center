import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/events/document_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_codec.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/entities/document_revision.dart';
import 'package:cc_domain/features/documents/domain/entities/document_user_prefs.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_domain/features/documents/domain/value_objects/canvas_viewport.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_icon.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_permission.dart';
import 'package:cc_domain/src/errors/app_exceptions.dart';
import 'package:uuid/uuid.dart';

/// Resolved detail payload for a single document.
typedef DocumentDetail = ({
  Document document,
  DocumentCapabilities capabilities,
  DocumentUserPrefs? prefs,
  List<DocumentSummary> children,
});

/// Filter tabs for listing documents.
enum DocumentListFilter {
  /// Documents the caller can access, most recently updated first.
  recent,

  /// Documents created by the caller (or where the caller is an owner).
  mine,

  /// Documents shared with the caller that they did not create.
  shared,

  /// Soft-deleted documents the caller owns (`delete` permission).
  trash;

  /// Parses a wire filter string, defaulting to [recent].
  static DocumentListFilter fromWire(String? raw) => switch (raw) {
    'mine' => DocumentListFilter.mine,
    'shared' => DocumentListFilter.shared,
    'trash' => DocumentListFilter.trash,
    _ => DocumentListFilter.recent,
  };
}

/// Application service orchestrating document lifecycle, revisioning, and
/// Zanzibar ReBAC enforcement.
class DocumentService {
  /// Creates a [DocumentService].
  DocumentService({
    required DocumentRepository repository,
    required RebacRepository rebacRepository,
    required this._rebac,
    this._events,
  }) : _repo = repository,
       _rebacRepo = rebacRepository;

  final DocumentRepository _repo;
  final RebacRepository _rebacRepo;
  final RebacEngine _rebac;
  final DomainEventBus? _events;

  static const _uuid = Uuid();
  static const Duration autosaveCoalesceWindow = Duration(minutes: 5);
  static const int maxTitleLength = 500;
  static const int maxContentLength = 10 * 1024 * 1024;

  /// Holds a canvas body to its format: empty (a board with nothing on it)
  /// or a JSON Canvas object. What is inside the object is read leniently
  /// by whoever shows it; anything that is not one is refused here, so a
  /// board is never replaced by text that no board can show.
  static void _requireBodyOfKind(DocumentKind kind, String content) {
    if (kind == DocumentKind.canvas &&
        content.trim().isNotEmpty &&
        !CanvasCodec.isCanvasBody(content)) {
      throw const ValidationException(
        'A canvas document holds JSON Canvas (jsoncanvas.org): a JSON object '
        'with "nodes" and "edges" arrays.',
      );
    }
  }

  static final RegExp _blobRefPattern = RegExp(r'^blob:sha256:[0-9a-f]{64}$');
  static final RegExp _blobRefInBody = RegExp('blob:sha256:[0-9a-f]{64}');

  /// The stored files a body names, wherever in it: a board's file nodes, a
  /// text's pictures.
  static Set<String> blobRefsIn(String body) => {
    for (final match in _blobRefInBody.allMatches(body)) match[0]!,
  };

  /// Deepest a page may sit below a root document. The same ceiling the
  /// engine walks to ([RebacEngine.maxDepth]): a page nested deeper would
  /// silently stop inheriting its ancestors' grants.
  static const int maxNestingDepth = RebacEngine.maxDepth;

  /// How many search hits are read before the caller's access filter is
  /// applied, and how many survive it. The scan is wider than the page so a
  /// workspace full of other people's private documents cannot crowd the
  /// caller's own matches out of the result.
  static const int _searchScanLimit = 1000;
  static const int _searchResultLimit = 100;

  /// Creates a new document, initial revision 1, and ReBAC owner/parent tuples.
  Future<Document> create({
    required String workspaceId,
    required RebacSubject actor,
    required String title,
    DocumentKind kind = DocumentKind.text,
    String content = '',
    String? parentId,
    DocumentIcon? icon,
    String? coOwnerUserId,
    bool shareWithWorkspace = false,
    String? id,
  }) async {
    if (!await _rebac.isWorkspaceMember(workspaceId, actor)) {
      throw DocumentPermissionDeniedException(
        'Actor ${actor.canonical} is not a member of workspace $workspaceId.',
      );
    }
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) {
      throw const ValidationException('Document title must not be empty.');
    }
    if (trimmedTitle.length > maxTitleLength) {
      throw const ValidationException(
        'Document title must not exceed $maxTitleLength characters.',
      );
    }
    if (content.length > maxContentLength) {
      throw const ValidationException(
        'Document content exceeds maximum size of $maxContentLength bytes.',
      );
    }
    _requireBodyOfKind(kind, content);
    if (parentId != null && parentId.isNotEmpty) {
      await _requirePermission(
        workspaceId: workspaceId,
        actor: actor,
        documentId: parentId,
        permission: DocumentPermission.edit,
      );
      final parent = await _repo.getById(workspaceId, parentId);
      if (parent == null) {
        throw NotFoundException('Parent document $parentId not found.');
      }
      if (await _ancestorChainLength(workspaceId, parentId) > maxNestingDepth) {
        throw const ValidationException(
          'Documents cannot be nested more than $maxNestingDepth levels deep.',
        );
      }
    }
    if (id != null &&
        await _repo.getById(workspaceId, id, includeDeleted: true) != null) {
      throw ValidationException('Document $id already exists.');
    }

    final now = DateTime.now().toUtc();
    final docId = id ?? _uuid.v4();
    final revId = _uuid.v4();
    final doc = Document(
      id: docId,
      workspaceId: workspaceId,
      parentId: (parentId == null || parentId.isEmpty) ? null : parentId,
      kind: kind,
      title: trimmedTitle,
      icon: icon,
      content: content,
      currentRevisionId: revId,
      createdByType: actor.type,
      createdById: actor.id,
      updatedByType: actor.type,
      updatedById: actor.id,
      createdAt: now,
      updatedAt: now,
    );
    final rev = DocumentRevision(
      id: revId,
      documentId: docId,
      workspaceId: workspaceId,
      revisionNumber: 1,
      title: trimmedTitle,
      content: content,
      authorType: actor.type,
      authorId: actor.id,
      summary: 'Created',
      createdAt: now,
    );

    final coOwner =
        coOwnerUserId != null &&
            coOwnerUserId.isNotEmpty &&
            !(actor.type == 'user' && actor.id == coOwnerUserId) &&
            await _rebac.isWorkspaceMember(
              workspaceId,
              RebacSubject.user(coOwnerUserId),
            )
        ? RebacSubject.user(coOwnerUserId)
        : null;

    RebacTuple tuple(String relation, RebacSubject subject) => RebacTuple(
      workspaceId: workspaceId,
      object: RebacObject.document(docId),
      relation: relation,
      subject: subject,
      grantedBy: actor.canonical,
      createdAt: now,
    );

    // One unit: a row without its owner tuple would be a document nobody can
    // see, share or delete.
    await _repo.transaction(workspaceId, () async {
      await _repo.upsert(doc);
      await _repo.addRevision(rev);
      await _rebacRepo.writeTuple(
        tuple(DocumentRelation.owner.storageName, actor),
      );
      if (coOwner != null) {
        await _rebacRepo.writeTuple(
          tuple(DocumentRelation.owner.storageName, coOwner),
        );
      }
      if (doc.parentId != null) {
        await _rebacRepo.writeTuple(
          tuple(
            DocumentRelation.parent.storageName,
            RebacSubject.document(doc.parentId!),
          ),
        );
      }
      if (shareWithWorkspace) {
        await _rebacRepo.writeTuple(
          tuple(
            DocumentRelation.viewer.storageName,
            RebacSubject.workspaceMembers(workspaceId),
          ),
        );
      }
    });

    _publishDocChanged(workspaceId, docId);
    _publishTupleChanged(workspaceId, docId);
    return doc;
  }

  /// Reads one document along with the caller's resolved capabilities and
  /// personal preferences. Throws [NotFoundException] when missing or when
  /// [actor] lacks `view` (existence hiding).
  Future<DocumentDetail> getDetail({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
    bool includeDeleted = false,
  }) async {
    final doc = await _repo.getById(
      workspaceId,
      documentId,
      includeDeleted: includeDeleted,
    );
    if (doc == null) {
      throw NotFoundException('Document $documentId not found.');
    }
    final caps = await _rebac.capabilities(workspaceId, actor, documentId);
    if (!caps.canView) {
      throw NotFoundException('Document $documentId not found.');
    }
    final prefs = actor.type == 'user'
        ? await _repo.getUserPrefs(workspaceId, documentId, actor.id)
        : null;
    final rawChildren = await _repo.listChildren(workspaceId, documentId);
    final childCapsMap = await _rebac.capabilitiesForDocuments(
      workspaceId,
      actor,
      [for (final child in rawChildren) child.id],
    );
    final visibleChildren = <DocumentSummary>[];
    for (final child in rawChildren) {
      final childCaps = childCapsMap[child.id] ?? DocumentCapabilities.none;
      if (!childCaps.canView) {
        continue;
      }
      visibleChildren.add(
        DocumentSummary(document: child, capabilities: childCaps),
      );
    }
    return (
      document: doc,
      capabilities: caps,
      prefs: prefs,
      children: visibleChildren,
    );
  }

  /// Lists documents visible to [actor] in [workspaceId], applying [filter],
  /// optional [kind], optional [parentId], and optional FTS5 [search].
  Future<List<DocumentSummary>> listSummaries({
    required String workspaceId,
    required RebacSubject actor,
    DocumentListFilter filter = DocumentListFilter.recent,
    DocumentKind? kind,
    String? parentId,
    String? search,
    bool includeBlocks = false,
  }) async {
    final neededPermission = filter == DocumentListFilter.trash
        ? DocumentPermission.delete
        : DocumentPermission.view;
    final accessibleIds = await _rebac.listAccessibleDocumentIds(
      workspaceId,
      actor,
      neededPermission,
    );
    if (accessibleIds.isEmpty) {
      return const [];
    }

    final trimmedSearch = search?.trim() ?? '';
    final List<DocumentHead> heads;
    if (trimmedSearch.isNotEmpty && filter != DocumentListFilter.trash) {
      heads = [
        for (final found in await _repo.search(
          workspaceId,
          trimmedSearch,
          limit: _searchScanLimit,
        ))
          DocumentHead.of(found),
      ];
    } else {
      heads = await _repo.listByWorkspace(
        workspaceId,
        includeDeleted: filter == DocumentListFilter.trash,
        onlyDeleted: filter == DocumentListFilter.trash,
      );
    }
    final bodyHeads = {for (final h in heads) h.document.id: h.bodyHead};
    final rows = [for (final h in heads) h.document];

    final prefsMap = actor.type == 'user'
        ? await _repo.getUserPrefsForWorkspace(workspaceId, actor.id)
        : const <String, DocumentUserPrefs>{};
    final sharing = await _rebac.summarizeWorkspaceSharing(workspaceId);

    // Count visible direct children per parent.
    final childCounts = <String, int>{};
    for (final d in rows) {
      if (!d.isDeleted && d.parentId != null && accessibleIds.contains(d.id)) {
        childCounts[d.parentId!] = (childCounts[d.parentId!] ?? 0) + 1;
      }
    }

    final candidates = <Document>[];
    for (final doc in rows) {
      if (!accessibleIds.contains(doc.id)) {
        continue;
      }
      if (!includeBlocks && doc.kind == DocumentKind.blocks) {
        continue;
      }
      if (kind != null && doc.kind != kind) {
        continue;
      }
      if (parentId != null && doc.parentId != parentId) {
        continue;
      }
      candidates.add(doc);
    }

    final capsMap = await _rebac.capabilitiesForDocuments(workspaceId, actor, [
      for (final doc in candidates) doc.id,
    ]);

    final out = <DocumentSummary>[];
    for (final doc in candidates) {
      final caps = capsMap[doc.id] ?? DocumentCapabilities.none;
      // "Mine" is what the caller created or owns: a document an agent made
      // for them (they are its co-owner) belongs here, not under "shared".
      final isMine =
          (doc.createdByType == actor.type && doc.createdById == actor.id) ||
          caps.canShare;
      if (filter == DocumentListFilter.mine && !isMine) {
        continue;
      }
      if (filter == DocumentListFilter.shared && isMine) {
        continue;
      }
      final shareInfo = sharing[doc.id];
      out.add(
        DocumentSummary(
          document: doc,
          capabilities: caps,
          prefs: prefsMap[doc.id],
          childCount: childCounts[doc.id] ?? 0,
          isShared: shareInfo?.isShared ?? false,
          isWorkspaceShared: shareInfo?.isWorkspaceShared ?? false,
          excerpt: documentExcerpt(doc.kind, bodyHeads[doc.id] ?? ''),
        ),
      );
    }

    if (filter == DocumentListFilter.recent) {
      out.sort((a, b) {
        final aPinned = a.prefs?.pinned ?? false;
        final bPinned = b.prefs?.pinned ?? false;
        if (aPinned != bPinned) {
          return aPinned ? -1 : 1;
        }
        // Last edit, the time each card shows. Opening a document does not
        // move it.
        final byTime = b.document.updatedAt.compareTo(a.document.updatedAt);
        return byTime != 0 ? byTime : a.document.id.compareTo(b.document.id);
      });
    }
    if (trimmedSearch.isNotEmpty && out.length > _searchResultLimit) {
      return out.sublist(0, _searchResultLimit);
    }
    return out;
  }

  /// Updates title, content, or icon with optimistic concurrency and 5-minute
  /// human autosave revision coalescing.
  ///
  /// [baseRevisionId] guards the body: a [content] write based on a revision
  /// whose body is no longer the head's is refused with
  /// [ConcurrencyConflictException]. A title or icon change never conflicts,
  /// and neither does a body write over a head that only differs from its base
  /// by title. Every body change gives the head a new revision id, coalesced
  /// or not, so the id a client holds always names exactly one body.
  Future<Document> update({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
    String? title,
    String? content,
    DocumentIcon? icon,
    bool clearIcon = false,
    String? baseRevisionId,
    String? summary,
    bool forceNewRevision = false,
  }) async {
    var dropped = const <String>{};
    // Read, check and write as one unit: two saves based on the same revision
    // must not both pass the check.
    final updated = await _repo.transaction(workspaceId, () async {
      final doc = await _requirePermission(
        workspaceId: workspaceId,
        actor: actor,
        documentId: documentId,
        permission: DocumentPermission.edit,
      );
      if (content != null &&
          baseRevisionId != null &&
          baseRevisionId.isNotEmpty &&
          baseRevisionId != doc.currentRevisionId) {
        final base = await _repo.getRevisionById(workspaceId, baseRevisionId);
        if (base == null ||
            base.documentId != documentId ||
            base.content != doc.content) {
          throw ConcurrencyConflictException(
            'Document $documentId was modified by another editor '
            '(expected revision $baseRevisionId, current '
            '${doc.currentRevisionId}).',
          );
        }
      }

      final nextTitle = title == null ? doc.title : title.trim();
      if (nextTitle.isEmpty) {
        throw const ValidationException('Document title must not be empty.');
      }
      if (nextTitle.length > maxTitleLength) {
        throw const ValidationException(
          'Document title must not exceed $maxTitleLength characters.',
        );
      }
      final nextContent = content ?? doc.content;
      if (nextContent.length > maxContentLength) {
        throw const ValidationException(
          'Document content exceeds maximum size of $maxContentLength bytes.',
        );
      }
      if (content != null) {
        _requireBodyOfKind(doc.kind, content);
      }
      final now = DateTime.now().toUtc();

      final contentChanged = nextContent != doc.content;
      final contentOrTitleChanged = nextTitle != doc.title || contentChanged;
      var nextRevisionId = doc.currentRevisionId;

      if (contentOrTitleChanged || forceNewRevision) {
        final latest = await _repo.getLatestRevision(workspaceId, documentId);
        final canCoalesce =
            !forceNewRevision &&
            summary == null &&
            actor.type == 'user' &&
            latest != null &&
            latest.authorType == actor.type &&
            latest.authorId == actor.id &&
            now.difference(latest.createdAt) <= autosaveCoalesceWindow;

        if (canCoalesce) {
          // Coalescing keeps one history entry, not one token: a second
          // editor (or this user's other window) holding the old id must be
          // told its base is gone, and a canvas snapshot rendered from the old
          // body must not pass for a picture of the new one.
          final rotatedId = contentChanged ? _uuid.v4() : latest.id;
          await _repo.updateRevisionContent(
            workspaceId,
            latest.id,
            title: nextTitle,
            content: nextContent,
            newId: contentChanged ? rotatedId : null,
          );
          nextRevisionId = rotatedId;
        } else {
          final nextNumber = latest == null ? 1 : latest.revisionNumber + 1;
          final revId = _uuid.v4();
          final rev = DocumentRevision(
            id: revId,
            documentId: documentId,
            workspaceId: workspaceId,
            revisionNumber: nextNumber,
            title: nextTitle,
            content: nextContent,
            baseRevisionId: doc.currentRevisionId,
            authorType: actor.type,
            authorId: actor.id,
            summary: summary,
            createdAt: now,
          );
          await _repo.addRevision(rev);
          nextRevisionId = revId;
        }
      }

      final invalidateCanvasPreview =
          doc.kind == DocumentKind.canvas && contentChanged;
      final next = doc.copyWith(
        title: nextTitle,
        content: nextContent,
        icon: icon,
        clearIcon: clearIcon,
        currentRevisionId: nextRevisionId,
        clearPreviewBlobRef: invalidateCanvasPreview,
        clearPreviewRevisionId: invalidateCanvasPreview,
        updatedByType: actor.type,
        updatedById: actor.id,
        updatedAt: now,
      );
      await _repo.upsert(next);
      // A board only. A picture taken out of a text stays with the text's
      // history, which restores it; a board's files are large, and a node
      // deleted from one is meant to take its file with it.
      if (contentChanged && doc.kind == DocumentKind.canvas) {
        dropped = blobRefsIn(doc.content).difference(blobRefsIn(nextContent));
      }
      return next;
    });
    _publishDocChanged(workspaceId, documentId);
    _publishFilesDropped(workspaceId, documentId, dropped);
    return updated;
  }

  /// Updates the cached canvas PNG preview blob reference.
  Future<Document> updatePreview({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
    required String blobRef,
    required String revisionId,
  }) async {
    if (!_blobRefPattern.hasMatch(blobRef)) {
      throw const ValidationException('Invalid preview blob_ref format.');
    }
    final updated = await _repo.transaction(workspaceId, () async {
      final doc = await _requirePermission(
        workspaceId: workspaceId,
        actor: actor,
        documentId: documentId,
        permission: DocumentPermission.edit,
      );
      if (doc.kind != DocumentKind.canvas) {
        throw const ValidationException(
          'Previews are only supported on canvas documents.',
        );
      }
      if (doc.currentRevisionId == null ||
          revisionId != doc.currentRevisionId) {
        throw ConcurrencyConflictException(
          'Preview revision $revisionId does not match current revision '
          '${doc.currentRevisionId}.',
        );
      }
      final next = doc.copyWith(
        previewBlobRef: blobRef,
        previewRevisionId: revisionId,
      );
      await _repo.upsert(next);
      return next;
    });
    _publishDocChanged(workspaceId, documentId);
    return updated;
  }

  /// Moves [documentId] under [parentId] (or root when null), updating the
  /// structural ReBAC `parent` tuple atomically after cycle verification.
  Future<Document> move({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
    required String? parentId,
  }) async {
    final updated = await _repo.transaction(workspaceId, () async {
      final doc = await _requirePermission(
        workspaceId: workspaceId,
        actor: actor,
        documentId: documentId,
        permission: DocumentPermission.share,
      );
      final targetParent = (parentId == null || parentId.isEmpty)
          ? null
          : parentId;
      if (targetParent != null) {
        await _requirePermission(
          workspaceId: workspaceId,
          actor: actor,
          documentId: targetParent,
          permission: DocumentPermission.edit,
        );
        final ancestors = await _ancestorChainLength(
          workspaceId,
          targetParent,
          movingId: documentId,
        );
        final height = await _subtreeHeight(workspaceId, documentId);
        if (ancestors + height - 1 > maxNestingDepth) {
          throw const ValidationException(
            'Documents cannot be nested more than $maxNestingDepth levels '
            'deep.',
          );
        }
      }

      final now = DateTime.now().toUtc();
      await _rebacRepo.replaceRelation(
        workspaceId,
        RebacObject.document(documentId),
        DocumentRelation.parent.storageName,
        targetParent == null ? null : RebacSubject.document(targetParent),
        grantedBy: actor.canonical,
        createdAt: now,
      );
      final next = doc.copyWith(
        parentId: targetParent,
        clearParentId: targetParent == null,
        updatedByType: actor.type,
        updatedById: actor.id,
        updatedAt: now,
      );
      await _repo.upsert(next);
      return next;
    });
    _publishDocChanged(workspaceId, documentId);
    _publishTupleChanged(workspaceId, documentId);
    return updated;
  }

  /// Clones a readable document into a new document owned by [actor].
  Future<Document> duplicate({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
    String? newTitle,
  }) async {
    final source = await _requirePermission(
      workspaceId: workspaceId,
      actor: actor,
      documentId: documentId,
      permission: DocumentPermission.view,
    );
    String? targetParentId;
    if (source.parentId != null &&
        await _repo.getById(workspaceId, source.parentId!) != null &&
        await _rebac.checkDocument(
          workspaceId,
          actor,
          source.parentId!,
          DocumentPermission.edit,
        ) &&
        await _ancestorChainLength(workspaceId, source.parentId!) <=
            maxNestingDepth) {
      targetParentId = source.parentId;
    }
    const copySuffix = ' (copy)';
    final requested = newTitle?.trim() ?? '';
    final String copyTitle;
    if (requested.isNotEmpty) {
      copyTitle = requested;
    } else {
      const room = maxTitleLength - copySuffix.length;
      final base = source.title.length > room
          ? source.title.substring(0, room).trimRight()
          : source.title;
      copyTitle = '$base$copySuffix';
    }
    return create(
      workspaceId: workspaceId,
      actor: actor,
      title: copyTitle,
      kind: source.kind,
      content: source.content,
      parentId: targetParentId,
      icon: source.icon,
    );
  }

  /// Soft-deletes [documentId] (or permanently deletes when [permanent] is true).
  Future<void> delete({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
    bool permanent = false,
  }) async {
    var dropped = const <String>{};
    final changed = await _repo.transaction(workspaceId, () async {
      final doc = await _requirePermission(
        workspaceId: workspaceId,
        actor: actor,
        documentId: documentId,
        permission: DocumentPermission.delete,
        includeDeleted: true,
      );
      if (permanent) {
        // In the trash it still held its files: it could come back.
        dropped = blobRefsIn(doc.content);
        await _repo.hardDelete(workspaceId, documentId);
        await _rebacRepo.deleteForObject(
          workspaceId,
          RebacObject.document(documentId),
        );
        await _rebacRepo.deleteForSubject(
          workspaceId,
          RebacSubject.document(documentId),
        );
        return true;
      }
      if (doc.isDeleted) {
        return false;
      }
      final now = DateTime.now().toUtc();
      await _repo.upsert(
        doc.copyWith(deletedAt: now, deletedById: actor.id, updatedAt: now),
      );
      // Sub-pages stop inheriting from a page in the trash; [restore] links
      // them again.
      await _rebacRepo.deleteForSubject(
        workspaceId,
        RebacSubject.document(documentId),
      );
      return true;
    });
    if (changed) {
      _publishDocChanged(workspaceId, documentId, deleted: true);
      _publishTupleChanged(workspaceId, documentId);
      _publishFilesDropped(workspaceId, documentId, dropped);
    }
  }

  /// Restores a soft-deleted document from trash.
  ///
  /// A document whose parent is gone or still in the trash comes back as a
  /// root document: it must not point at, or inherit grants from, a page
  /// nobody can open.
  Future<Document> restore({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
  }) async {
    final restored = await _repo.transaction(workspaceId, () async {
      final doc = await _requirePermission(
        workspaceId: workspaceId,
        actor: actor,
        documentId: documentId,
        permission: DocumentPermission.delete,
        includeDeleted: true,
      );
      final now = DateTime.now().toUtc();
      final parentId = doc.parentId;
      final parent = parentId == null
          ? null
          : await _repo.getById(workspaceId, parentId);
      final next = doc.copyWith(
        clearDeletedAt: true,
        clearDeletedById: true,
        clearParentId: parent == null,
        updatedAt: now,
      );
      await _repo.upsert(next);
      await _rebacRepo.replaceRelation(
        workspaceId,
        RebacObject.document(documentId),
        DocumentRelation.parent.storageName,
        parent == null ? null : RebacSubject.document(parent.id),
        grantedBy: actor.canonical,
        createdAt: now,
      );
      final children = await _repo.listChildren(workspaceId, documentId);
      for (final child in children) {
        await _rebacRepo.replaceRelation(
          workspaceId,
          RebacObject.document(child.id),
          DocumentRelation.parent.storageName,
          RebacSubject.document(documentId),
          grantedBy: actor.canonical,
          createdAt: now,
        );
      }
      return next;
    });
    _publishDocChanged(workspaceId, documentId);
    _publishTupleChanged(workspaceId, documentId);
    return restored;
  }

  /// Lists immutable revisions of [documentId] after checking `view`.
  Future<List<DocumentRevision>> listRevisions({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
  }) async {
    await _requirePermission(
      workspaceId: workspaceId,
      actor: actor,
      documentId: documentId,
      permission: DocumentPermission.view,
    );
    return _repo.getRevisions(workspaceId, documentId);
  }

  /// Reads one revision of [documentId], body included, after checking
  /// `view`. A revision of another document is not found.
  Future<DocumentRevision> getRevision({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
    required String revisionId,
  }) async {
    await _requirePermission(
      workspaceId: workspaceId,
      actor: actor,
      documentId: documentId,
      permission: DocumentPermission.view,
    );
    final revision = await _repo.getRevisionById(workspaceId, revisionId);
    if (revision == null || revision.documentId != documentId) {
      throw NotFoundException('Revision $revisionId not found.');
    }
    return revision;
  }

  /// Restores [revisionId] by appending a new head revision.
  Future<Document> restoreRevision({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
    required String revisionId,
  }) async {
    await _requirePermission(
      workspaceId: workspaceId,
      actor: actor,
      documentId: documentId,
      permission: DocumentPermission.edit,
    );
    final target = await _repo.getRevisionById(workspaceId, revisionId);
    if (target == null || target.documentId != documentId) {
      throw NotFoundException('Revision $revisionId not found.');
    }
    return update(
      workspaceId: workspaceId,
      actor: actor,
      documentId: documentId,
      title: target.title,
      content: target.content,
      summary: 'Restored revision ${target.revisionNumber}',
      forceNewRevision: true,
    );
  }

  /// Updates caller's personal `pinned`, `favorited`, `lastViewedAt` or
  /// canvas position prefs.
  Future<DocumentUserPrefs> setUserPrefs({
    required String workspaceId,
    required String userId,
    required String documentId,
    bool? pinned,
    bool? favorited,
    bool recordView = false,
    CanvasViewport? canvasViewport,
  }) async {
    await _requirePermission(
      workspaceId: workspaceId,
      actor: RebacSubject.user(userId),
      documentId: documentId,
      permission: DocumentPermission.view,
    );
    final existing =
        await _repo.getUserPrefs(workspaceId, documentId, userId) ??
        DocumentUserPrefs(
          documentId: documentId,
          workspaceId: workspaceId,
          userId: userId,
        );
    final updated = existing.copyWith(
      pinned: pinned,
      favorited: favorited,
      lastViewedAt: recordView ? DateTime.now().toUtc() : null,
      canvasViewport: canvasViewport,
    );
    await _repo.upsertUserPrefs(updated);
    // A canvas position is read once, on opening the canvas: moving around
    // one is not news to anyone watching the document.
    if (pinned != null || favorited != null || recordView) {
      _publishDocChanged(workspaceId, documentId);
    }
    return updated;
  }

  /// Lists direct + inherited grants on [documentId].
  Future<List<DocumentGrantView>> listGrants({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
  }) async {
    await _requirePermission(
      workspaceId: workspaceId,
      actor: actor,
      documentId: documentId,
      permission: DocumentPermission.view,
    );
    // An inherited grant is shown (it decides who can open this document),
    // but an ancestor the caller cannot view keeps its title to itself.
    return _rebac.expandDocumentGrants(
      workspaceId,
      documentId,
      (id) async =>
          await _rebac.checkDocument(
            workspaceId,
            actor,
            id,
            DocumentPermission.view,
          )
          ? _repo.getById(workspaceId, id)
          : null,
    );
  }

  /// Grants [relation] (`owner`, `editor`, `viewer`) on [documentId] to
  /// [subject]. Replaces any prior sharing role held by the exact same
  /// [subject] so a user/group never carries conflicting `viewer` + `editor`.
  Future<void> grant({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
    required DocumentRelation relation,
    required RebacSubject subject,
  }) async {
    if (relation == DocumentRelation.parent) {
      throw const ValidationException('Use move() to set parent document.');
    }
    _rebac.schema.validateGrantSubject(
      workspaceId,
      'document',
      relation.storageName,
      subject,
    );
    await _repo.transaction(workspaceId, () async {
      await _requirePermission(
        workspaceId: workspaceId,
        actor: actor,
        documentId: documentId,
        permission: DocumentPermission.share,
      );
      // A grant to someone outside the workspace would sit unseen until the
      // day that id joins, and then open the document to them.
      if ((subject.type == 'user' || subject.type == 'agent') &&
          !await _rebac.isWorkspaceMember(workspaceId, subject)) {
        throw ValidationException(
          '${subject.canonical} is not a member of this workspace.',
        );
      }

      final object = RebacObject.document(documentId);
      final existing = await _rebacRepo.tuplesForObject(workspaceId, object);
      final currentOwners = existing
          .where((t) => t.relation == DocumentRelation.owner.storageName)
          .length;
      final subjectIsOwner = existing.any(
        (t) =>
            t.relation == DocumentRelation.owner.storageName &&
            t.subject == subject,
      );
      if (subjectIsOwner &&
          relation != DocumentRelation.owner &&
          currentOwners <= 1) {
        throw const ValidationException(
          'Cannot downgrade the last owner of a document.',
        );
      }

      await _rebacRepo.replaceForObjectAndSubject(
        workspaceId,
        object,
        subject,
        clearRelations: const ['owner', 'editor', 'viewer'],
        newRelation: relation.storageName,
        grantedBy: actor.canonical,
        createdAt: DateTime.now().toUtc(),
      );
    });
    _publishTupleChanged(workspaceId, documentId);
  }

  /// Revokes [relation] for [subject] on [documentId], refusing removal of the
  /// last owner.
  Future<void> revoke({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
    required DocumentRelation relation,
    required RebacSubject subject,
  }) async {
    if (relation == DocumentRelation.parent) {
      throw const ValidationException('Use move() to remove parent document.');
    }
    await _repo.transaction(workspaceId, () async {
      await _requirePermission(
        workspaceId: workspaceId,
        actor: actor,
        documentId: documentId,
        permission: DocumentPermission.share,
      );
      if (relation == DocumentRelation.owner) {
        final existing = await _rebacRepo.tuplesForObject(
          workspaceId,
          RebacObject.document(documentId),
        );
        final owners = existing
            .where((t) => t.relation == DocumentRelation.owner.storageName)
            .toList();
        if (owners.any((t) => t.subject == subject) && owners.length <= 1) {
          throw const ValidationException(
            'Cannot remove the last owner of a document.',
          );
        }
      }
      await _rebacRepo.deleteTuple(
        workspaceId,
        RebacObject.document(documentId),
        relation.storageName,
        subject,
      );
    });
    _publishTupleChanged(workspaceId, documentId);
  }

  /// The documents (the trash included) that nobody could share, move or
  /// delete once [userId] is gone from [workspaceId]: they hold `owner` on
  /// each, and no other owner is left to act ([_hasActingOwner]).
  Future<List<Document>> listSolelyOwnedBy({
    required String workspaceId,
    required String userId,
  }) async {
    final leaving = RebacSubject.user(userId);
    final owned = await _rebacRepo.tuplesForSubject(
      workspaceId,
      leaving,
      objectType: 'document',
    );
    final out = <Document>[];
    for (final tuple in owned) {
      if (tuple.relation != DocumentRelation.owner.storageName) {
        continue;
      }
      final doc = await _repo.getById(
        workspaceId,
        tuple.object.id,
        includeDeleted: true,
      );
      if (doc == null) {
        continue;
      }
      final others = await _rebacRepo.tuplesForObject(
        workspaceId,
        tuple.object,
      );
      if (!await _hasActingOwner(workspaceId, others, except: leaving)) {
        out.add(doc);
      }
    }
    return out;
  }

  /// Gives the documents only [fromUserId] owns ([listSolelyOwnedBy]) to
  /// [toUserId] as owner, for a member about to be removed from
  /// [workspaceId] (their own grants go with the membership). Returns how
  /// many documents changed owner.
  ///
  /// [toUserId] must be a member. With null, the call is refused
  /// ([DocumentsNeedOwnerException]) when a document would be left without
  /// an owner. [grantedBy] is who decided.
  Future<int> handOverSolelyOwned({
    required String workspaceId,
    required String fromUserId,
    required String? toUserId,
    required String grantedBy,
  }) async {
    final heir = toUserId == null ? null : RebacSubject.user(toUserId);
    if (heir != null) {
      if (toUserId == fromUserId) {
        throw const ValidationException(
          'The new owner must be someone other than the person leaving.',
        );
      }
      if (!await _rebac.isWorkspaceMember(workspaceId, heir)) {
        throw const ValidationException(
          'The new owner is not a member of this workspace.',
        );
      }
    }
    final handed = await _repo.transaction(workspaceId, () async {
      final orphans = await listSolelyOwnedBy(
        workspaceId: workspaceId,
        userId: fromUserId,
      );
      if (orphans.isNotEmpty && heir == null) {
        throw DocumentsNeedOwnerException(orphans.length);
      }
      for (final doc in orphans) {
        await _makeOwner(workspaceId, doc.id, heir!, grantedBy);
      }
      return [for (final doc in orphans) doc.id];
    });
    for (final id in handed) {
      _publishTupleChanged(workspaceId, id);
    }
    return handed.length;
  }

  /// Whether one of a document's [tuples] names an owner who can act on it:
  /// a person who is a member, or a group (the workspace, a team). An agent
  /// alone does not count, since no person could then reach the document to
  /// change that. [except] is an owner to look past.
  Future<bool> _hasActingOwner(
    String workspaceId,
    Iterable<RebacTuple> tuples, {
    required RebacSubject except,
  }) async {
    for (final tuple in tuples) {
      final subject = tuple.subject;
      if (tuple.relation != DocumentRelation.owner.storageName ||
          subject == except ||
          subject.type == 'agent') {
        continue;
      }
      if (subject.type != 'user' ||
          await _rebac.isWorkspaceMember(workspaceId, subject)) {
        return true;
      }
    }
    return false;
  }

  Future<void> _makeOwner(
    String workspaceId,
    String documentId,
    RebacSubject owner,
    String grantedBy,
  ) => _rebacRepo.replaceForObjectAndSubject(
    workspaceId,
    RebacObject.document(documentId),
    owner,
    clearRelations: const ['owner', 'editor', 'viewer'],
    newRelation: DocumentRelation.owner.storageName,
    grantedBy: grantedBy,
    createdAt: DateTime.now().toUtc(),
  );

  /// Number of documents on the chain from [parentId] up to its root,
  /// [parentId] included: how many ancestors a page placed under it has.
  ///
  /// Walks `parent_id`, documents in the trash included: a trashed page keeps
  /// its place in the tree and comes back to it on restore, so a move that
  /// only looked at live pages could close a loop through one. Throws
  /// [ValidationException] when [movingId] is on the chain.
  Future<int> _ancestorChainLength(
    String workspaceId,
    String parentId, {
    String? movingId,
  }) async {
    final visited = <String>{};
    String? cursor = parentId;
    var length = 0;
    while (cursor != null && visited.add(cursor)) {
      if (cursor == movingId) {
        throw const ValidationException(
          'Cannot move a document into itself or one of its descendants.',
        );
      }
      length++;
      cursor = (await _repo.getById(
        workspaceId,
        cursor,
        includeDeleted: true,
      ))?.parentId;
    }
    return length;
  }

  /// Levels in the live subtree rooted at [documentId] (1 for a page without
  /// sub-pages). Stops counting once past [maxNestingDepth].
  Future<int> _subtreeHeight(String workspaceId, String documentId) async {
    final visited = <String>{documentId};
    var level = <String>[documentId];
    var height = 0;
    while (level.isNotEmpty && height <= maxNestingDepth) {
      height++;
      final next = <String>[];
      final children = await Future.wait([
        for (final id in level) _repo.listChildren(workspaceId, id),
      ]);
      for (final siblings in children) {
        for (final child in siblings) {
          if (visited.add(child.id)) {
            next.add(child.id);
          }
        }
      }
      level = next;
    }
    return height;
  }

  Future<Document> _requirePermission({
    required String workspaceId,
    required RebacSubject actor,
    required String documentId,
    required DocumentPermission permission,
    bool includeDeleted = false,
  }) async {
    final doc = await _repo.getById(
      workspaceId,
      documentId,
      includeDeleted: includeDeleted,
    );
    if (doc == null) {
      throw NotFoundException('Document $documentId not found.');
    }
    final canView = await _rebac.checkDocument(
      workspaceId,
      actor,
      documentId,
      DocumentPermission.view,
    );
    if (!canView) {
      // Existence hiding: never disclose an ID the caller cannot view.
      throw NotFoundException('Document $documentId not found.');
    }
    if (permission == DocumentPermission.view) {
      return doc;
    }
    final allowed = await _rebac.checkDocument(
      workspaceId,
      actor,
      documentId,
      permission,
    );
    if (!allowed) {
      throw DocumentPermissionDeniedException(
        'Missing ${permission.name} permission on document $documentId.',
      );
    }
    return doc;
  }

  void _publishDocChanged(
    String workspaceId,
    String documentId, {
    bool deleted = false,
  }) {
    _events?.publish(
      DocumentChanged(
        workspaceId: workspaceId,
        documentId: documentId,
        deleted: deleted,
        occurredAt: DateTime.now().toUtc(),
      ),
    );
  }

  void _publishFilesDropped(
    String workspaceId,
    String documentId,
    Set<String> refs,
  ) {
    if (refs.isEmpty) {
      return;
    }
    _events?.publish(
      DocumentFilesDropped(
        workspaceId: workspaceId,
        documentId: documentId,
        refs: refs,
        occurredAt: DateTime.now().toUtc(),
      ),
    );
  }

  void _publishTupleChanged(String workspaceId, String documentId) {
    _events?.publish(
      RebacTupleChanged(
        workspaceId: workspaceId,
        objectType: 'document',
        objectId: documentId,
        occurredAt: DateTime.now().toUtc(),
      ),
    );
  }
}
