import 'package:cc_domain/cc_domain.dart'
    show
        AuthException,
        DocumentPermissionDeniedException,
        NotFoundException,
        RepoOpKind,
        ValidationException;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/core/domain/authz/rebac_schema.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/events/document_events.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/features/documents/domain/repositories/document_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_server_core/src/catalog/document_wire.dart';
import 'package:cc_server_core/src/catalog/reemit_on.dart';

RebacObject _parseObject(Map<String, dynamic> args) {
  final objectType = (args['object_type'] as String? ?? '').trim();
  final objectId = (args['object_id'] as String? ?? '').trim();
  if (objectType.isEmpty || objectId.isEmpty) {
    throw const ValidationException(
      'object_type and object_id must be non-empty strings.',
    );
  }
  if (RebacSchema.standard.namespaceOf(objectType) == null) {
    throw ValidationException('Unknown ReBAC object_type: $objectType');
  }
  return RebacObject(type: objectType, id: objectId);
}

RebacSubject? _parseOptionalSubject(Map<String, dynamic> args) {
  if (args['subject'] != null) {
    return RebacSubject.tryFromJson(args['subject']);
  }
  final type = args['subject_type'] as String?;
  final id = args['subject_id'] as String?;
  if (type == null && id == null) {
    return null;
  }
  if (type == null || type.trim().isEmpty || id == null || id.trim().isEmpty) {
    throw const ValidationException('Invalid subject.');
  }
  return RebacSubject(
    type: type.trim(),
    id: id.trim(),
    relation: args['subject_relation'] as String?,
  );
}

RebacSubject _parseRequiredSubject(Map<String, dynamic> args) {
  final parsed = _parseOptionalSubject(args);
  if (parsed == null) {
    throw const ValidationException('Invalid subject.');
  }
  return parsed;
}

/// Titles for the ancestors an inherited grant comes from.
///
/// The grant itself is always listed (it decides who can open the object),
/// but an ancestor document the caller cannot view keeps its title to itself:
/// a page shared on its own must not name the private page above it.
Future<String?> Function(RebacObject)? _ancestorTitleLoader(
  RebacEngine rebac,
  DocumentRepository? documentRepository,
  String workspaceId,
  RebacSubject actor,
) {
  if (documentRepository == null) {
    return null;
  }
  return (target) async {
    if (target.type != 'document' ||
        !await rebac.check(workspaceId, actor, target, 'view')) {
      return null;
    }
    return (await documentRepository.getById(workspaceId, target.id))?.title;
  };
}

/// Refuses a grant to a person or agent outside the workspace: the tuple
/// would sit unseen until the day that id joins, and then take effect.
Future<void> _requireMemberSubject(
  RebacEngine rebac,
  String workspaceId,
  RebacSubject subject,
) async {
  if ((subject.type == 'user' || subject.type == 'agent') &&
      !await rebac.isWorkspaceMember(workspaceId, subject)) {
    throw ValidationException(
      '${subject.canonical} is not a member of this workspace.',
    );
  }
}

/// Repository grants have one door, `members.setRepoGrant`: it checks the
/// repository is linked and the person is a member, and tells the open PR
/// and repo lists the grant moved. A tuple written here would skip all three.
void _refuseRepoGrant(RebacObject obj) {
  if (obj.type == 'repo') {
    throw const ValidationException(
      'Repository access is granted in member settings.',
    );
  }
}

Future<bool> _canViewOrShare(
  RebacEngine rebac,
  String workspaceId,
  RebacSubject actor,
  RebacObject obj,
  RebacNamespace ns,
) async {
  final sharePerm = ns.sharePermission;
  if (await rebac.check(workspaceId, actor, obj, sharePerm)) {
    return true;
  }
  for (final readPerm in const ['view', 'read', 'call']) {
    if (ns.permissions.containsKey(readPerm) &&
        await rebac.check(workspaceId, actor, obj, readPerm)) {
      return true;
    }
  }
  return false;
}

