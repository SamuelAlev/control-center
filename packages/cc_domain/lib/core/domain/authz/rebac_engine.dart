import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/core/domain/authz/rebac_schema.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_permission.dart';

/// Dynamic principal resolution hook supplied by the server runtime so
/// [RebacEngine] remains pure Dart without depending on persistence or auth.
abstract interface class RebacMembershipLookup {
  /// Returns [principal]'s preset workspace role in [workspaceId], or `null`
  /// when [principal] does not belong to [workspaceId].
  ///
  /// For `agent:<id>` principals that belong to the workspace, this typically
  /// returns [WorkspaceRole.member].
  Future<WorkspaceRole?> workspaceRole(
    String workspaceId,
    RebacSubject principal,
  );

  /// Returns the `AgentRole.name` of [agentId] in [workspaceId] (used to expand
  /// `agent_role:<role>#member` subjects), or `null` if unknown/unassigned.
  Future<String?> agentRole(String workspaceId, String agentId);
}

/// Pure-Dart Zanzibar-inspired ReBAC evaluator across all workspace resource
/// namespaces defined in [RebacSchema].
///
/// Supported direct and userset subjects:
/// - `user:<id>`
/// - `agent:<id>`
/// - `team:<id>#member` (matches `leader` or `member` on `team:<id>`)
/// - `team:<id>#leader` (matches `leader` on `team:<id>`)
/// - `workspace:<workspaceId>#member` (any workspace member)
/// - `workspace:<workspaceId>#admin` (admin or owner)
/// - `workspace:<workspaceId>#owner` (workspace owner)
/// - `agent_role:<role>#member` (agents holding `<role>`)
class RebacEngine {
  /// Creates a [RebacEngine].
  RebacEngine({
    required RebacRepository repository,
    required this._membership,
    RebacSchema? schema,
  }) : _repo = repository,
       schema = schema ?? RebacSchema.standard;

  final RebacRepository _repo;
  final RebacMembershipLookup _membership;

  /// Declarative namespace/permission schema evaluated by this engine.
  final RebacSchema schema;

  /// Hard ceiling on parent-chain traversal to prevent deep/cyclic graphs.
  static const int maxDepth = 16;

  /// Evaluates whether [principal] holds [permission] on [object] in
  /// [workspaceId] using indexed per-object tuple lookups.
  Future<bool> check(
    String workspaceId,
    RebacSubject principal,
    RebacObject object,
    String permission,
  ) async {
    if (schema.namespaceOf(object.type) == null) {
      return false;
    }
    final context = await _loadPrincipalContext(workspaceId, principal);
    if (context == null) {
      return false;
    }
    final objectCache = <String, List<RebacTuple>>{};
    return _checkPoint(
      workspaceId: workspaceId,
      ctx: context,
      object: object,
      permission: permission,
      objectCache: objectCache,
      visited: <String>{},
      depth: 0,
    );
  }

  /// Convenience helper checking a [DocumentPermission] on `document:<id>`.
  Future<bool> checkDocument(
    String workspaceId,
    RebacSubject principal,
    String documentId,
    DocumentPermission permission,
  ) => check(
    workspaceId,
    principal,
    RebacObject.document(documentId),
    permission.name,
  );

  /// Returns every object id of [objectType] in [workspaceId] on which
  /// [principal] holds [permission], evaluated in one tuple-type scan (plus
  /// parent scans when needed).
  ///
  /// When [candidateIds] is provided and [permission] has an
  /// `implicitMinWorkspaceRole` satisfied by [principal], candidates without
  /// explicit tuples are also evaluated and included (unless excluded).
  Future<Set<String>> listAccessibleIds(
    String workspaceId,
    RebacSubject principal,
    String objectType,
    String permission, {
    Iterable<String>? candidateIds,
  }) async {
    final ns = schema.namespaceOf(objectType);
    if (ns == null || ns.permissions[permission] == null) {
      return const {};
    }
    final context = await _loadPrincipalContext(workspaceId, principal);
    if (context == null) {
      return const {};
    }

    final graphs = <String, _TypeGraph>{
      objectType: _TypeGraph.fromTuples(
        await _repo.tuplesForObjectType(workspaceId, objectType),
      ),
    };
    final ids = <String>{
      ...graphs[objectType]!.allObjectIds,
      ...?candidateIds,
    };
    final allowed = <String>{};
    for (final id in ids) {
      if (await _checkInGraphs(
        workspaceId: workspaceId,
        ctx: context,
        object: RebacObject(type: objectType, id: id),
        permission: permission,
        graphs: graphs,
        visited: <String>{},
        depth: 0,
      )) {
        allowed.add(id);
      }
    }
    return allowed;
  }

