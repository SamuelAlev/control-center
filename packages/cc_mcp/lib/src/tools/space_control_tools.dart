import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show AppException;
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/run_control_port.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_control_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/control_plane_tool.dart';
import 'package:cc_mcp/src/tools/hidden_spaces_for_caller.dart';

const Map<String, dynamic> _spaceIdProperty = {
  'type': 'string',
  'description': 'The space, by id (see list_spaces).',
};

Map<String, dynamic> get _modeProperty => {
  'type': 'string',
  'enum': [for (final mode in Mode.values) mode.name],
  'description': 'The mode runs work under. Defaults to chat.',
};

Mode? _modeOf(Object? raw) =>
    raw is String ? Mode.values.asNameMap()[raw] : null;

List<String>? _stringList(Object? raw) => raw is List
    ? [
        for (final item in raw)
          if (item is String && item.isNotEmpty) item,
      ]
    : null;

Map<String, dynamic> _spaceJson(Space space) => {
  'id': space.id,
  'name': space.name,
  'archived': space.isArchived,
  'created_at': space.createdAt.toUtc().toIso8601String(),
};

Map<String, dynamic> _conversationJson(Conversation conversation) => {
  'id': conversation.id,
  'space_id': conversation.spaceId,
  'title': conversation.title,
  'mode': conversation.mode.name,
  'archived': conversation.isArchived,
  'is_thread': conversation.isThread,
  'created_at': conversation.createdAt.toUtc().toIso8601String(),
  'updated_at': conversation.updatedAt.toUtc().toIso8601String(),
};

/// Reads one space: its name, who sits in it, which repositories it checks
/// out and its conversations.
class GetSpaceTool extends ControlPlaneTool {
  /// Creates a [GetSpaceTool].
  GetSpaceTool({
    required this._spaces,
    required this._messaging,
    required this._hiddenSpaces,
  });

  final SpaceControlPort _spaces;
  final MessagingRepository _messaging;
  final HiddenSpacesForCaller _hiddenSpaces;

  @override
  String get name => 'get_space';

  /// A run nobody is accountable for reads what its agent may see.
  @override
  bool get needsPerson => false;

  @override
  String get description =>
      'Reads one space: its name, the agents and people in it, the '
      'repositories it checks out and its conversations with their mode. '
      'Use list_spaces for the ids and get_messages to read a conversation.';

  @override
  String get resultNote =>
      'JSON {space: {id, name, archived, created_at}, participants: [{id, '
      'type}], repo_ids (null means every workspace repository), '
      'conversations: [{id, title, mode, archived, is_thread, created_at, '
      'updated_at}]}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'space_id': _spaceIdProperty,
    },
    'required': ['workspace_id', 'space_id'],
  };

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final spaceId = call.string('space_id');
    if (spaceId == null) {
      return CallResult.error(McpTool.missingArgument('space_id'));
    }
    final unknown = CallResult.error(
      ControlPlaneTool.unknown('space', spaceId),
    );
    final person = call.person;
    final Space space;
    final List<Conversation> conversations;
    if (person != null) {
      try {
        space = await _spaces.readableSpace(
          workspaceId: call.workspaceId,
          userId: person,
          spaceId: spaceId,
        );
        conversations = await _spaces.listConversations(
          workspaceId: call.workspaceId,
          userId: person,
          spaceId: spaceId,
        );
      } on AppException {
        // Not there and not theirs to read answer alike.
        return unknown;
      }
    } else {
      // No person: what the run's agent may read, as list_spaces decides.
      final hidden = await _hiddenSpaces(
        workspaceId: call.workspaceId,
        callerConversationId: call.scope?.conversationId,
      );
      final found = hidden.contains(spaceId)
          ? null
          : await _messaging.getSpaceById(call.workspaceId, spaceId);
      if (found == null) {
        return unknown;
      }
      space = found;
      conversations = const [];
    }
    final participants = await _messaging.getParticipants(
      call.workspaceId,
      spaceId,
    );
    return CallResult.success(
      jsonEncode({
        'space': _spaceJson(space),
        'participants': [
          for (final p in participants)
            {'id': p.principalId, 'type': p.participantType.wireName},
        ],
        'repo_ids': await _messaging.spaceRepoSelection(
          call.workspaceId,
          spaceId,
        ),
        'conversations': [for (final c in conversations) _conversationJson(c)],
      }),
    );
  }
}

/// Creates a space for the person the run acts for.
class CreateSpaceTool extends ControlPlaneTool {
  /// Creates a [CreateSpaceTool].
  CreateSpaceTool({required this._spaces});

