import 'dart:convert';

import 'package:cc_domain/cc_domain.dart'
    show
        ConcurrencyConflictException,
        DocumentPermissionDeniedException,
        NotFoundException,
        ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_repository.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_codec.dart';
import 'package:cc_domain/features/documents/domain/services/document_service.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_harness/tools.dart' show ArgShape, wrongArgumentType;

/// Optional loader returning `(base64Data, mediaType)` for a workspace blob ref.
typedef DocumentPreviewImageLoader =
    Future<({String base64Data, String mediaType})?> Function(
      String workspaceId,
      String blobRef,
    );

/// Lists workspace documents accessible to the calling agent under ReBAC.
class ListDocumentsTool extends McpTool {
  /// Creates a [ListDocumentsTool].
  ListDocumentsTool({required this._service});

  final DocumentService _service;

  @override
  String get name => 'list_documents';

  @override
  Set<String> get forcedScopeKeys => const {'agent_id'};

  @override
  Set<String> get requiredScopeKeys => const {'workspace_id', 'agent_id'};

  @override
  String get description =>
      'Lists workspace documents (text and canvas) that you have permission to '
      'view via Zanzibar ReBAC. Supports optional search query, kind filter, '
      'and parent_id filter.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'agent_id': {'type': 'string', 'description': 'Your agent ID.'},
      'query': {
        'type': 'string',
        'description': 'Optional FTS search query across title and body.',
      },
      'kind': {
        'type': 'string',
        'enum': ['text', 'canvas'],
        'description': 'Optional document kind filter.',
      },
      'parent_id': {
        'type': 'string',
        'description': 'Optional parent document id to list sub-pages.',
      },
      'limit': {
        'type': 'integer',
        'description': 'Maximum results to return (default 50).',
      },
    },
    'required': ['workspace_id', 'agent_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final wrongType = wrongArgumentType(arguments, const {
      'kind': ArgShape.string,
      'parent_id': ArgShape.string,
      'query': ArgShape.string,
    });
    if (wrongType != null) {
      return CallResult.error(McpTool.missingArgument(wrongType));
    }
    final (workspaceId, wsErr) = McpTool.requireString(
      arguments,
      'workspace_id',
    );
    if (wsErr != null) {
      return wsErr;
    }
    final (agentId, agentErr) = McpTool.requireString(arguments, 'agent_id');
    if (agentErr != null) {
      return agentErr;
    }

    final kindRaw = arguments['kind'] as String?;
    final kind = kindRaw == null ? null : DocumentKind.tryParse(kindRaw);
    final limit = McpTool.clampLimit(arguments, 50);
    final summaries = await _service.listSummaries(
      workspaceId: workspaceId!,
      actor: RebacSubject.agent(agentId!),
      kind: kind,
      parentId: arguments['parent_id'] as String?,
      search: arguments['query'] as String?,
    );
    final page = summaries.take(limit).toList();
    return CallResult.success(
      jsonEncode({
        'documents': [
          for (final s in page)
            {
              'id': s.document.id,
              'title': s.document.title,
              'kind': s.document.kind.storageName,
              'parent_id': s.document.parentId,
              'current_revision_id': s.document.currentRevisionId,
              'can_edit': s.capabilities.canEdit,
              'can_delete': s.capabilities.canDelete,
              'child_count': s.childCount,
              'updated_at': s.document.updatedAt.toUtc().toIso8601String(),
            },
        ],
        'count': page.length,
        'total': summaries.length,
      }),
    );
  }
}

