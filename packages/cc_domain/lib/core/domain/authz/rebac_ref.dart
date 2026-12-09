/// Identifies an authorization object in the Zanzibar ReBAC tuple store
/// (e.g. `document:<id>`, `space:<id>`, `repo:<id>`).
class RebacObject {
  /// Creates a [RebacObject].
  RebacObject({required this.type, required this.id}) {
    if (type.trim().isEmpty) {
      throw ArgumentError.value(type, 'type', 'Must not be empty');
    }
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'Must not be empty');
    }
  }

  /// Builds a `document:<id>` object reference.
  factory RebacObject.document(String id) =>
      RebacObject(type: 'document', id: id);

  /// Builds a `space:<id>` object reference.
  factory RebacObject.space(String id) => RebacObject(type: 'space', id: id);

  /// Builds a `space_folder:<id>` object reference.
  factory RebacObject.spaceFolder(String id) =>
      RebacObject(type: 'space_folder', id: id);

  /// Builds a `conversation:<id>` object reference.
  factory RebacObject.conversation(String id) =>
      RebacObject(type: 'conversation', id: id);

  /// Builds a `repo:<id>` object reference.
  factory RebacObject.repo(String id) => RebacObject(type: 'repo', id: id);

  /// Builds a `team:<id>` object reference.
  factory RebacObject.team(String id) => RebacObject(type: 'team', id: id);

  /// Builds a `ticket:<id>` object reference.
  factory RebacObject.ticket(String id) => RebacObject(type: 'ticket', id: id);

  /// Builds a `project:<id>` object reference.
  factory RebacObject.project(String id) =>
      RebacObject(type: 'project', id: id);

  /// Builds a `memory_domain:<slug>` object reference.
  factory RebacObject.memoryDomain(String slug) =>
      RebacObject(type: 'memory_domain', id: slug);

  /// Builds an `agent:<id>` object reference.
  factory RebacObject.agent(String id) => RebacObject(type: 'agent', id: id);

  /// Builds an `mcp_server:<id>` object reference.
  factory RebacObject.mcpServer(String id) =>
      RebacObject(type: 'mcp_server', id: id);

  /// Builds a `meeting:<id>` object reference.
  factory RebacObject.meeting(String id) =>
      RebacObject(type: 'meeting', id: id);

  /// Builds a `calendar_account:<id>` object reference.
  factory RebacObject.calendarAccount(String id) =>
      RebacObject(type: 'calendar_account', id: id);

  /// Builds a `workspace:<id>` object reference.
  factory RebacObject.workspace(String id) =>
      RebacObject(type: 'workspace', id: id);

  /// Object namespace (e.g. `'document'`, `'space'`, `'repo'`).
  final String type;

  /// Object identifier.
  final String id;

  /// Canonical string form `type:id`.
  String get canonical => '$type:$id';

  /// Serializes to JSON.
  Map<String, dynamic> toJson() => {'type': type, 'id': id};

  /// Parses from JSON (Map `{type, id}` or canonical `'type:id'` string),
  /// returning null on invalid input.
  static RebacObject? tryFromJson(Object? raw) {
    if (raw is String) {
      final sep = raw.indexOf(':');
      if (sep <= 0 || sep >= raw.length - 1) {
        return null;
      }
      final type = raw.substring(0, sep).trim();
      final id = raw.substring(sep + 1).trim();
      if (type.isEmpty || id.isEmpty) {
        return null;
      }
      return RebacObject(type: type, id: id);
    }
    if (raw is! Map) {
      return null;
    }
    final type = raw['type'] as String?;
    final id = raw['id'] as String?;
    if (type == null || type.trim().isEmpty || id == null || id.trim().isEmpty) {
      return null;
    }
    return RebacObject(type: type, id: id);
  }

  @override
  String toString() => canonical;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RebacObject &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          id == other.id;

  @override
  int get hashCode => Object.hash(type, id);
}

/// Identifies a subject (principal or userset) in a Zanzibar ReBAC tuple,
/// e.g. `user:<id>`, `agent:<id>`, `team:<id>#member`, `workspace:<wsId>#member`,
/// `agent_role:<role>#member`, or `document:<parentId>`.
class RebacSubject {
  /// Creates a [RebacSubject].
  RebacSubject({required this.type, required this.id, String? relation})
    : relation = (relation == null || relation.trim().isEmpty)
          ? null
          : relation.trim() {
    if (type.trim().isEmpty) {
      throw ArgumentError.value(type, 'type', 'Must not be empty');
    }
    if (id.trim().isEmpty) {
      throw ArgumentError.value(id, 'id', 'Must not be empty');
    }
  }