  final SpaceControlPort _spaces;

  @override
  String get name => 'create_space';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      'Creates a space for the person this run acts for, who joins it. Seats '
      'the agents you name (they must be agents that person may run) and '
      'checks out the repositories you name: omit repo_ids for every '
      'workspace repository, pass [] for none. A private space is that '
      "person's alone until shared with share_space. The person is asked to "
      'approve. To start work in it afterwards use create_conversation and '
      'message_agent_in_space.';

  @override
  String get resultNote =>
      'JSON {space: {id, name, archived, created_at}}. Checking out '
      'repositories continues in the background after the call returns.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'name': {'type': 'string', 'description': 'The name of the space.'},
      'agent_ids': {
        'type': 'array',
        'items': {'type': 'string'},
        'description': 'Agents to seat in the space (see list_agents).',
      },
      'repo_ids': {
        'type': 'array',
        'items': {'type': 'string'},
        'description':
            'Repositories the space checks out. Omit for all, [] for none.',
      },
      'private': {
        'type': 'boolean',
        'description':
            'True for a space only the person can open until they share it. '
            'Defaults to false: every workspace member can open it.',
      },
      'mode': _modeProperty,
    },
    'required': ['workspace_id', 'name'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final name = arguments['name'];
    if (name is! String || name.trim().isEmpty) {
      return null;
    }
    final agents = _stringList(arguments['agent_ids']) ?? const [];
    final repos = _stringList(arguments['repo_ids']);
    final private = arguments['private'] == true;
    return ApprovalPayload(
      title: 'Create the space "${name.trim()}"?',
      detail: [
        private
            ? 'A private space, yours alone until you share it.'
            : 'Open to every member of the workspace.',
        if (agents.isEmpty)
          'No agents are seated in it.'
        else
          '${agents.length} agent${agents.length == 1 ? ' is' : 's are'} seated in it.',
        repos == null
            ? 'It checks out every repository of the workspace.'
            : repos.isEmpty
            ? 'It checks out no repositories.'
            : 'It checks out ${repos.length} '
                  'repositor${repos.length == 1 ? 'y' : 'ies'}.',
      ].join(' '),
    );
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final name = call.string('name');
    if (name == null) {
      return CallResult.error(McpTool.missingArgument('name'));
    }
    final modeArg = call.arguments['mode'];
    final mode = modeArg == null ? Mode.chat : _modeOf(modeArg);
    if (mode == null) {
      return CallResult.error(McpTool.missingArgument('mode'));
    }
    final space = await _spaces.createSpace(
      workspaceId: call.workspaceId,
      userId: call.person!,
      name: name,
      agentIds: _stringList(call.arguments['agent_ids']) ?? const [],
      mode: mode,
      isPrivate: call.arguments['private'] == true,
      repoIds: _stringList(call.arguments['repo_ids']),
    );
    return CallResult.success(jsonEncode({'space': _spaceJson(space)}));
  }
}

/// Renames a space, archives or restores it, changes its repositories and
/// seats or unseats agents.
class UpdateSpaceTool extends ControlPlaneTool {
  /// Creates an [UpdateSpaceTool].
  UpdateSpaceTool({required this._spaces});

  final SpaceControlPort _spaces;

  @override
  String get name => 'update_space';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      'Changes a space the person this run acts for can post in: rename it, '
      'archive or restore it (archiving hides it and destroys nothing), set '
      'which repositories it checks out (repo_ids: [] for none, null for '
      'all), and seat or unseat agents. Pass only what should change. The '
      'person is asked to approve. Folders are organize_space_folders; who '
      'can open the space is share_space; deleting is delete_space.';