/// What a canvas body looks like, for the tools that take one.
const String canvasFormatHint =
    'JSON Canvas (jsoncanvas.org) is {"nodes":[...],"edges":[...]}. A node has '
    'id, type (text, file, link or group), x, y, width, height, and text '
    '(Markdown), url or label by type; optional color ("1"-"6" or "#rrggbb") '
    'and, on a text node, style.shape (rectangle, ellipse, diamond or none) '
    'and style.background (a group takes style.background too). A link node '
    'with "embed":true shows its https page, picture, video or PDF on the '
    'board instead of a card. A file node shows a picture, video or PDF only '
    'for a stored file ("file":"blob:sha256:<hash>", with optional name and '
    'mime); any other file value is a card naming it. An edge has id, '
    'fromNode, toNode, and optional '
    'fromSide/toSide (top, right, bottom, left), toEnd (arrow or none), label '
    'and color. Later nodes are drawn on top; a group holds the nodes inside '
    'its box.';

/// What the board will leave out of the canvas body just saved, for the
/// agent that wrote it: a node of an unknown type, an edge to a node that
/// is not there. The body is stored as written.
List<String> _canvasWarnings(DocumentKind kind, String content) =>
    kind == DocumentKind.canvas && content.trim().isNotEmpty
    ? CanvasCodec.parse(content).issues.take(20).toList()
    : const [];

/// Reads a single document (Markdown or JSON Canvas + fresh canvas preview if
/// available) after verifying ReBAC `view` permission.
class ReadDocumentTool extends McpTool {
  /// Creates a [ReadDocumentTool].
  ReadDocumentTool({
    required this._service,
    this._loadPreviewImage,
  });

  final DocumentService _service;
  final DocumentPreviewImageLoader? _loadPreviewImage;

  @override
  String get name => 'read_document';

  @override
  Set<String> get forcedScopeKeys => const {'agent_id'};

  @override
  Set<String> get requiredScopeKeys => const {'workspace_id', 'agent_id'};

  @override
  String get description =>
      'Reads a workspace document\'s metadata, permissions, and full content '
      '(Markdown for text documents, JSON Canvas source — and PNG screenshot '
      'when available — for canvas documents).';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'agent_id': {'type': 'string', 'description': 'Your agent ID.'},
      'document_id': {'type': 'string', 'description': 'Document ID.'},
    },
    'required': ['workspace_id', 'agent_id', 'document_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final (workspaceId, wsErr) = McpTool.requireString(
      arguments,
      'workspace_id',
    );
    if (wsErr != null) {
      return wsErr;
    }
    final (agentId, agentErr) = McpTool.requireString(arguments, 'agent_id');
    if (agentErr != null) {
      return agentErr;
    }
    final (docId, docErr) = McpTool.requireString(arguments, 'document_id');
    if (docErr != null) {
      return docErr;
    }

    try {
      final detail = await _service.getDetail(
        workspaceId: workspaceId!,
        actor: RebacSubject.agent(agentId!),
        documentId: docId!,
      );
      final doc = detail.document;
      final payload = jsonEncode({
        'id': doc.id,
        'title': doc.title,
        'kind': doc.kind.storageName,
        'parent_id': doc.parentId,
        'current_revision_id': doc.currentRevisionId,
        'can_edit': detail.capabilities.canEdit,
        'can_delete': detail.capabilities.canDelete,
        'has_fresh_preview': doc.hasFreshPreview,
        'content': doc.content,
        'children': [
          for (final c in detail.children)
            {
              'id': c.document.id,
              'title': c.document.title,
              'kind': c.document.kind.storageName,
            },
        ],
        'updated_at': doc.updatedAt.toUtc().toIso8601String(),
      });

      if (doc.kind == DocumentKind.canvas &&
          doc.hasFreshPreview &&
          _loadPreviewImage != null) {
        final image = await _loadPreviewImage(
          workspaceId,
          doc.previewBlobRef!,
        );
        if (image != null) {
          return CallResult.withImages(payload, [
            (data: image.base64Data, mimeType: image.mediaType),
          ]);
        }
      }
      return CallResult.success(payload);
    } on NotFoundException catch (e) {
      return CallResult.error(e.message);
    } on DocumentPermissionDeniedException catch (e) {
      return CallResult.error(e.message);
    }
  }
}