  /// A human user principal (`user:<userId>`).
  factory RebacSubject.user(String userId) =>
      RebacSubject(type: 'user', id: userId);

  /// An agent principal (`agent:<agentId>`).
  factory RebacSubject.agent(String agentId) =>
      RebacSubject(type: 'agent', id: agentId);

  /// All members of a team (`team:<teamId>#member`).
  factory RebacSubject.teamMembers(String teamId) =>
      RebacSubject(type: 'team', id: teamId, relation: 'member');

  /// Leaders of a team (`team:<teamId>#leader`).
  factory RebacSubject.teamLeaders(String teamId) =>
      RebacSubject(type: 'team', id: teamId, relation: 'leader');

  /// All members of a workspace (`workspace:<workspaceId>#member`).
  factory RebacSubject.workspaceMembers(String workspaceId) =>
      RebacSubject(type: 'workspace', id: workspaceId, relation: 'member');

  /// Admins and owners of a workspace (`workspace:<workspaceId>#admin`).
  factory RebacSubject.workspaceAdmins(String workspaceId) =>
      RebacSubject(type: 'workspace', id: workspaceId, relation: 'admin');

  /// Owner of a workspace (`workspace:<workspaceId>#owner`).
  factory RebacSubject.workspaceOwners(String workspaceId) =>
      RebacSubject(type: 'workspace', id: workspaceId, relation: 'owner');

  /// All agents holding a role (`agent_role:<roleName>#member`).
  factory RebacSubject.agentRoleMembers(String roleName) =>
      RebacSubject(type: 'agent_role', id: roleName, relation: 'member');

  /// A parent document (`document:<documentId>`).
  factory RebacSubject.document(String documentId) =>
      RebacSubject(type: 'document', id: documentId);

  /// A parent space (`space:<spaceId>`).
  factory RebacSubject.space(String spaceId) =>
      RebacSubject(type: 'space', id: spaceId);

  /// A parent project (`project:<projectId>`).
  factory RebacSubject.project(String projectId) =>
      RebacSubject(type: 'project', id: projectId);

  /// The folder a space is filed in (`space_folder:<folderId>`).
  factory RebacSubject.spaceFolder(String folderId) =>
      RebacSubject(type: 'space_folder', id: folderId);

  /// Subject namespace (`user`, `agent`, `team`, `workspace`, `agent_role`,
  /// `document`, `space`, `project`).
  final String type;

  /// Subject identifier.
  final String id;

  /// Optional userset relation (e.g. `'member'`, `'admin'`, `'leader'`). Null
  /// for direct subjects.
  final String? relation;

  /// Canonical string form `type:id` or `type:id#relation`.
  String get canonical =>
      relation == null ? '$type:$id' : '$type:$id#$relation';

  /// Serializes to JSON.
  Map<String, dynamic> toJson() => {
    'type': type,
    'id': id,
    if (relation != null) 'relation': relation,
  };

  /// Parses from JSON (Map `{type, id, relation?}` or canonical
  /// `'type:id'` / `'type:id#relation'` string), returning null on invalid input.
  static RebacSubject? tryFromJson(Object? raw) {
    if (raw is String) {
      final sep = raw.indexOf(':');
      if (sep <= 0 || sep >= raw.length - 1) {
        return null;
      }
      final type = raw.substring(0, sep).trim();
      final rest = raw.substring(sep + 1);
      final hashIdx = rest.indexOf('#');
      final String id;
      final String? relation;
      if (hashIdx >= 0) {
        id = rest.substring(0, hashIdx).trim();
        relation = rest.substring(hashIdx + 1).trim();
        if (relation.isEmpty) {
          return null;
        }
      } else {
        id = rest.trim();
        relation = null;
      }
      if (type.isEmpty || id.isEmpty) {
        return null;
      }
      return RebacSubject(type: type, id: id, relation: relation);
    }
    if (raw is! Map) {
      return null;
    }
    final type = raw['type'] as String?;
    final id = raw['id'] as String?;
    if (type == null || type.trim().isEmpty || id == null || id.trim().isEmpty) {
      return null;
    }
    return RebacSubject(
      type: type,
      id: id,
      relation: raw['relation'] as String?,
    );
  }

  @override
  String toString() => canonical;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is RebacSubject &&
          runtimeType == other.runtimeType &&
          type == other.type &&
          id == other.id &&
          relation == other.relation;

  @override
  int get hashCode => Object.hash(type, id, relation);
}
