import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/src/errors/app_exceptions.dart';

/// Tuple-to-userset traversal rule: follow [relation] to a parent object of
/// [targetObjectType] (when the tuple's subject matches it) and evaluate
/// [targetPermission] there.
class RebacParentArrow {
  /// Creates a [RebacParentArrow].
  const RebacParentArrow({
    required this.relation,
    required this.targetObjectType,
    required this.targetPermission,
  });

  /// Relation on the child object pointing to its parent (e.g. `'parent'`,
  /// `'space'`).
  final String relation;

  /// Expected object type of the parent target (e.g. `'document'`, `'space'`).
  final String targetObjectType;

  /// Permission checked on the parent object (e.g. `'view'`, `'edit'`).
  final String targetPermission;
}

/// Evaluation rule for one permission inside a [RebacNamespace].
class RebacPermissionRule {
  /// Creates a [RebacPermissionRule].
  const RebacPermissionRule({
    this.directRelations = const {},
    this.excludedRelations = const {},
    this.implicitMinWorkspaceRole,
    this.parentArrows = const [],
  });

  /// Direct relations on the object whose matched subjects satisfy this rule.
  final Set<String> directRelations;

  /// Direct relations whose matched subjects explicitly deny this permission
  /// (Zanzibar `but not` exclusion, e.g. `denied` on `memory_domain`).
  final Set<String> excludedRelations;

  /// Minimum workspace role that satisfies this permission without a direct
  /// tuple (still subject to [excludedRelations]).
  final WorkspaceRole? implicitMinWorkspaceRole;

  /// Parent-object tuple-to-userset edges that grant this permission.
  final List<RebacParentArrow> parentArrows;
}

/// Declarative Zanzibar namespace definition for one object type.
class RebacNamespace {
  /// Creates a [RebacNamespace].
  const RebacNamespace({
    required this.objectType,
    required this.relations,
    this.structuralRelations = const {},
    required this.permissions,
    this.sharePermission = 'share',
  });

  /// Object namespace name (e.g. `'document'`, `'space'`).
  final String objectType;

  /// All valid relation names (direct + structural).
  final Set<String> relations;

  /// Structural relations (e.g. `'parent'`, `'space'`) managed by lifecycle
  /// operations rather than `rebac.grant`/`rebac.revoke`.
  final Set<String> structuralRelations;

  /// Map of permission name -> evaluation rule.
  final Map<String, RebacPermissionRule> permissions;

  /// Permission required to inspect/mutate grants on objects of this type.
  final String sharePermission;

  /// Assignable non-structural relations for `rebac.grant` / `rebac.revoke`.
  Set<String> get assignableRelations => {
    for (final rel in relations)
      if (!structuralRelations.contains(rel)) rel,
  };
}

/// Declarative Zanzibar ReBAC schema registry covering all Control Center
/// resource namespaces.
class RebacSchema {
  /// Creates a [RebacSchema] from [namespaces].
  RebacSchema(Iterable<RebacNamespace> namespaces)
    : namespaces = {for (final ns in namespaces) ns.objectType: ns};

  /// Namespaces keyed by `objectType`.
  final Map<String, RebacNamespace> namespaces;

  /// Looks up a namespace by [objectType], or null when unknown.
  RebacNamespace? namespaceOf(String objectType) => namespaces[objectType];

  /// Returns the share-management permission for [objectType], or null.
  String? sharePermissionFor(String objectType) =>
      namespaces[objectType]?.sharePermission;