  @override
  String get resultNote =>
      'JSON {space_id, applied: [names of the changes made]}. Changes apply '
      'in the order name, archived, repo_ids, add_agent_ids, '
      'remove_agent_ids and stop at the first one refused.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'space_id': _spaceIdProperty,
      'name': {'type': 'string', 'description': 'A new name.'},
      'archived': {
        'type': 'boolean',
        'description': 'True to archive, false to restore.',
      },
      'repo_ids': {
        'type': ['array', 'null'],
        'items': {'type': 'string'},
        'description':
            'The repositories to check out: [] for none, null for every '
            'workspace repository. Worktrees of dropped repositories are '
            'released (uncommitted work is rescued, not deleted).',
      },
      'add_agent_ids': {
        'type': 'array',
        'items': {'type': 'string'},
        'description': 'Agents to seat (the person must be able to run them).',
      },
      'remove_agent_ids': {
        'type': 'array',
        'items': {'type': 'string'},
        'description': 'Agents to unseat.',
      },
    },
    'required': ['workspace_id', 'space_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final spaceId = arguments['space_id'];
    final person = scope?.actingUserId;
    final workspaceId = arguments['workspace_id'];
    if (spaceId is! String || person == null || workspaceId is! String) {
      return null;
    }
    final String current;
    try {
      current = (await _spaces.readableSpace(
        workspaceId: workspaceId,
        userId: person,
        spaceId: spaceId,
      )).name;
    } on AppException {
      return null;
    }
    final name = arguments['name'];
    final added = _stringList(arguments['add_agent_ids']) ?? const [];
    final removed = _stringList(arguments['remove_agent_ids']) ?? const [];
    final changes = [
      if (name is String && name.trim().isNotEmpty)
        'rename it to "${name.trim()}"',
      if (arguments['archived'] == true) 'archive it',
      if (arguments['archived'] == false) 'restore it from the archive',
      if (arguments.containsKey('repo_ids'))
        switch (_stringList(arguments['repo_ids'])) {
          null => 'check out every workspace repository',
          final repos when repos.isEmpty => 'check out no repositories',
          final repos =>
            'check out ${repos.length} '
                'repositor${repos.length == 1 ? 'y' : 'ies'}',
        },
      if (added.isNotEmpty)
        'seat ${added.length} agent${added.length == 1 ? '' : 's'}',
      if (removed.isNotEmpty)
        'unseat ${removed.length} agent${removed.length == 1 ? '' : 's'}',
    ];
    if (changes.isEmpty) {
      return null;
    }
    return ApprovalPayload(
      title: 'Change the space "$current"?',
      detail: 'The agent wants to ${changes.join(', ')}.',
    );
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final spaceId = call.string('space_id');
    if (spaceId == null) {
      return CallResult.error(McpTool.missingArgument('space_id'));
    }
    final args = call.arguments;
    final person = call.person!;
    final ws = call.workspaceId;
    // Not there and not theirs to read answer alike, before anything else.
    try {
      await _spaces.readableSpace(
        workspaceId: ws,
        userId: person,
        spaceId: spaceId,
      );
    } on AppException {
      return CallResult.error(ControlPlaneTool.unknown('space', spaceId));
    }
    final applied = <String>[];
    Map<String, dynamic> result({String? refused}) => {
      'space_id': spaceId,
      'applied': applied,
      'refused': ?refused,
    };
    try {
      final name = call.string('name');
      if (name != null) {
        await _spaces.renameSpace(
          workspaceId: ws,
          userId: person,
          spaceId: spaceId,
          name: name,
        );
        applied.add('name');
      }
      final archived = args['archived'];
      if (archived is bool) {
        await _spaces.setSpaceArchived(
          workspaceId: ws,
          userId: person,
          spaceId: spaceId,
          archived: archived,
        );
        applied.add('archived');
      }
      if (args.containsKey('repo_ids')) {
        await _spaces.setSpaceRepos(
          workspaceId: ws,
          userId: person,
          spaceId: spaceId,
          repoIds: _stringList(args['repo_ids']),
        );
        applied.add('repo_ids');
      }
      for (final agentId
          in _stringList(args['add_agent_ids']) ?? const <String>[]) {
        await _spaces.addAgent(
          workspaceId: ws,
          userId: person,
          spaceId: spaceId,
          agentId: agentId,
        );
        applied.add('add_agent:$agentId');
      }
      for (final agentId
          in _stringList(args['remove_agent_ids']) ?? const <String>[]) {
        await _spaces.removeParticipant(
          workspaceId: ws,
          userId: person,
          spaceId: spaceId,
          principalId: agentId,
        );
        applied.add('remove_agent:$agentId');
      }
    } on AppException catch (error) {
      return CallResult.error(jsonEncode(result(refused: error.message)));
    }
    if (applied.isEmpty) {
      return CallResult.error(
        'Nothing to change: pass name, archived, repo_ids, add_agent_ids or '
        'remove_agent_ids.',
      );
    }
    return CallResult.success(jsonEncode(result()));
  }
}

/// Deletes a space. A person is always asked.
class DeleteSpaceTool extends ControlPlaneTool {
  /// Creates a [DeleteSpaceTool].
  DeleteSpaceTool({required this._spaces, this._runs});

  final SpaceControlPort _spaces;
  final RunControlPort? _runs;