  /// Returns true if [principal] is a direct workspace member (`user` or
  /// `agent` without a userset relation).
  Future<bool> isWorkspaceMember(
    String workspaceId,
    RebacSubject principal,
  ) async {
    if (principal.relation != null) {
      return false;
    }
    return await _membership.workspaceRole(workspaceId, principal) != null;
  }

  /// Resolves all four document capabilities for each id in [documentIds] in a
  /// single tuple-table scan and membership lookup.
  Future<Map<String, DocumentCapabilities>> capabilitiesForDocuments(
    String workspaceId,
    RebacSubject principal,
    Iterable<String> documentIds,
  ) async {
    final uniqueIds = documentIds.toSet();
    if (uniqueIds.isEmpty) {
      return const {};
    }
    final context = await _loadPrincipalContext(workspaceId, principal);
    if (context == null) {
      return {for (final id in uniqueIds) id: DocumentCapabilities.none};
    }
    final graphs = <String, _TypeGraph>{
      'document': _TypeGraph.fromTuples(
        await _repo.tuplesForObjectType(workspaceId, 'document'),
      ),
    };
    final out = <String, DocumentCapabilities>{};
    for (final docId in uniqueIds) {
      final docObj = RebacObject.document(docId);
      final canView = await _checkInGraphs(
        workspaceId: workspaceId,
        ctx: context,
        object: docObj,
        permission: DocumentPermission.view.name,
        graphs: graphs,
        visited: <String>{},
        depth: 0,
      );
      if (!canView) {
        out[docId] = DocumentCapabilities.none;
        continue;
      }
      final canEdit = await _checkInGraphs(
        workspaceId: workspaceId,
        ctx: context,
        object: docObj,
        permission: DocumentPermission.edit.name,
        graphs: graphs,
        visited: <String>{},
        depth: 0,
      );
      final canOwner = await _checkInGraphs(
        workspaceId: workspaceId,
        ctx: context,
        object: docObj,
        permission: DocumentPermission.share.name,
        graphs: graphs,
        visited: <String>{},
        depth: 0,
      );
      out[docId] = DocumentCapabilities(
        canView: true,
        canEdit: canEdit,
        canShare: canOwner,
        canDelete: canOwner,
      );
    }
    return out;
  }

  /// Resolves all four document capabilities for [principal] on [documentId].
  Future<DocumentCapabilities> capabilities(
    String workspaceId,
    RebacSubject principal,
    String documentId,
  ) async =>
      (await capabilitiesForDocuments(
        workspaceId,
        principal,
        [documentId],
      ))[documentId] ??
      DocumentCapabilities.none;

  /// Returns every document id in [workspaceId] on which [principal] holds
  /// [permission], evaluated in one tuple-table scan.
  Future<Set<String>> listAccessibleDocumentIds(
    String workspaceId,
    RebacSubject principal,
    DocumentPermission permission,
  ) => listAccessibleIds(workspaceId, principal, 'document', permission.name);

  /// Expands direct and inherited grants on any [object] along its structural
  /// parent arrows (`parent`, `space`).
  Future<List<RebacGrantView>> expandGrants(
    String workspaceId,
    RebacObject object, {
    Future<String?> Function(RebacObject obj)? loadTitle,
  }) async {
    final views = <RebacGrantView>[];
    final visited = <String>{};
    RebacObject? current = object;
    var depth = 0;

    while (current != null &&
        depth <= maxDepth &&
        visited.add(current.canonical)) {
      final ns = schema.namespaceOf(current.type);
      final structural = ns?.structuralRelations ?? const <String>{};
      final tuples = await _repo.tuplesForObject(workspaceId, current);
      final inherited = current != object;
      final sourceTitle = inherited && loadTitle != null
          ? await loadTitle(current)
          : null;
      RebacObject? nextParent;
      for (final t in tuples) {
        if (structural.contains(t.relation)) {
          nextParent ??= RebacObject(type: t.subject.type, id: t.subject.id);
          continue;
        }
        views.add(
          RebacGrantView(
            tuple: t,
            inherited: inherited,
            sourceObject: inherited ? current : null,
            sourceTitle: sourceTitle,
          ),
        );
      }
      current = nextParent;
      depth++;
    }
    return views;
  }

  /// Returns the direct grants on [documentId] followed by grants inherited
  /// along its ancestor chain.
  Future<List<DocumentGrantView>> expandDocumentGrants(
    String workspaceId,
    String documentId,
    Future<Document?> Function(String id) loadDoc,
  ) async {
    final expanded = await expandGrants(
      workspaceId,
      RebacObject.document(documentId),
      loadTitle: (obj) async =>
          obj.type == 'document' ? (await loadDoc(obj.id))?.title : null,
    );
    return [
      for (final view in expanded)
        DocumentGrantView(
          tuple: view.tuple,
          inherited: view.inherited,
          sourceDocumentId: view.sourceObject?.id,
          sourceDocumentTitle: view.sourceTitle,
        ),
    ];
  }