/// Creates a new `text` (Markdown) or `canvas` (JSON Canvas) document.
///
/// Automatically grants `owner` to the calling agent AND to the active run's
/// requesting human user (when present) so the human sees and controls what
/// their agent created.
class CreateDocumentTool extends McpTool {
  /// Creates a [CreateDocumentTool].
  CreateDocumentTool({
    required this._service,
    AgentRunLogRepository? runLogRepository,
  }) : _runLogs = runLogRepository;

  final DocumentService _service;
  final AgentRunLogRepository? _runLogs;

  @override
  String get name => 'create_document';

  @override
  Set<String> get forcedScopeKeys => const {'agent_id', 'conversation_id'};

  @override
  Set<String> get requiredScopeKeys => const {'workspace_id', 'agent_id'};

  @override
  String get description =>
      'Creates a new workspace document (text Markdown or a JSON Canvas '
      'board). '
      'You and the user who requested your run become owners. Optionally '
      'nest under parent_id or share read-only with the workspace.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'agent_id': {'type': 'string', 'description': 'Your agent ID.'},
      'conversation_id': {
        'type': 'string',
        'description': 'Calling conversation ID (auto-filled by server scope).',
      },
      'title': {'type': 'string', 'description': 'Document title.'},
      'kind': {
        'type': 'string',
        'enum': ['text', 'canvas'],
        'description': 'Document kind (default text).',
      },
      'content': {
        'type': 'string',
        'description':
            'Initial Markdown (for text) or JSON Canvas 1.0 (for canvas). '
            '$canvasFormatHint',
      },
      'parent_id': {
        'type': 'string',
        'description': 'Optional parent document ID for sub-pages.',
      },
      'share_with_workspace': {
        'type': 'boolean',
        'description':
            'If true, grants workspace members view access (default false).',
      },
    },
    'required': ['workspace_id', 'agent_id', 'title'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final wrongType = wrongArgumentType(arguments, const {
      'kind': ArgShape.string,
      'conversation_id': ArgShape.string,
      'content': ArgShape.string,
      'parent_id': ArgShape.string,
    });
    if (wrongType != null) {
      return CallResult.error(McpTool.missingArgument(wrongType));
    }
    final (workspaceId, wsErr) = McpTool.requireString(
      arguments,
      'workspace_id',
    );
    if (wsErr != null) {
      return wsErr;
    }
    final (agentId, agentErr) = McpTool.requireString(arguments, 'agent_id');
    if (agentErr != null) {
      return agentErr;
    }
    final (title, titleErr) = McpTool.requireString(arguments, 'title');
    if (titleErr != null) {
      return titleErr;
    }

    final kindRaw = arguments['kind'] as String?;
    final kind = kindRaw == null
        ? DocumentKind.text
        : DocumentKind.tryParse(kindRaw);
    if (kind == null || kind == DocumentKind.blocks) {
      return CallResult.error('Invalid kind: must be "text" or "canvas".');
    }

    String? requesterUserId;
    if (_runLogs != null) {
      final convId = (arguments['conversation_id'] as String?)?.trim();
      if (convId != null && convId.isNotEmpty) {
        final convRuns = await _runLogs.activeByConversation(
          workspaceId!,
          convId,
        );
        for (final r in convRuns) {
          if (r.agentId == agentId &&
              r.requestedByUserId != null &&
              r.requestedByUserId!.isNotEmpty) {
            requesterUserId = r.requestedByUserId;
            break;
          }
        }
      }
      // Only without a conversation to look in: this agent's other active
      // run may belong to someone else, and a run nobody requested (a
      // schedule, a pipeline) must not hand its document to that person.
      if (requesterUserId == null && (convId == null || convId.isEmpty)) {
        final activeRun = await _runLogs.activeRunForAgent(
          workspaceId!,
          agentId!,
        );
        requesterUserId = activeRun?.requestedByUserId;
      }
    }

    try {
      final doc = await _service.create(
        workspaceId: workspaceId!,
        actor: RebacSubject.agent(agentId!),
        title: title!,
        kind: kind,
        content: (arguments['content'] as String?) ?? '',
        parentId: arguments['parent_id'] as String?,
        coOwnerUserId: requesterUserId,
        shareWithWorkspace: arguments['share_with_workspace'] == true,
      );
      final warnings = _canvasWarnings(doc.kind, doc.content);
      return CallResult.success(
        jsonEncode({
          'id': doc.id,
          'title': doc.title,
          'kind': doc.kind.storageName,
          'current_revision_id': doc.currentRevisionId,
          'parent_id': doc.parentId,
          if (warnings.isNotEmpty) 'canvas_warnings': warnings,
        }),
      );
    } on NotFoundException catch (e) {
      return CallResult.error(e.message);
    } on DocumentPermissionDeniedException catch (e) {
      return CallResult.error(e.message);
    } on ValidationException catch (e) {
      return CallResult.error(e.message);
    }
  }
}