  @override
  String get name => 'delete_space';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneDelete};

  /// Not for scripts: a deletion is decided one at a time, by the model and
  /// then by a person.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Deletes a space with its conversations, messages and worktrees. This '
      'cannot be undone; prefer update_space with archived: true, which '
      'hides a space and keeps everything. The person this run acts for '
      'must be allowed to delete the space and is always asked to approve. '
      'Refused for the space this run works in and for a space with a run '
      'in progress.';

  @override
  String get resultNote =>
      'JSON {deleted: true, space_id, name, conversations}: what was removed.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'space_id': _spaceIdProperty,
    },
    'required': ['workspace_id', 'space_id'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final spaceId = arguments['space_id'];
    final person = scope?.actingUserId;
    final workspaceId = arguments['workspace_id'];
    if (spaceId is! String || person == null || workspaceId is! String) {
      return null;
    }
    try {
      final impact = await _spaces.deletionImpact(
        workspaceId: workspaceId,
        userId: person,
        spaceId: spaceId,
      );
      return ApprovalPayload(
        title: 'Delete the space "${impact.spaceName}"?',
        detail:
            'This removes ${impact.conversations} '
            'conversation${impact.conversations == 1 ? '' : 's'} with their '
            'messages, the space\'s worktrees and its machines, for all '
            '${impact.participants} participants. It cannot be undone. '
            'Archiving the space instead keeps everything.',
        isDestructive: true,
      );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final spaceId = call.string('space_id');
    if (spaceId == null) {
      return CallResult.error(McpTool.missingArgument('space_id'));
    }
    if (spaceId == call.scope?.spaceId) {
      return CallResult.error(
        'This is the space this run works in. A run does not delete its own '
        'space; the person can delete it from the space menu.',
      );
    }
    return orUnknown('space', spaceId, () async {
      final impact = await _spaces.deletionImpact(
        workspaceId: call.workspaceId,
        userId: call.person!,
        spaceId: spaceId,
      );
      final live =
          await _runs?.activeRunCount(
            workspaceId: call.workspaceId,
            spaceId: spaceId,
          ) ??
          0;
      if (live > 0) {
        return CallResult.error(
          'The space "${impact.spaceName}" has $live run'
          '${live == 1 ? '' : 's'} in progress. Stop '
          '${live == 1 ? 'it' : 'them'} first (stop_run), or archive the '
          'space instead.',
        );
      }
      await _spaces.deleteSpace(
        workspaceId: call.workspaceId,
        userId: call.person!,
        spaceId: spaceId,
      );
      return CallResult.success(
        jsonEncode({
          'deleted': true,
          'space_id': spaceId,
          'name': impact.spaceName,
          'conversations': impact.conversations,
        }),
      );
    });
  }
}

/// Gives or takes away access to a space, as the person the run acts for.
class ShareSpaceTool extends ControlPlaneTool {
  /// Creates a [ShareSpaceTool].
  ShareSpaceTool({required this._spaces});

  final SpaceControlPort _spaces;

  @override
  String get name => 'share_space';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  /// Not for scripts: it changes who can read a space, which the model
  /// decides one grant at a time.
  @override
  bool get scriptCallable => false;

  @override
  String get description =>
      'Gives a person, an agent or a team a role on a space, or takes one '
      'away, as the person this run acts for, who must be allowed to share '
      'the space. Roles: viewer (read), editor (read and post), owner '
      '(also share and delete). The person is asked to approve.';

