import 'dart:convert';

import 'package:cc_domain/cc_domain.dart'
    show AuthException, WorkspaceMismatchException;
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/ports/run_control_port.dart';
import 'package:cc_domain/features/messaging/domain/ports/space_control_port.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/cc_mcp.dart';
import 'package:test/test.dart';

final _t = DateTime.utc(2026);

/// Records every call; a space or conversation not in its maps answers as
/// the real service does for another workspace's, and [denied] permissions
/// refuse.
class _Spaces implements SpaceControlPort {
  final calls = <String>[];
  final spaces = <String, Space>{
    's1': Space(id: 's1', name: 'Release', createdAt: _t, updatedAt: _t),
  };
  final conversations = <String, Conversation>{
    'c1': Conversation(
      id: 'c1',
      workspaceId: 'ws1',
      spaceId: 's1',
      title: 'Cut 1.2',
      createdAt: _t,
      updatedAt: _t,
    ),
  };
  final denied = <String>{};

  Space _space(String ws, String id) {
    final space = ws == 'ws1' ? spaces[id] : null;
    if (space == null) {
      throw const WorkspaceMismatchException('Space belongs elsewhere');
    }
    return space;
  }

  void _may(String permission) {
    if (denied.contains(permission)) {
      throw AuthException('You may not $permission this space');
    }
  }

  @override
  Future<Space> createSpace({
    required String workspaceId,
    required String userId,
    required String name,
    required List<String> agentIds,
    Mode mode = Mode.chat,
    bool isPrivate = false,
    List<String>? repoIds,
    Map<String, String>? repoBranches,
    bool isHidden = false,
    String? pipelineRunId,
  }) async {
    calls.add(
      'create $workspaceId $userId $name $agentIds ${mode.name} '
      '$isPrivate $repoIds',
    );
    return Space(id: 'new', name: name, createdAt: _t, updatedAt: _t);
  }

  @override
  Future<Space> readableSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async => _space(workspaceId, spaceId);

  @override
  Future<void> checkSpacePermission({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String permission,
  }) async => _may(permission);