  /// Returns true if setting [proposedParentId] as the parent of [documentId]
  /// would create a cycle (`documentId == proposedParentId` or [documentId] is
  /// already an ancestor of [proposedParentId]).
  Future<bool> wouldCreateParentCycle(
    String workspaceId,
    String documentId,
    String proposedParentId,
  ) async {
    if (documentId == proposedParentId) {
      return true;
    }
    final tuples = await _repo.tuplesForObjectType(workspaceId, 'document');
    final parentByDoc = <String, String>{};
    for (final t in tuples) {
      if (t.relation == DocumentRelation.parent.storageName &&
          t.subject.type == 'document') {
        parentByDoc[t.object.id] = t.subject.id;
      }
    }
    final visited = <String>{};
    String? cursor = proposedParentId;
    var depth = 0;
    while (cursor != null && depth <= maxDepth && visited.add(cursor)) {
      if (cursor == documentId) {
        return true;
      }
      cursor = parentByDoc[cursor];
      depth++;
    }
    return false;
  }

  /// Counts direct `owner` tuples on `document:<documentId>`.
  Future<int> directOwnerCount(String workspaceId, String documentId) async {
    final tuples = await _repo.tuplesForObject(
      workspaceId,
      RebacObject.document(documentId),
    );
    return tuples
        .where((t) => t.relation == DocumentRelation.owner.storageName)
        .length;
  }

  /// Returns sharing summary flags (`isShared`, `isWorkspaceShared`) for all
  /// documents in [workspaceId] in one scan.
  Future<Map<String, ({bool isShared, bool isWorkspaceShared})>>
  summarizeWorkspaceSharing(String workspaceId) async {
    final tuples = await _repo.tuplesForObjectType(workspaceId, 'document');
    final byDoc = <String, List<RebacTuple>>{};
    for (final t in tuples) {
      if (t.relation == DocumentRelation.parent.storageName) {
        continue;
      }
      byDoc.putIfAbsent(t.object.id, () => []).add(t);
    }
    final out = <String, ({bool isShared, bool isWorkspaceShared})>{};
    for (final entry in byDoc.entries) {
      final list = entry.value;
      final wsShared = list.any(
        (t) =>
            t.subject.type == 'workspace' &&
            t.subject.id == workspaceId &&
            t.subject.relation == 'member',
      );
      final uniqueSubjects = {
        for (final t in list) t.subject.canonical,
      };
      final hasTeam = list.any((t) => t.subject.type == 'team');
      out[entry.key] = (
        isShared: wsShared || hasTeam || uniqueSubjects.length > 1,
        isWorkspaceShared: wsShared,
      );
    }
    return out;
  }

  Future<_PrincipalContext?> _loadPrincipalContext(
    String workspaceId,
    RebacSubject principal,
  ) async {
    if (principal.relation != null) {
      return null;
    }
    final wsRole = await _membership.workspaceRole(workspaceId, principal);
    if (wsRole == null) {
      return null;
    }
    final agentRole = principal.type == 'agent'
        ? await _membership.agentRole(workspaceId, principal.id)
        : null;
    final teamTuples = await _repo.tuplesForSubject(
      workspaceId,
      principal,
      objectType: 'team',
    );
    final memberTeamIds = <String>{};
    final leaderTeamIds = <String>{};
    for (final t in teamTuples) {
      if (t.relation == 'leader') {
        leaderTeamIds.add(t.object.id);
        memberTeamIds.add(t.object.id);
      } else if (t.relation == 'member') {
        memberTeamIds.add(t.object.id);
      }
    }
    return _PrincipalContext(
      workspaceId: workspaceId,
      principal: principal,
      workspaceRole: wsRole,
      agentRole: agentRole,
      memberTeamIds: memberTeamIds,
      leaderTeamIds: leaderTeamIds,
    );
  }

  Future<bool> _checkPoint({
    required String workspaceId,
    required _PrincipalContext ctx,
    required RebacObject object,
    required String permission,
    required Map<String, List<RebacTuple>> objectCache,
    required Set<String> visited,
    required int depth,
  }) async {
    if (depth > maxDepth) {
      return false;
    }
    final visitKey = '${object.canonical}#$permission';
    if (!visited.add(visitKey)) {
      return false;
    }
    final ns = schema.namespaceOf(object.type);
    final rule = ns?.permissions[permission];
    if (rule == null) {
      return false;
    }
    final tuples = objectCache[object.canonical] ??= await _repo.tuplesForObject(
      workspaceId,
      object,
    );

    if (rule.excludedRelations.isNotEmpty) {
      for (final t in tuples) {
        if (rule.excludedRelations.contains(t.relation) &&
            _subjectMatches(ctx, t.subject)) {
          return false;
        }
      }
    }

    if (rule.implicitMinWorkspaceRole != null &&
        ctx.workspaceRole.atLeast(rule.implicitMinWorkspaceRole!)) {
      return true;
    }

    for (final t in tuples) {
      if (rule.directRelations.contains(t.relation) &&
          _subjectMatches(ctx, t.subject)) {
        return true;
      }
    }

    for (final arrow in rule.parentArrows) {
      for (final t in tuples) {
        if (t.relation == arrow.relation &&
            t.subject.type == arrow.targetObjectType &&
            t.subject.relation == null) {
          final parentAllowed = await _checkPoint(
            workspaceId: workspaceId,
            ctx: ctx,
            object: RebacObject(type: arrow.targetObjectType, id: t.subject.id),
            permission: arrow.targetPermission,
            objectCache: objectCache,
            visited: visited,
            depth: depth + 1,
          );
          if (parentAllowed) {
            return true;
          }
        }
      }
    }

    return false;
  }