  @override
  String get resultNote => 'JSON {space_id, subject, role, revoked}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'space_id': _spaceIdProperty,
      'subject_type': {
        'type': 'string',
        'enum': ['user', 'agent', 'team'],
        'description': 'What gets the role.',
      },
      'subject_id': {'type': 'string', 'description': 'Its id.'},
      'role': {
        'type': 'string',
        'enum': ['viewer', 'editor', 'owner'],
      },
      'revoke': {
        'type': 'boolean',
        'description': 'True to take the role away instead of granting it.',
      },
    },
    'required': [
      'workspace_id',
      'space_id',
      'subject_type',
      'subject_id',
      'role',
    ],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final spaceId = arguments['space_id'];
    final workspaceId = arguments['workspace_id'];
    final subjectType = arguments['subject_type'];
    final subjectId = arguments['subject_id'];
    final role = arguments['role'];
    final person = scope?.actingUserId;
    // Only values of the closed sets and a plain id reach the card.
    if (spaceId is! String ||
        workspaceId is! String ||
        person == null ||
        !_subjectTypes.contains(subjectType) ||
        !_roles.contains(role) ||
        subjectId is! String ||
        !_plainId.hasMatch(subjectId)) {
      return null;
    }
    final String spaceName;
    try {
      spaceName = (await _spaces.readableSpace(
        workspaceId: workspaceId,
        userId: person,
        spaceId: spaceId,
      )).name;
    } on AppException {
      return null;
    }
    final revoke = arguments['revoke'] == true;
    return ApprovalPayload(
      title: revoke
          ? 'Take away access to the space "$spaceName"?'
          : 'Share the space "$spaceName"?',
      detail: revoke
          ? 'The agent wants to remove the $role role of the $subjectType '
                '$subjectId.'
          : 'The agent wants to make the $subjectType $subjectId $role of '
                'this space.',
    );
  }

  static const _subjectTypes = {'user', 'agent', 'team'};
  static const _roles = {'viewer', 'editor', 'owner'};
  static final _plainId = RegExp(r'^[A-Za-z0-9_.:@-]{1,120}$');

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final spaceId = call.string('space_id');
    final subjectType = call.string('subject_type');
    final subjectId = call.string('subject_id');
    final role = call.string('role');
    for (final (key, value) in [
      ('space_id', spaceId),
      ('subject_type', subjectType),
      ('subject_id', subjectId),
      ('role', role),
    ]) {
      if (value == null) {
        return CallResult.error(McpTool.missingArgument(key));
      }
    }
    if (!_subjectTypes.contains(subjectType)) {
      return CallResult.error(McpTool.missingArgument('subject_type'));
    }
    if (!_roles.contains(role)) {
      return CallResult.error(McpTool.missingArgument('role'));
    }
    final revoke = call.arguments['revoke'] == true;
    return orUnknown('space', spaceId!, () async {
      await _spaces.shareSpace(
        workspaceId: call.workspaceId,
        userId: call.person!,
        spaceId: spaceId,
        subjectType: subjectType!,
        subjectId: subjectId!,
        relation: role!,
        revoke: revoke,
      );
      return CallResult.success(
        jsonEncode({
          'space_id': spaceId,
          'subject': '$subjectType:$subjectId',
          'role': role,
          'revoked': revoke,
        }),
      );
    });
  }
}

/// Creates a conversation in a space.
class CreateConversationTool extends ControlPlaneTool {
  /// Creates a [CreateConversationTool].
  CreateConversationTool({required this._spaces});

  final SpaceControlPort _spaces;

  @override
  String get name => 'create_conversation';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      'Creates a conversation in a space the person this run acts for can '
      'read, with a title and a mode. It starts empty and starts no run: to '
      'put an agent to work in it, call message_agent_in_space with the '
      'returned id. The person is asked to approve.';

  @override
  String get resultNote =>
      'JSON {conversation: {id, space_id, title, mode, archived, is_thread, '
      'created_at, updated_at}}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'space_id': _spaceIdProperty,
      'title': {'type': 'string', 'description': 'What the work is about.'},
      'mode': _modeProperty,
    },
    'required': ['workspace_id', 'space_id', 'title'],
  };

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final title = arguments['title'];
    final spaceId = arguments['space_id'];
    final workspaceId = arguments['workspace_id'];
    final person = scope?.actingUserId;
    if (title is! String ||
        spaceId is! String ||
        workspaceId is! String ||
        person == null) {
      return null;
    }
    try {
      final space = await _spaces.readableSpace(
        workspaceId: workspaceId,
        userId: person,
        spaceId: spaceId,
      );
      return ApprovalPayload(
        title: 'Create a conversation in "${space.name}"?',
        detail:
            'A new conversation titled "${title.trim()}" in '
            '${_modeOf(arguments['mode'])?.name ?? Mode.chat.name} mode. '
            'Nothing runs in it until an agent is messaged there.',
      );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final spaceId = call.string('space_id');
    final title = call.string('title');
    if (spaceId == null) {
      return CallResult.error(McpTool.missingArgument('space_id'));
    }
    if (title == null) {
      return CallResult.error(McpTool.missingArgument('title'));
    }
    final modeArg = call.arguments['mode'];
    final mode = modeArg == null ? Mode.chat : _modeOf(modeArg);
    if (mode == null) {
      return CallResult.error(McpTool.missingArgument('mode'));
    }
    try {
      await _spaces.readableSpace(
        workspaceId: call.workspaceId,
        userId: call.person!,
        spaceId: spaceId,
      );
    } on AppException {
      return CallResult.error(ControlPlaneTool.unknown('space', spaceId));
    }
    final conversation = await _spaces.createConversation(
      workspaceId: call.workspaceId,
      userId: call.person!,
      spaceId: spaceId,
      title: title,
      mode: mode,
    );
    return CallResult.success(
      jsonEncode({'conversation': _conversationJson(conversation)}),
    );
  }
}