/// Edits a document (surgical `old_text` -> `new_text` or full `content`
/// replacement) with ReBAC `edit` enforcement and optimistic concurrency.
class EditDocumentTool extends McpTool {
  /// Creates an [EditDocumentTool].
  EditDocumentTool({required this._service});

  final DocumentService _service;

  @override
  String get name => 'edit_document';

  @override
  Set<String> get forcedScopeKeys => const {'agent_id'};

  @override
  Set<String> get requiredScopeKeys => const {'workspace_id', 'agent_id'};

  @override
  String get description =>
      'Edits a document you have edit permission on. Read it first with '
      'read_document to get base_revision_id. Supply either (old_text + '
      'new_text) for an exact replacement, or full content, and/or title.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'agent_id': {'type': 'string', 'description': 'Your agent ID.'},
      'document_id': {'type': 'string', 'description': 'Document ID.'},
      'base_revision_id': {
        'type': 'string',
        'description':
            'current_revision_id from read_document (optimistic concurrency).',
      },
      'title': {'type': 'string', 'description': 'Optional new title.'},
      'content': {
        'type': 'string',
        'description':
            'Full replacement body (omit when using old_text/new_text). A '
            'canvas takes JSON Canvas 1.0. $canvasFormatHint',
      },
      'old_text': {
        'type': 'string',
        'description': 'Exact unique substring to replace.',
      },
      'new_text': {
        'type': 'string',
        'description': 'Replacement text for old_text.',
      },
      'summary': {
        'type': 'string',
        'description': 'Short summary of your edit for revision history.',
      },
    },
    'required': ['workspace_id', 'agent_id', 'document_id', 'base_revision_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final wrongType = wrongArgumentType(arguments, const {
      'content': ArgShape.string,
      'old_text': ArgShape.string,
      'new_text': ArgShape.string,
      'title': ArgShape.string,
      'summary': ArgShape.string,
    });
    if (wrongType != null) {
      return CallResult.error(McpTool.missingArgument(wrongType));
    }
    final (workspaceId, wsErr) = McpTool.requireString(
      arguments,
      'workspace_id',
    );
    if (wsErr != null) {
      return wsErr;
    }
    final (agentId, agentErr) = McpTool.requireString(arguments, 'agent_id');
    if (agentErr != null) {
      return agentErr;
    }
    final (docId, docErr) = McpTool.requireString(arguments, 'document_id');
    if (docErr != null) {
      return docErr;
    }
    final (baseRevId, revErr) = McpTool.requireString(
      arguments,
      'base_revision_id',
    );
    if (revErr != null) {
      return revErr;
    }

    final actor = RebacSubject.agent(agentId!);
    try {
      final detail = await _service.getDetail(
        workspaceId: workspaceId!,
        actor: actor,
        documentId: docId!,
      );
      if (!detail.capabilities.canEdit) {
        return CallResult.error(
          'Missing edit permission on document $docId.',
        );
      }

      String? nextContent = arguments['content'] as String?;
      final oldText = arguments['old_text'] as String?;
      final newText = arguments['new_text'] as String?;
      if (oldText != null) {
        if (newText == null) {
          return CallResult.error(
            'new_text is required when old_text is supplied.',
          );
        }
        if (nextContent != null) {
          return CallResult.error(
            'Provide either content OR (old_text + new_text), not both.',
          );
        }
        final current = detail.document.content;
        final first = current.indexOf(oldText);
        if (first < 0) {
          return CallResult.error(
            'old_text not found in document. Re-read with read_document.',
          );
        }
        if (current.indexOf(oldText, first + oldText.length) >= 0) {
          return CallResult.error(
            'old_text matched multiple locations; include more surrounding context.',
          );
        }
        nextContent = current.replaceFirst(oldText, newText);
      }

      final updated = await _service.update(
        workspaceId: workspaceId,
        actor: actor,
        documentId: docId,
        title: arguments['title'] as String?,
        content: nextContent,
        baseRevisionId: baseRevId,
        summary: arguments['summary'] as String?,
        forceNewRevision: true,
      );
      final warnings = nextContent == null
          ? const <String>[]
          : _canvasWarnings(updated.kind, nextContent);
      return CallResult.success(
        jsonEncode({
          'id': updated.id,
          'title': updated.title,
          'kind': updated.kind.storageName,
          'current_revision_id': updated.currentRevisionId,
          'updated_at': updated.updatedAt.toUtc().toIso8601String(),
          if (warnings.isNotEmpty) 'canvas_warnings': warnings,
        }),
      );
    } on NotFoundException catch (e) {
      return CallResult.error(e.message);
    } on DocumentPermissionDeniedException catch (e) {
      return CallResult.error(e.message);
    } on ConcurrencyConflictException catch (e) {
      return CallResult.error(
        '${e.message} Call read_document and retry with the latest base_revision_id.',
      );
    } on ValidationException catch (e) {
      return CallResult.error(e.message);
    }
  }
}