Future<void> _requireSharePermission(
  RebacEngine rebac,
  DocumentRepository? documentRepository,
  String workspaceId,
  RebacSubject actor,
  RebacObject obj,
  RebacNamespace ns,
) async {
  if (obj.type == 'document') {
    if (documentRepository != null) {
      final doc = await documentRepository.getById(workspaceId, obj.id);
      if (doc == null) {
        throw NotFoundException('Document ${obj.id} not found');
      }
    }
    final canView = await rebac.check(workspaceId, actor, obj, 'view');
    if (!canView) {
      throw NotFoundException('Document ${obj.id} not found');
    }
    final canShare = await rebac.check(workspaceId, actor, obj, 'share');
    if (!canShare) {
      throw const DocumentPermissionDeniedException(
        'You do not have permission to share this document.',
      );
    }
    return;
  }
  final allowed = await rebac.check(
    workspaceId,
    actor,
    obj,
    ns.sharePermission,
  );
  if (!allowed) {
    throw AuthException(
      'You do not have ${ns.sharePermission} permission on ${obj.canonical}.',
    );
  }
}

/// Grants a relation on an object as [userId]: the `rebac.grant` op, and the
/// one door an agent tool sharing for its person goes through too. [args]
/// are the op's (`object_type`, `object_id`, `relation`, and a subject).
Future<Map<String, dynamic>> rebacGrant({
  required RebacEngine rebac,
  required RebacRepository rebacRepository,
  required DocumentRepository? documentRepository,
  required DomainEventBus? eventBus,
  required String workspaceId,
  required String userId,
  required Map<String, dynamic> args,
}) async {
  final actor = RebacSubject.user(userId);
  final obj = _parseObject(args);
  final ns = RebacSchema.standard.namespaceOf(obj.type)!;
  final relation = (args['relation'] as String? ?? '').trim();
  if (!ns.assignableRelations.contains(relation)) {
    throw ValidationException('Invalid relation "$relation" for ${obj.type}.');
  }
  _refuseRepoGrant(obj);
  final subject = _parseRequiredSubject(args);
  RebacSchema.standard.validateGrantSubject(
    workspaceId,
    obj.type,
    relation,
    subject,
  );
  await _requireSharePermission(
    rebac,
    documentRepository,
    workspaceId,
    actor,
    obj,
    ns,
  );
  await _requireMemberSubject(rebac, workspaceId, subject);
  final now = DateTime.now().toUtc();
  if (obj.type == 'document') {
    final existing = await rebacRepository.tuplesForObject(workspaceId, obj);
    final currentOwners = existing.where((t) => t.relation == 'owner').length;
    final subjectIsOwner = existing.any(
      (t) => t.relation == 'owner' && t.subject == subject,
    );
    if (subjectIsOwner && relation != 'owner' && currentOwners <= 1) {
      throw const ValidationException(
        'Cannot downgrade the last owner of a document.',
      );
    }
    await rebacRepository.replaceForObjectAndSubject(
      workspaceId,
      obj,
      subject,
      clearRelations: const ['owner', 'editor', 'viewer'],
      newRelation: relation,
      grantedBy: actor.canonical,
      createdAt: now,
    );
  } else if (obj.type == 'space_folder') {
    // One role per subject: a person named viewer and editor at once
    // would keep editing after their editor row was removed.
    final owners = (await rebacRepository.tuplesForObject(
      workspaceId,
      obj,
    )).where((t) => t.relation == 'owner').toList();
    if (relation != 'owner' &&
        owners.length <= 1 &&
        owners.any((t) => t.subject == subject)) {
      throw const ValidationException(
        'Cannot downgrade the last owner of a folder.',
      );
    }
    await rebacRepository.replaceForObjectAndSubject(
      workspaceId,
      obj,
      subject,
      clearRelations: const ['owner', 'editor', 'viewer'],
      newRelation: relation,
      grantedBy: actor.canonical,
      createdAt: now,
    );
  } else if (obj.type == 'memory_domain' && subject.type == 'agent_role') {
    await rebacRepository.replaceForObjectAndSubject(
      workspaceId,
      obj,
      subject,
      clearRelations: const ['writer', 'reader', 'denied'],
      newRelation: relation,
      grantedBy: actor.canonical,
      createdAt: now,
    );
  } else {
    await rebacRepository.writeTuple(
      RebacTuple(
        workspaceId: workspaceId,
        object: obj,
        relation: relation,
        subject: subject,
        grantedBy: actor.canonical,
        createdAt: now,
      ),
    );
  }
  eventBus?.publish(
    RebacTupleChanged(
      workspaceId: workspaceId,
      objectType: obj.type,
      objectId: obj.id,
      occurredAt: now,
    ),
  );
  return const {'ok': true};
}