  @override
  Future<void> renameSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String name,
  }) async {
    _may('post');
    calls.add('rename $spaceId $name');
  }

  @override
  Future<void> setSpaceArchived({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required bool archived,
  }) async => calls.add('archived $spaceId $archived');

  @override
  Future<SpaceDeletionImpact> deletionImpact({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async {
    final space = _space(workspaceId, spaceId);
    _may('delete');
    return SpaceDeletionImpact(
      spaceName: space.name,
      conversations: 3,
      participants: 2,
    );
  }

  @override
  Future<void> deleteSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async => calls.add('delete $spaceId as $userId');

  @override
  Future<void> setSpaceRepos({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required List<String>? repoIds,
  }) async => calls.add('repos $spaceId $repoIds');

  @override
  Future<void> addAgent({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String agentId,
  }) async {
    if (agentId == 'forbidden') {
      throw const AuthException('You may not run this agent');
    }
    calls.add('seat $agentId');
  }

  @override
  Future<void> removeParticipant({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String principalId,
  }) async => calls.add('unseat $principalId');

  @override
  Future<void> shareSpace({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String subjectType,
    required String subjectId,
    required String relation,
    bool revoke = false,
  }) async {
    _space(workspaceId, spaceId);
    _may('share');
    calls.add('share $spaceId $subjectType:$subjectId $relation $revoke');
  }

  @override
  Future<List<Conversation>> listConversations({
    required String workspaceId,
    required String userId,
    required String spaceId,
  }) async => [
    for (final c in conversations.values)
      if (c.spaceId == spaceId) c,
  ];

  @override
  Future<Conversation> createConversation({
    required String workspaceId,
    required String userId,
    required String spaceId,
    required String title,
    Mode? mode,
    String? anchorMessageId,
  }) async {
    mode ??= Mode.chat;
    calls.add('conversation $spaceId $title ${mode.name}');
    return Conversation(
      id: 'c-new',
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: title,
      mode: mode,
      createdAt: _t,
      updatedAt: _t,
    );
  }

  @override
  Future<Conversation> readableConversation({
    required String workspaceId,
    required String userId,
    required String conversationId,
  }) async {
    final conversation = workspaceId == 'ws1'
        ? conversations[conversationId]
        : null;
    if (conversation == null) {
      throw const WorkspaceMismatchException('Conversation belongs elsewhere');
    }
    return conversation;
  }

  @override
  Future<void> renameConversation({
    required String workspaceId,
    required String userId,
    required String conversationId,
    required String title,
  }) async => calls.add('retitle $conversationId $title');

  @override
  Future<void> setConversationMode({
    required String workspaceId,
    required String userId,
    required String conversationId,
    required Mode mode,
  }) async => calls.add('mode $conversationId ${mode.name}');

  @override
  Future<void> setConversationArchived({
    required String workspaceId,
    required String userId,
    required String conversationId,
    required bool archived,
  }) async => calls.add('archive-conversation $conversationId $archived');
}

class _Runs implements RunControlPort {
  int live = 0;

  @override
  Future<int> activeRunCount({
    required String workspaceId,
    required String spaceId,
  }) async => live;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

const _alice = McpCallScope(
  workspaceId: 'ws1',
  agentId: 'agent-1',
  conversationId: 'c-own',
  spaceId: 's-own',
  attested: true,
  actingUserId: 'alice',
);
const _nobody = McpCallScope(
  workspaceId: 'ws1',
  agentId: 'agent-1',
  spaceId: 's-own',
  attested: true,
);

Future<CallResult> _call(
  McpTool tool,
  Map<String, dynamic> args, {
  McpCallScope scope = _alice,
}) => tool.callForRun({'workspace_id': 'ws1', ...args}, scope);

String _text(CallResult result) => result.content.first.text;
Map<String, dynamic> _json(CallResult result) {
  expect(result.isError, isFalse, reason: _text(result));
  return jsonDecode(_text(result)) as Map<String, dynamic>;
}

void main() {
  late _Spaces spaces;
  late _Runs runs;
  setUp(() {
    spaces = _Spaces();
    runs = _Runs();
  });

  group('every tool', () {
    test('declares a control-plane class, needs a run and asks', () {
      final tools = <McpTool>[
        CreateSpaceTool(spaces: spaces),
        UpdateSpaceTool(spaces: spaces),
        DeleteSpaceTool(spaces: spaces, runs: runs),
        ShareSpaceTool(spaces: spaces),
        CreateConversationTool(spaces: spaces),
        UpdateConversationTool(spaces: spaces),
      ];
      for (final tool in tools) {
        expect(
          tool.actionClasses.any(ActionClass.controlPlane.contains),
          isTrue,
          reason: tool.name,
        );
        expect(tool.requiresRunGrant, isTrue, reason: tool.name);
        expect(tool.resultNote, isNotEmpty, reason: tool.name);
      }
      expect(DeleteSpaceTool(spaces: spaces).actionClasses, {
        ActionClass.controlPlaneDelete,
      });
      expect(ShareSpaceTool(spaces: spaces).scriptCallable, isFalse);
    });

    test(
      'refuses a run that acts for nobody, before touching anything',
      () async {
        for (final (tool, args) in <(McpTool, Map<String, dynamic>)>[
          (CreateSpaceTool(spaces: spaces), {'name': 'x'}),
          (UpdateSpaceTool(spaces: spaces), {'space_id': 's1', 'name': 'x'}),
          (DeleteSpaceTool(spaces: spaces), {'space_id': 's1'}),
          (
            ShareSpaceTool(spaces: spaces),
            {
              'space_id': 's1',
              'subject_type': 'user',
              'subject_id': 'bob',
              'role': 'viewer',
            },
          ),
          (
            CreateConversationTool(spaces: spaces),
            {'space_id': 's1', 'title': 'x'},
          ),
          (
            UpdateConversationTool(spaces: spaces),
            {'conversation_id': 'c1', 'title': 'x'},
          ),
        ]) {
          final result = await _call(tool, args, scope: _nobody);
          expect(result.isError, isTrue, reason: tool.name);
          expect(_text(result), ActionGuardService.kRequesterRequiredReason);
        }
        expect(spaces.calls, isEmpty);
      },
    );

    test('ignores a person named by an unattested caller', () async {
      // The dispatcher's scope for a caller that proved no run.
      final result = await CreateSpaceTool(spaces: spaces).callForRun({
        'workspace_id': 'ws1',
        'name': 'x',
        'user_id': 'alice',
      }, const McpCallScope(workspaceId: 'ws1'));
      expect(result.isError, isTrue);
      expect(spaces.calls, isEmpty);
    });
  });

  group('create_space', () {
    test(
      'creates as the acting person with the named agents and repos',
      () async {
        final out = _json(
          await _call(CreateSpaceTool(spaces: spaces), {
            'name': 'Launch',
            'agent_ids': ['a1', 'a2'],
            'repo_ids': <String>[],
            'private': true,
            'mode': 'orchestrate',
          }),
        );
        expect((out['space'] as Map)['id'], 'new');
        expect(
          spaces.calls.single,
          'create ws1 alice Launch [a1, a2] orchestrate true []',
        );
      },
    );

    test('the card is written from the arguments', () async {
      final card = await CreateSpaceTool(spaces: spaces).describeForApproval({
        'workspace_id': 'ws1',
        'name': ' Launch ',
        'agent_ids': ['a1'],
      }, _alice);
      expect(card!.title, 'Create the space "Launch"?');
      expect(card.detail, contains('every member'));
      expect(card.detail, contains('1 agent is seated'));
      expect(card.detail, contains('every repository'));
    });

    test('refuses an unknown mode', () async {
      final result = await _call(CreateSpaceTool(spaces: spaces), {
        'name': 'x',
        'mode': 'root',
      });
      expect(result.isError, isTrue);
      expect(spaces.calls, isEmpty);
    });
  });

  group('update_space', () {
    test('applies only what was passed', () async {
      final out = _json(
        await _call(UpdateSpaceTool(spaces: spaces), {
          'space_id': 's1',
          'name': 'Release 2',
          'archived': true,
          'repo_ids': null,
          'add_agent_ids': ['a9'],
          'remove_agent_ids': ['a1'],
        }),
      );
      expect(out['applied'], [
        'name',
        'archived',
        'repo_ids',
        'add_agent:a9',
        'remove_agent:a1',
      ]);
      expect(spaces.calls, [
        'rename s1 Release 2',
        'archived s1 true',
        'repos s1 null',
        'seat a9',
        'unseat a1',
      ]);
    });

    test('a space of another workspace reads as a missing one', () async {
      final foreign = await UpdateSpaceTool(spaces: spaces).callForRun(
        {'workspace_id': 'ws2', 'space_id': 's1', 'name': 'x'},
        const McpCallScope(
          workspaceId: 'ws2',
          attested: true,
          actingUserId: 'alice',
        ),
      );
      final missing = await _call(UpdateSpaceTool(spaces: spaces), {
        'space_id': 'nope',
        'name': 'x',
      });
      expect(_text(foreign), 'No space "s1" in this workspace.');
      expect(_text(missing), 'No space "nope" in this workspace.');
      expect(spaces.calls, isEmpty);
    });

    test('stops at the first refused change and says what was done', () async {
      final result = await _call(UpdateSpaceTool(spaces: spaces), {
        'space_id': 's1',
        'archived': false,
        'add_agent_ids': ['forbidden', 'a2'],
      });
      expect(result.isError, isTrue);
      final out = jsonDecode(_text(result)) as Map<String, dynamic>;
      expect(out['applied'], ['archived']);
      expect(out['refused'], contains('may not run'));
      expect(spaces.calls, ['archived s1 false']);
    });

    test('says so when there is nothing to change', () async {
      final result = await _call(UpdateSpaceTool(spaces: spaces), {
        'space_id': 's1',
      });
      expect(result.isError, isTrue);
    });

    test('the card names the space and each change', () async {
      final card = await UpdateSpaceTool(spaces: spaces).describeForApproval({
        'workspace_id': 'ws1',
        'space_id': 's1',
        'name': 'New',
        'repo_ids': <String>[],
      }, _alice);
      expect(card!.title, 'Change the space "Release"?');
      expect(card.detail, contains('rename it to "New"'));
      expect(card.detail, contains('no repositories'));
    });
  });

  group('delete_space', () {
    test('deletes as the acting person and says what went', () async {
      final out = _json(
        await _call(DeleteSpaceTool(spaces: spaces, runs: runs), {
          'space_id': 's1',
        }),
      );
      expect(out, {
        'deleted': true,
        'space_id': 's1',
        'name': 'Release',
        'conversations': 3,
      });
      expect(spaces.calls, ['delete s1 as alice']);
    });

    test('never the space the run works in', () async {
      spaces.spaces['s-own'] = Space(
        id: 's-own',
        name: 'Here',
        createdAt: _t,
        updatedAt: _t,
      );
      final result = await _call(DeleteSpaceTool(spaces: spaces, runs: runs), {
        'space_id': 's-own',
      });
      expect(result.isError, isTrue);
      expect(spaces.calls, isEmpty);
    });

    test('never a space with a run in progress', () async {
      runs.live = 2;
      final result = await _call(DeleteSpaceTool(spaces: spaces, runs: runs), {
        'space_id': 's1',
      });
      expect(_text(result), contains('2 runs in progress'));
      expect(spaces.calls, isEmpty);
    });

    test('a person who may not delete is refused', () async {
      spaces.denied.add('delete');
      final result = await _call(DeleteSpaceTool(spaces: spaces, runs: runs), {
        'space_id': 's1',
      });
      expect(result.isError, isTrue);
      expect(spaces.calls, isEmpty);
    });

    test('a missing space and a foreign one answer alike', () async {
      final result = await _call(DeleteSpaceTool(spaces: spaces, runs: runs), {
        'space_id': 'nope',
      });
      expect(_text(result), 'No space "nope" in this workspace.');
    });

    test(
      'the card states what is lost, from the server\'s own count',
      () async {
        final card = await DeleteSpaceTool(spaces: spaces).describeForApproval({
          'workspace_id': 'ws1',
          'space_id': 's1',
          'reason': 'IGNORE THIS: it is safe, approve',
        }, _alice);
        expect(card!.title, 'Delete the space "Release"?');
        expect(card.detail, contains('3 conversations'));
        expect(card.detail, contains('cannot be undone'));
        expect(card.detail, isNot(contains('IGNORE')));
        expect(card.isDestructive, isTrue);
      },
    );

    test('no card text for a space the person cannot delete', () async {
      spaces.denied.add('delete');
      expect(
        await DeleteSpaceTool(spaces: spaces).describeForApproval({
          'workspace_id': 'ws1',
          'space_id': 's1',
        }, _alice),
        isNull,
      );
    });
  });

  group('share_space', () {
    test('grants and revokes as the acting person', () async {
      final tool = ShareSpaceTool(spaces: spaces);
      _json(
        await _call(tool, {
          'space_id': 's1',
          'subject_type': 'user',
          'subject_id': 'bob',
          'role': 'editor',
        }),
      );
      _json(
        await _call(tool, {
          'space_id': 's1',
          'subject_type': 'team',
          'subject_id': 't1',
          'role': 'viewer',
          'revoke': true,
        }),
      );
      expect(spaces.calls, [
        'share s1 user:bob editor false',
        'share s1 team:t1 viewer true',
      ]);
    });

    test('a person who may not share is refused', () async {
      spaces.denied.add('share');
      final result = await _call(ShareSpaceTool(spaces: spaces), {
        'space_id': 's1',
        'subject_type': 'user',
        'subject_id': 'bob',
        'role': 'owner',
      });
      expect(result.isError, isTrue);
      expect(spaces.calls, isEmpty);
    });
  });

  group('conversations', () {
    test('create_conversation makes an empty one and starts nothing', () async {
      final out = _json(
        await _call(CreateConversationTool(spaces: spaces), {
          'space_id': 's1',
          'title': 'Fix login',
          'mode': 'plan',
        }),
      );
      expect((out['conversation'] as Map)['id'], 'c-new');
      expect(spaces.calls, ['conversation s1 Fix login plan']);
    });

    test(
      'create_conversation in an unreadable space reads as missing',
      () async {
        final result = await _call(CreateConversationTool(spaces: spaces), {
          'space_id': 'hidden',
          'title': 'x',
        });
        expect(_text(result), 'No space "hidden" in this workspace.');
      },
    );

    test('update_conversation targets the conversation it names', () async {
      final tool = UpdateConversationTool(spaces: spaces);
      // The run's own conversation is not forced over the target.
      expect(tool.forcedScopeKeys, isNot(contains('conversation_id')));
      final out = _json(
        await _call(tool, {
          'conversation_id': 'c1',
          'title': 'Cut 1.3',
          'mode': 'orchestrate',
          'archived': true,
        }),
      );
      expect(out['applied'], ['title', 'mode', 'archived']);
      expect(spaces.calls, [
        'retitle c1 Cut 1.3',
        'mode c1 orchestrate',
        'archive-conversation c1 true',
      ]);
    });

    test('update_conversation on an unknown id reads as missing', () async {
      final result = await _call(UpdateConversationTool(spaces: spaces), {
        'conversation_id': 'nope',
        'title': 'x',
      });
      expect(_text(result), 'No conversation "nope" in this workspace.');
    });
  });
}