/// Soft-deletes a document after verifying ReBAC `delete` (`owner`) permission.
class DeleteDocumentTool extends McpTool {
  /// Creates a [DeleteDocumentTool].
  DeleteDocumentTool({required this._service});

  final DocumentService _service;

  @override
  String get name => 'delete_document';

  @override
  Set<String> get forcedScopeKeys => const {'agent_id'};

  @override
  Set<String> get requiredScopeKeys => const {'workspace_id', 'agent_id'};

  @override
  String get description =>
      'Soft-deletes a document you own into Recently Deleted.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {'type': 'string', 'description': 'Workspace ID.'},
      'agent_id': {'type': 'string', 'description': 'Your agent ID.'},
      'document_id': {'type': 'string', 'description': 'Document ID.'},
    },
    'required': ['workspace_id', 'agent_id', 'document_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final (workspaceId, wsErr) = McpTool.requireString(
      arguments,
      'workspace_id',
    );
    if (wsErr != null) {
      return wsErr;
    }
    final (agentId, agentErr) = McpTool.requireString(arguments, 'agent_id');
    if (agentErr != null) {
      return agentErr;
    }
    final (docId, docErr) = McpTool.requireString(arguments, 'document_id');
    if (docErr != null) {
      return docErr;
    }

    try {
      await _service.delete(
        workspaceId: workspaceId!,
        actor: RebacSubject.agent(agentId!),
        documentId: docId!,
      );
      return CallResult.success(jsonEncode({'deleted': true, 'id': docId}));
    } on NotFoundException catch (e) {
      return CallResult.error(e.message);
    } on DocumentPermissionDeniedException catch (e) {
      return CallResult.error(e.message);
    }
  }
}