/// Takes a relation away as [userId]: the `rebac.revoke` op, shared the same
/// way as [rebacGrant].
Future<Map<String, dynamic>> rebacRevoke({
  required RebacEngine rebac,
  required RebacRepository rebacRepository,
  required DocumentRepository? documentRepository,
  required DomainEventBus? eventBus,
  required String workspaceId,
  required String userId,
  required Map<String, dynamic> args,
}) async {
  final actor = RebacSubject.user(userId);
  final obj = _parseObject(args);
  final ns = RebacSchema.standard.namespaceOf(obj.type)!;
  final relation = (args['relation'] as String? ?? '').trim();
  if (!ns.assignableRelations.contains(relation)) {
    throw ValidationException('Invalid relation "$relation" for ${obj.type}.');
  }
  _refuseRepoGrant(obj);
  final subject = _parseRequiredSubject(args);
  RebacSchema.standard.validateGrantSubject(
    workspaceId,
    obj.type,
    relation,
    subject,
  );
  await _requireSharePermission(
    rebac,
    documentRepository,
    workspaceId,
    actor,
    obj,
    ns,
  );
  if ((obj.type == 'document' || obj.type == 'space_folder') &&
      relation == 'owner') {
    final existing = await rebacRepository.tuplesForObject(workspaceId, obj);
    final currentOwners = existing.where((t) => t.relation == 'owner').length;
    final subjectIsOwner = existing.any(
      (t) => t.relation == 'owner' && t.subject == subject,
    );
    if (subjectIsOwner && currentOwners <= 1) {
      throw ValidationException(
        obj.type == 'document'
            ? 'Cannot revoke the last owner of a document.'
            : 'Cannot revoke the last owner of a folder.',
      );
    }
  }
  await rebacRepository.deleteTuple(workspaceId, obj, relation, subject);
  eventBus?.publish(
    RebacTupleChanged(
      workspaceId: workspaceId,
      objectType: obj.type,
      objectId: obj.id,
      occurredAt: DateTime.now().toUtc(),
    ),
  );
  return const {'ok': true};
}