/// Renames a conversation, sets its mode, archives or reopens it.
class UpdateConversationTool extends ControlPlaneTool {
  /// Creates an [UpdateConversationTool].
  UpdateConversationTool({required this._spaces});

  final SpaceControlPort _spaces;

  @override
  String get name => 'update_conversation';

  @override
  Set<ActionClass> get actionClasses => const {ActionClass.controlPlaneWrite};

  @override
  String get description =>
      'Changes a conversation in a space the person this run acts for can '
      'read: rename it, set the mode its runs work under, archive or reopen '
      'it. Archiving closes a conversation and keeps its messages; a '
      'conversation is never deleted. Pass only what should change. The '
      'person is asked to approve.';

  @override
  String get resultNote =>
      'JSON {conversation_id, applied: [title, mode, archived as changed]}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': ControlPlaneTool.workspaceProperty,
      'conversation_id': {
        'type': 'string',
        'description': 'The conversation to change (see get_space).',
      },
      'title': {'type': 'string', 'description': 'A new title.'},
      'mode': _modeProperty,
      'archived': {
        'type': 'boolean',
        'description': 'True to archive, false to reopen.',
      },
    },
    'required': ['workspace_id', 'conversation_id'],
  };

  /// `conversation_id` is a target here: the model names it.
  @override
  Set<String> get forcedScopeKeys => const {};

  @override
  Future<ApprovalPayload?> describeForApproval(
    Map<String, dynamic> arguments,
    McpCallScope? scope,
  ) async {
    final id = arguments['conversation_id'];
    final workspaceId = arguments['workspace_id'];
    final person = scope?.actingUserId;
    if (id is! String || workspaceId is! String || person == null) {
      return null;
    }
    try {
      final conversation = await _spaces.readableConversation(
        workspaceId: workspaceId,
        userId: person,
        conversationId: id,
      );
      final title = arguments['title'];
      final mode = _modeOf(arguments['mode']);
      final changes = [
        if (title is String && title.trim().isNotEmpty)
          'rename it to "${title.trim()}"',
        if (mode != null) 'set its mode to ${mode.name}',
        if (arguments['archived'] == true) 'archive it',
        if (arguments['archived'] == false) 'reopen it',
      ];
      return changes.isEmpty
          ? null
          : ApprovalPayload(
              title: 'Change the conversation "${conversation.title}"?',
              detail: 'The agent wants to ${changes.join(', ')}.',
            );
    } on AppException {
      return null;
    }
  }

  @override
  Future<CallResult> runFor(ControlPlaneCall call) async {
    final id = call.string('conversation_id');
    if (id == null) {
      return CallResult.error(McpTool.missingArgument('conversation_id'));
    }
    final person = call.person!;
    try {
      await _spaces.readableConversation(
        workspaceId: call.workspaceId,
        userId: person,
        conversationId: id,
      );
    } on AppException {
      return CallResult.error(ControlPlaneTool.unknown('conversation', id));
    }
    final applied = <String>[];
    final title = call.string('title');
    if (title != null) {
      await _spaces.renameConversation(
        workspaceId: call.workspaceId,
        userId: person,
        conversationId: id,
        title: title,
      );
      applied.add('title');
    }
    final modeArg = call.arguments['mode'];
    if (modeArg != null) {
      final mode = _modeOf(modeArg);
      if (mode == null) {
        return CallResult.error(McpTool.missingArgument('mode'));
      }
      await _spaces.setConversationMode(
        workspaceId: call.workspaceId,
        userId: person,
        conversationId: id,
        mode: mode,
      );
      applied.add('mode');
    }
    final archived = call.arguments['archived'];
    if (archived is bool) {
      await _spaces.setConversationArchived(
        workspaceId: call.workspaceId,
        userId: person,
        conversationId: id,
        archived: archived,
      );
      applied.add('archived');
    }
    if (applied.isEmpty) {
      return CallResult.error(
        'Nothing to change: pass title, mode or archived.',
      );
    }
    return CallResult.success(
      jsonEncode({'conversation_id': id, 'applied': applied}),
    );
  }
}