  Future<bool> _checkInGraphs({
    required String workspaceId,
    required _PrincipalContext ctx,
    required RebacObject object,
    required String permission,
    required Map<String, _TypeGraph> graphs,
    required Set<String> visited,
    required int depth,
  }) async {
    if (depth > maxDepth) {
      return false;
    }
    final visitKey = '${object.canonical}#$permission';
    if (!visited.add(visitKey)) {
      return false;
    }
    final ns = schema.namespaceOf(object.type);
    final rule = ns?.permissions[permission];
    if (rule == null) {
      return false;
    }
    final graph = graphs[object.type] ??= _TypeGraph.fromTuples(
      await _repo.tuplesForObjectType(workspaceId, object.type),
    );
    final tuples = graph.tuplesById[object.id] ?? const <RebacTuple>[];

    if (rule.excludedRelations.isNotEmpty) {
      for (final t in tuples) {
        if (rule.excludedRelations.contains(t.relation) &&
            _subjectMatches(ctx, t.subject)) {
          return false;
        }
      }
    }

    if (rule.implicitMinWorkspaceRole != null &&
        ctx.workspaceRole.atLeast(rule.implicitMinWorkspaceRole!)) {
      return true;
    }

    for (final t in tuples) {
      if (rule.directRelations.contains(t.relation) &&
          _subjectMatches(ctx, t.subject)) {
        return true;
      }
    }

    for (final arrow in rule.parentArrows) {
      for (final t in tuples) {
        if (t.relation == arrow.relation &&
            t.subject.type == arrow.targetObjectType &&
            t.subject.relation == null) {
          final parentAllowed = await _checkInGraphs(
            workspaceId: workspaceId,
            ctx: ctx,
            object: RebacObject(type: arrow.targetObjectType, id: t.subject.id),
            permission: arrow.targetPermission,
            graphs: graphs,
            visited: visited,
            depth: depth + 1,
          );
          if (parentAllowed) {
            return true;
          }
        }
      }
    }

    return false;
  }

  bool _subjectMatches(_PrincipalContext ctx, RebacSubject subject) {
    if (subject.type == ctx.principal.type &&
        subject.id == ctx.principal.id &&
        subject.relation == null) {
      return true;
    }
    if (subject.type == 'workspace' && subject.id == ctx.workspaceId) {
      return switch (subject.relation) {
        'member' => true,
        'admin' => ctx.workspaceRole.isAdmin,
        'owner' => ctx.workspaceRole == WorkspaceRole.owner,
        _ => false,
      };
    }
    if (subject.type == 'team') {
      return switch (subject.relation) {
        'member' => ctx.memberTeamIds.contains(subject.id),
        'leader' => ctx.leaderTeamIds.contains(subject.id),
        _ => false,
      };
    }
    if (subject.type == 'agent_role' &&
        subject.relation == 'member' &&
        ctx.principal.type == 'agent' &&
        ctx.agentRole != null &&
        subject.id == ctx.agentRole) {
      return true;
    }
    return false;
  }
}

class _PrincipalContext {
  const _PrincipalContext({
    required this.workspaceId,
    required this.principal,
    required this.workspaceRole,
    required this.agentRole,
    required this.memberTeamIds,
    required this.leaderTeamIds,
  });

  final String workspaceId;
  final RebacSubject principal;
  final WorkspaceRole workspaceRole;
  final String? agentRole;
  final Set<String> memberTeamIds;
  final Set<String> leaderTeamIds;
}

class _TypeGraph {
  const _TypeGraph({required this.tuplesById});

  factory _TypeGraph.fromTuples(List<RebacTuple> tuples) {
    final map = <String, List<RebacTuple>>{};
    for (final t in tuples) {
      map.putIfAbsent(t.object.id, () => []).add(t);
    }
    return _TypeGraph(tuplesById: map);
  }

  final Map<String, List<RebacTuple>> tuplesById;

  Iterable<String> get allObjectIds => tuplesById.keys;
}
