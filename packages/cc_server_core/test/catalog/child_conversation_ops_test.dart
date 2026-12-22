import 'package:cc_domain/cc_domain.dart'
    show
        AuthException,
        ChildConversationRefusedException,
        ValidationException,
        WorkspaceMismatchException;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show WorkspaceDefaultRunSettings;
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/catalog/child_conversation_ops.dart';
import 'package:test/test.dart';

import '../helpers/seed_spaces.dart';
import '../helpers/test_database.dart';

/// `conversation.setRunSettings`, `conversation.stopChildRun` and
/// `conversation.closeChild` over the real conversation table: the
/// conversation is found in the caller's workspace only, the space gate runs
/// before anything is written, only run settings the workspace can run are
/// stored, and the child ops act as the caller.
void main() {
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoConversationRepository conversations;
  late _Children children;
  late Set<String> readOnly;
  late List<RepoOp> ops;
  late DaoWorkspaceSettingsRepository settings;
  late DaoUserActivityRepository activity;

  final sonnet = RunSettings(adapterId: 'claude-code', modelId: 'sonnet');
  const sonnetJson = {'adapter_id': 'claude-code', 'model_id': 'sonnet'};

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    for (final ws in ['ws-1', 'ws-2']) {
      await seedTestWorkspace(global, dbs, ws);
    }
    await seedConversation(dbs.of('ws-1'), 'conv-1', spaceId: 'space-1');
    await seedConversation(dbs.of('ws-2'), 'conv-9', spaceId: 'space-9');
    conversations = DaoConversationRepository(dbs);
    final root = (await conversations.getById(
      workspaceId: 'ws-1',
      conversationId: 'conv-1',
    ))!;
    await conversations.insertChildWithinCap(
      child: Conversation(
        id: 'child-1',
        workspaceId: 'ws-1',
        spaceId: root.spaceId,
        title: 'Scout',
        parentConversationId: root.id,
        spawnDepth: 1,
        subAgentState: SubAgentState.running,
        task: 'Look around.',
        createdAt: root.createdAt,
        updatedAt: root.updatedAt,
      ),
      rootConversationId: root.id,
      maxChildren: 3,
    );
    children = _Children(conversations);
    readOnly = {};
    settings = DaoWorkspaceSettingsRepository(dbs);
    activity = DaoUserActivityRepository(dbs);
    ops = buildChildConversationOps(
      conversations: conversations,
      defaults: WorkspaceDefaultRunSettings(
        store: settings,
        activity: activity,
        // Every lane here lists what it runs.
        listed: (ws, settings) async => settings.modelId != 'gone',
      ),
      children: children,
      modelAvailable: (ws, settings) async => settings.modelId != 'gone',
      requireSpaceWrite: (ws, user, space) async {
        if (readOnly.contains(space)) {
          throw const AuthException('no post', code: 'space_forbidden');
        }
      },
    );
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  Future<Map<String, Object?>> call(
    String name,
    Map<String, Object?> args, {
    String workspaceId = 'ws-1',
  }) async => Map<String, Object?>.from(
    await ops
            .firstWhere((o) => o.name == name)
            .handler(
              RepoOpContext(
                args: args,
                workspaceId: workspaceId,
                deviceId: 'device-1',
                userId: 'user-1',
              ),
            )
        as Map,
  );

  Matcher refused(String kind) =>
      throwsA(isA<ValidationException>().having((e) => e.code, 'code', kind));

  Future<RunSettings?> stored() async => (await conversations.getById(
    workspaceId: 'ws-1',
    conversationId: 'conv-1',
  ))!.runSettings;

  test('the pack', () {
    expect(
      [for (final o in ops) o.name],
      [
        'conversation.setRunSettings',
        'conversation.stopChildRun',
        'conversation.closeChild',
      ],
    );
  });

  group('conversation.setRunSettings', () {
    test(
      'sets run settings the workspace can run, and null clears them',
      () async {
        expect(
          await call('conversation.setRunSettings', {
            'conversation_id': 'conv-1',
            'run_settings': sonnetJson,
          }),
          {'ok': true, 'workspace_default_set': true},
        );
        expect(await stored(), sonnet);
        await call('conversation.setRunSettings', {
          'conversation_id': 'conv-1',
          'run_settings': null,
        });
        expect(await stored(), isNull);
      },
    );

    test('refuses a model no lane offers, malformed settings and an absent '
        'argument, and stores nothing', () async {
      await expectLater(
        call('conversation.setRunSettings', {
          'conversation_id': 'conv-1',
          'run_settings': {'adapter_id': 'claude-code', 'model_id': 'gone'},
        }),
        refused(runSettingsUnavailableKind),
      );
      await expectLater(
        call('conversation.setRunSettings', {
          'conversation_id': 'conv-1',
          'run_settings': {'adapter_id': 'claude-code'},
        }),
        refused(runSettingsUnavailableKind),
      );
      await expectLater(
        call('conversation.setRunSettings', {'conversation_id': 'conv-1'}),
        refused(runSettingsUnavailableKind),
      );
      expect(await stored(), isNull);
    });

    test('the first pick on a root conversation becomes the default of a '
        'workspace that has none, recorded as that member; a second pick '
        'leaves it', () async {
      final opus = {'adapter_id': 'claude-code', 'model_id': 'opus'};
      await seedConversation(dbs.of('ws-1'), 'conv-2', spaceId: 'space-1');
      final first = call('conversation.setRunSettings', {
        'conversation_id': 'conv-1',
        'run_settings': sonnetJson,
      });
      final second = call('conversation.setRunSettings', {
        'conversation_id': 'conv-2',
        'run_settings': opus,
      });
      final results = await Future.wait([first, second]);
      expect(
        results.map((r) => r['workspace_default_set']),
        unorderedEquals([true, false]),
      );
      final winner = results.first['workspace_default_set'] == true
          ? sonnet
          : RunSettings(adapterId: 'claude-code', modelId: 'opus');
      expect(
        decodeRunSettingsSetting(
          await settings.get('ws-1', defaultRunSettingsSettingKey),
        ),
        winner,
      );
      await call('conversation.setRunSettings', {
        'conversation_id': 'conv-1',
        'run_settings': opus,
      });
      expect(
        decodeRunSettingsSetting(
          await settings.get('ws-1', defaultRunSettingsSettingKey),
        ),
        winner,
      );
      final audit = (await activity.getForWorkspace(
        'ws-1',
      )).where((e) => e.action == 'workspace_settings.adoptFirstPick').single;
      expect(audit.userId, 'user-1');
      expect(audit.deviceId, 'device-1');
      expect(audit.targetId, defaultRunSettingsSettingKey);
      // Another workspace is untouched.
      expect(await settings.get('ws-2', defaultRunSettingsSettingKey), isNull);
      expect(await activity.getForWorkspace('ws-2'), isEmpty);
    });

    test('an existing default is never replaced; refused settings, a clear '
        "and a child conversation's settings set none", () async {
      await call('conversation.setRunSettings', {
        'conversation_id': 'child-1',
        'run_settings': sonnetJson,
      });
      await call('conversation.setRunSettings', {
        'conversation_id': 'conv-1',
        'run_settings': null,
      });
      await expectLater(
        call('conversation.setRunSettings', {
          'conversation_id': 'conv-1',
          'run_settings': {'adapter_id': 'claude-code', 'model_id': 'gone'},
        }),
        refused(runSettingsUnavailableKind),
      );
      expect(await settings.get('ws-1', defaultRunSettingsSettingKey), isNull);

      const set = '{"adapter_id":"claude-code","model_id":"haiku"}';
      await settings.set('ws-1', defaultRunSettingsSettingKey, set);
      expect(
        await call('conversation.setRunSettings', {
          'conversation_id': 'conv-1',
          'run_settings': sonnetJson,
        }),
        {'ok': true, 'workspace_default_set': false},
      );
      expect(await settings.get('ws-1', defaultRunSettingsSettingKey), set);
      expect(await activity.getForWorkspace('ws-1'), isEmpty);
    });

    test('needs post on the space', () async {
      readOnly.add('space-1');
      await expectLater(
        call('conversation.setRunSettings', {
          'conversation_id': 'conv-1',
          'run_settings': sonnetJson,
        }),
        throwsA(isA<AuthException>()),
      );
      expect(await stored(), isNull);
    });

    test("another workspace's conversation is not found here", () async {
      await expectLater(
        call('conversation.setRunSettings', {
          'conversation_id': 'conv-9',
          'run_settings': sonnetJson,
        }),
        throwsA(isA<WorkspaceMismatchException>()),
      );
      final foreign = await conversations.getById(
        workspaceId: 'ws-2',
        conversationId: 'conv-9',
      );
      expect(foreign!.runSettings, isNull);
    });
  });

  group('the child ops', () {
    test('stopChildRun stops the run as the person and returns the child, '
        'still open', () async {
      final out = await call('conversation.stopChildRun', {
        'conversation_id': 'child-1',
      });
      expect(children.calls, ['stop child-1 user-1']);
      final wire = out['conversation']! as Map;
      expect(wire['id'], 'child-1');
      expect(wire['parent_conversation_id'], 'conv-1');
    });

    test('closeChild closes it as the person', () async {
      final out = await call('conversation.closeChild', {
        'conversation_id': 'child-1',
      });
      expect(children.calls, ['close child-1 user-1']);
      expect((out['conversation']! as Map)['sub_agent_state'], 'stopped');
    });

    test(
      'a root is refused by the service with conversation_not_child',
      () async {
        for (final name in [
          'conversation.stopChildRun',
          'conversation.closeChild',
        ]) {
          await expectLater(
            call(name, {'conversation_id': 'conv-1'}),
            throwsA(
              isA<ChildConversationRefusedException>().having(
                (e) => e.code,
                'kind',
                ChildConversationRefusedException.notChildKind,
              ),
            ),
            reason: name,
          );
        }
      },
    );

    test('need post on the space, and the caller\'s workspace', () async {
      readOnly.add('space-1');
      for (final name in [
        'conversation.stopChildRun',
        'conversation.closeChild',
      ]) {
        await expectLater(
          call(name, {'conversation_id': 'child-1'}),
          throwsA(isA<AuthException>()),
          reason: name,
        );
        await expectLater(
          call(name, {'conversation_id': 'conv-9'}),
          throwsA(isA<WorkspaceMismatchException>()),
          reason: name,
        );
      }
      expect(children.calls, isEmpty);
    });
  });
}

/// The person-facing half of the sub-agent service: records the call and
/// refuses a root, as `SubAgentService` does.
class _Children implements SubAgentPort {
  _Children(this.conversations);

  final DaoConversationRepository conversations;
  final List<String> calls = [];

  Future<Conversation> _child(String workspaceId, String id) async {
    final conversation = (await conversations.getById(
      workspaceId: workspaceId,
      conversationId: id,
    ))!;
    if (!conversation.isChild) {
      throw const ChildConversationRefusedException(
        'Only a child conversation is stopped or closed this way.',
        kind: ChildConversationRefusedException.notChildKind,
      );
    }
    return conversation;
  }

  @override
  Future<void> stopRunForPerson({
    required String workspaceId,
    required String conversationId,
    required String userId,
  }) async {
    await _child(workspaceId, conversationId);
    calls.add('stop $conversationId $userId');
  }

  @override
  Future<Conversation> closeChild({
    required String workspaceId,
    required String conversationId,
    required String userId,
  }) async {
    final child = await _child(workspaceId, conversationId);
    calls.add('close $conversationId $userId');
    return child.copyWith(subAgentState: SubAgentState.stopped);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}