  /// Validates that [subject] is a supported grant target for [relation] on
  /// [objectType] within [workspaceId].
  ///
  /// Throws [ValidationException] for unknown object types, unsupported
  /// subject shapes/relations, cross-workspace `workspace:` subjects, or
  /// group ownership on `document`.
  void validateGrantSubject(
    String workspaceId,
    String objectType,
    String relation,
    RebacSubject subject,
  ) {
    final ns = namespaceOf(objectType);
    if (ns == null || !ns.assignableRelations.contains(relation)) {
      throw ValidationException(
        'Invalid relation "$relation" for $objectType.',
      );
    }
    switch (subject.type) {
      case 'user':
      case 'agent':
        if (subject.relation != null) {
          throw ValidationException(
            'Subject ${subject.canonical} must not specify a userset relation.',
          );
        }
      case 'team':
        if (subject.relation != 'member' && subject.relation != 'leader') {
          throw const ValidationException(
            'Team subject relation must be "member" or "leader".',
          );
        }
      case 'workspace':
        if (subject.id != workspaceId) {
          throw ValidationException(
            'Cannot grant access to another workspace (${subject.id}).',
          );
        }
        if (subject.relation != 'member' &&
            subject.relation != 'admin' &&
            subject.relation != 'owner') {
          throw const ValidationException(
            'Workspace subject relation must be "member", "admin", or "owner".',
          );
        }
      case 'agent_role':
        if (subject.relation != 'member') {
          throw const ValidationException(
            'Agent role subject relation must be "member".',
          );
        }
      default:
        throw ValidationException(
          'Unsupported ReBAC subject type "${subject.type}".',
        );
    }
    // A grant is only accepted in a shape its feature enforces. A tuple the
    // enforcing code never reads would be listed as access (or as a denial)
    // that does not exist.
    if (objectType == 'memory_domain' && subject.type != 'agent_role') {
      throw const ValidationException(
        'Memory access is granted per agent role.',
      );
    }
    if (objectType == 'team') {
      final wanted = relation == 'manager' ? 'user' : 'agent';
      if (subject.type != wanted || subject.relation != null) {
        throw const ValidationException(
          'A team is managed by people and made of agents.',
        );
      }
    }
    // A folder's grants reach every space filed in it. Team seats are agents,
    // so a team (or an agent) on a folder would hand agents those spaces.
    if (objectType == 'space_folder' &&
        subject.type != 'user' &&
        subject.type != 'workspace') {
      throw const ValidationException(
        'A folder is shared with people or the workspace.',
      );
    }
    if (objectType == 'space_folder' &&
        relation == 'owner' &&
        subject.type != 'user') {
      throw const ValidationException('A folder is owned by a person.');
    }
    if (objectType == 'document' &&
        relation == 'owner' &&
        subject.type != 'user' &&
        subject.type != 'agent') {
      throw const ValidationException(
        'Only individual users or agents can be assigned owner.',
      );
    }
  }