/// Builds the unified `rebac.*` RPC operations across all namespaces.
List<RepoOp> buildRebacOps({
  required RebacEngine rebac,
  required RebacRepository rebacRepository,
  DocumentRepository? documentRepository,
  DomainEventBus? eventBus,
}) => [
  RepoOp(
    name: 'rebac.check',
    kind: RepoOpKind.read,
    requiredArgs: const ['object_type', 'object_id', 'permission'],
    handler: (ctx) async {
      final workspaceId = ctx.workspaceId!;
      final actor = RebacSubject.user(ctx.userId);
      final obj = _parseObject(ctx.args);
      final ns = RebacSchema.standard.namespaceOf(obj.type)!;
      final permission = (ctx.args['permission'] as String? ?? '').trim();
      if (!ns.permissions.containsKey(permission)) {
        throw ValidationException(
          'Unknown permission "$permission" for ${obj.type}.',
        );
      }
      final targetSubject = _parseOptionalSubject(ctx.args) ?? actor;
      if (targetSubject != actor) {
        final canInspect = await _canViewOrShare(
          rebac,
          workspaceId,
          actor,
          obj,
          ns,
        );
        if (!canInspect) {
          throw AuthException(
            'Permission denied checking access on ${obj.canonical}.',
          );
        }
      }
      final allowed = await rebac.check(
        workspaceId,
        targetSubject,
        obj,
        permission,
      );
      return {'allowed': allowed};
    },
  ),
  RepoOp(
    name: 'rebac.listGrants',
    kind: RepoOpKind.read,
    requiredArgs: const ['object_type', 'object_id'],
    handler: (ctx) async {
      final workspaceId = ctx.workspaceId!;
      final actor = RebacSubject.user(ctx.userId);
      final obj = _parseObject(ctx.args);
      final ns = RebacSchema.standard.namespaceOf(obj.type)!;
      if (obj.type == 'document' && documentRepository != null) {
        final doc = await documentRepository.getById(workspaceId, obj.id);
        if (doc == null) {
          throw NotFoundException('Document ${obj.id} not found');
        }
      }
      // Who else holds a repository is an admin's to see, as it is in
      // `members.getRepoGrants`.
      final mayList = obj.type == 'repo'
          ? await rebac.check(workspaceId, actor, obj, ns.sharePermission)
          : await _canViewOrShare(rebac, workspaceId, actor, obj, ns);
      if (!mayList) {
        if (obj.type == 'document') {
          throw NotFoundException('Document ${obj.id} not found');
        }
        throw AuthException(
          'Permission denied listing grants for ${obj.canonical}.',
        );
      }
      final grants = await rebac.expandGrants(
        workspaceId,
        obj,
        loadTitle: _ancestorTitleLoader(
          rebac,
          documentRepository,
          workspaceId,
          actor,
        ),
      );
      return {
        'grants': [for (final g in grants) rebacGrantViewToWire(g)],
      };
    },
  ),
  RepoOp(
    name: 'rebac.grant',
    kind: RepoOpKind.mutate,
    requiredArgs: const ['object_type', 'object_id', 'relation'],
    handler: (ctx) => rebacGrant(
      rebac: rebac,
      rebacRepository: rebacRepository,
      documentRepository: documentRepository,
      eventBus: eventBus,
      workspaceId: ctx.workspaceId!,
      userId: ctx.userId,
      args: ctx.args,
    ),
  ),
  RepoOp(
    name: 'rebac.revoke',
    kind: RepoOpKind.mutate,
    requiredArgs: const ['object_type', 'object_id', 'relation'],
    handler: (ctx) => rebacRevoke(
      rebac: rebac,
      rebacRepository: rebacRepository,
      documentRepository: documentRepository,
      eventBus: eventBus,
      workspaceId: ctx.workspaceId!,
      userId: ctx.userId,
      args: ctx.args,
    ),
  ),
];

/// Builds the live `rebac.*` subscriptions across all namespaces.
List<WatchQuery> buildRebacWatches({
  required RebacEngine rebac,
  required RebacRepository rebacRepository,
  DocumentRepository? documentRepository,
}) => [
  WatchQuery(
    name: 'rebac.watchGrants',
    handler: (ctx) {
      final workspaceId = ctx.workspaceId!;
      final obj = _parseObject(ctx.args);
      final ns = RebacSchema.standard.namespaceOf(obj.type)!;
      final actor = RebacSubject.user(ctx.userId);

      return reemitOn(
        rebacRepository.watchChanges(workspaceId),
        obj.type == 'document'
            ? documentRepository?.watchWorkspaceChanges(workspaceId)
            : null,
      ).asyncMap((_) async {
        if (obj.type == 'document' && documentRepository != null) {
          final doc = await documentRepository.getById(workspaceId, obj.id);
          if (doc == null) {
            return const {'grants': <Object>[]};
          }
        }
        final mayList = obj.type == 'repo'
            ? await rebac.check(workspaceId, actor, obj, ns.sharePermission)
            : await _canViewOrShare(rebac, workspaceId, actor, obj, ns);
        if (!mayList) {
          return obj.type == 'document'
              ? const {'grants': <Object>[]}
              : const {'grants': <Object>[], 'denied': true};
        }
        final grants = await rebac.expandGrants(
          workspaceId,
          obj,
          loadTitle: _ancestorTitleLoader(
            rebac,
            documentRepository,
            workspaceId,
            actor,
          ),
        );
        return {
          'grants': [for (final g in grants) rebacGrantViewToWire(g)],
        };
      });
    },
  ),
];