  /// Standard Control Center Zanzibar schema.
  static final RebacSchema standard = RebacSchema([
    const RebacNamespace(
      objectType: 'document',
      relations: {'owner', 'editor', 'viewer', 'parent'},
      structuralRelations: {'parent'},
      permissions: {
        'delete': RebacPermissionRule(directRelations: {'owner'}),
        'share': RebacPermissionRule(directRelations: {'owner'}),
        'edit': RebacPermissionRule(
          directRelations: {'owner', 'editor'},
          parentArrows: [
            RebacParentArrow(
              relation: 'parent',
              targetObjectType: 'document',
              targetPermission: 'edit',
            ),
          ],
        ),
        'view': RebacPermissionRule(
          directRelations: {'owner', 'editor', 'viewer'},
          parentArrows: [
            RebacParentArrow(
              relation: 'parent',
              targetObjectType: 'document',
              targetPermission: 'view',
            ),
          ],
        ),
      },
    ),
    const RebacNamespace(
      objectType: 'space',
      // `folder` points at the folder the space is filed in. A folder's grants
      // reach the spaces inside it, so filing is a lifecycle write
      // (`SpaceFolderService.moveSpace`), never a `rebac.grant`.
      relations: {'owner', 'participant', 'editor', 'viewer', 'folder'},
      structuralRelations: {'folder'},
      permissions: {
        'delete': RebacPermissionRule(
          directRelations: {'owner'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'share': RebacPermissionRule(
          directRelations: {'owner'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'post': RebacPermissionRule(
          directRelations: {'owner', 'participant', 'editor'},
          parentArrows: [
            RebacParentArrow(
              relation: 'folder',
              targetObjectType: 'space_folder',
              targetPermission: 'edit',
            ),
          ],
        ),
        'view': RebacPermissionRule(
          directRelations: {'owner', 'participant', 'editor', 'viewer'},
          parentArrows: [
            RebacParentArrow(
              relation: 'folder',
              targetObjectType: 'space_folder',
              targetPermission: 'view',
            ),
          ],
        ),
      },
    ),
    const RebacNamespace(
      objectType: 'space_folder',
      // A folder is private to its owner until shared. Like a private space,
      // a workspace admin can hand it over or remove it but not read it.
      relations: {'owner', 'editor', 'viewer'},
      permissions: {
        'delete': RebacPermissionRule(
          directRelations: {'owner'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'share': RebacPermissionRule(
          directRelations: {'owner'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'edit': RebacPermissionRule(directRelations: {'owner', 'editor'}),
        'view': RebacPermissionRule(
          directRelations: {'owner', 'editor', 'viewer'},
        ),
      },
    ),
    const RebacNamespace(
      objectType: 'conversation',
      relations: {'space'},
      structuralRelations: {'space'},
      sharePermission: 'post',
      permissions: {
        'post': RebacPermissionRule(
          parentArrows: [
            RebacParentArrow(
              relation: 'space',
              targetObjectType: 'space',
              targetPermission: 'post',
            ),
          ],
        ),
        'view': RebacPermissionRule(
          parentArrows: [
            RebacParentArrow(
              relation: 'space',
              targetObjectType: 'space',
              targetPermission: 'view',
            ),
          ],
        ),
      },
    ),
    const RebacNamespace(
      objectType: 'repo',
      relations: {'write', 'review', 'read'},
      permissions: {
        'share': RebacPermissionRule(
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'write': RebacPermissionRule(
          directRelations: {'write'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'review': RebacPermissionRule(
          directRelations: {'write', 'review'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'read': RebacPermissionRule(
          directRelations: {'write', 'review', 'read'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
      },
    ),
    const RebacNamespace(
      objectType: 'team',
      // `leader` and `member` are the roster (agents). `manager` is the person
      // who runs the team: who is on a team decides what its members reach, so
      // changing it is never open to every workspace member.
      relations: {'leader', 'member', 'manager'},
      permissions: {
        'share': RebacPermissionRule(
          directRelations: {'manager'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'manage': RebacPermissionRule(
          directRelations: {'manager'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'member': RebacPermissionRule(
          directRelations: {'leader', 'member'},
        ),
        'view': RebacPermissionRule(
          directRelations: {'leader', 'member'},
          implicitMinWorkspaceRole: WorkspaceRole.member,
        ),
      },
    ),
    const RebacNamespace(
      objectType: 'ticket',
      relations: {'assignee', 'collaborator', 'reviewer', 'parent'},
      structuralRelations: {'parent'},
      permissions: {
        'share': RebacPermissionRule(
          directRelations: {'assignee'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'edit': RebacPermissionRule(
          directRelations: {'assignee', 'collaborator', 'reviewer'},
          implicitMinWorkspaceRole: WorkspaceRole.member,
        ),
        'view': RebacPermissionRule(
          directRelations: {'assignee', 'collaborator', 'reviewer'},
          implicitMinWorkspaceRole: WorkspaceRole.member,
          parentArrows: [
            RebacParentArrow(
              relation: 'parent',
              targetObjectType: 'ticket',
              targetPermission: 'view',
            ),
            RebacParentArrow(
              relation: 'parent',
              targetObjectType: 'project',
              targetPermission: 'view',
            ),
          ],
        ),
      },
    ),
    const RebacNamespace(
      objectType: 'project',
      relations: {'owner', 'editor', 'viewer'},
      permissions: {
        'share': RebacPermissionRule(
          directRelations: {'owner'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'edit': RebacPermissionRule(
          directRelations: {'owner', 'editor'},
          implicitMinWorkspaceRole: WorkspaceRole.member,
        ),
        'view': RebacPermissionRule(
          directRelations: {'owner', 'editor', 'viewer'},
          implicitMinWorkspaceRole: WorkspaceRole.member,
        ),
      },
    ),
    const RebacNamespace(
      objectType: 'memory_domain',
      relations: {'writer', 'reader', 'denied'},
      permissions: {
        'share': RebacPermissionRule(
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'write': RebacPermissionRule(
          directRelations: {'writer'},
          excludedRelations: {'denied'},
        ),
        'read': RebacPermissionRule(
          directRelations: {'writer', 'reader'},
          excludedRelations: {'denied'},
        ),
      },
    ),
    const RebacNamespace(
      objectType: 'agent',
      relations: {'owner', 'runner', 'viewer'},
      permissions: {
        'share': RebacPermissionRule(
          directRelations: {'owner'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'manage': RebacPermissionRule(
          directRelations: {'owner'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'run': RebacPermissionRule(
          directRelations: {'owner', 'runner'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'view': RebacPermissionRule(
          directRelations: {'owner', 'runner', 'viewer'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
      },
    ),
    const RebacNamespace(
      objectType: 'mcp_server',
      relations: {'owner', 'caller'},
      permissions: {
        'share': RebacPermissionRule(directRelations: {'owner'}),
        'manage': RebacPermissionRule(directRelations: {'owner'}),
        'call': RebacPermissionRule(directRelations: {'owner', 'caller'}),
      },
    ),
    const RebacNamespace(
      objectType: 'meeting',
      relations: {'owner', 'editor', 'viewer'},
      permissions: {
        'delete': RebacPermissionRule(
          directRelations: {'owner'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'share': RebacPermissionRule(
          directRelations: {'owner'},
          implicitMinWorkspaceRole: WorkspaceRole.admin,
        ),
        'edit': RebacPermissionRule(directRelations: {'owner', 'editor'}),
        'view': RebacPermissionRule(
          directRelations: {'owner', 'editor', 'viewer'},
        ),
      },
    ),
    const RebacNamespace(
      objectType: 'calendar_account',
      relations: {'owner', 'viewer'},
      permissions: {
        // The owner alone: a calendar account is one person's sign-in, and a
        // workspace admin must not be able to hand themselves a view of it.
        // (A shared account from before accounts had owners is owned by
        // `workspace#admin`, so admins still manage those.)
        'share': RebacPermissionRule(directRelations: {'owner'}),
        'write': RebacPermissionRule(directRelations: {'owner'}),
        'view': RebacPermissionRule(directRelations: {'owner', 'viewer'}),
      },
    ),
  ]);
}
