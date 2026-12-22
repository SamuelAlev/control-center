import 'dart:async';

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/autonomy_level.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_domain/features/skills/domain/entities/listed_skill.dart';
import 'package:cc_domain/features/skills/domain/value_objects/skill_ref.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:test/test.dart';

/// The clients of the run-settings surface over an in-process JSON-RPC host:
/// the model list (`runModels.list`), child conversations (their wire
/// fields, `conversation.stopChildRun`, `conversation.closeChild`), a
/// Plan-mode plan's decision ops, a pipeline run's cap, repository skills,
/// a space's checker and autonomy, the two workspace run-settings keys, and
/// the typed run refusals. Each test pins the op, the args and the wire
/// decoding.
void main() {
  late _Host host;
  late RemoteRpcClient client;

  setUp(() {
    final (server, clientChannel) = InProcessRpcChannel.pair();
    host = _Host(server);
    client = RemoteRpcClient(clientChannel)..start();
  });

  tearDown(() async => client.close());

  final opus = RunSettings(
    adapterId: 'claude-code',
    modelId: 'opus',
    effort: 'high',
  );

  group('RpcWorkspaceBudgetRepository', () {
    final wire = {
      'monthly_micros': 5000000,
      'soft_threshold_percent': 80,
      'hard_stop': true,
      'spent_micros': 1250000,
      'month_start': '2026-12-01T00:00:00.000Z',
      'blocked': false,
    };

    test('reads the budget of the workspace', () async {
      host.callResults['budget.getForWorkspace'] = {'budget': wire};
      final budget = await RpcWorkspaceBudgetRepository(
        client,
      ).get(workspaceId: 'ws-1');
      expect(host.lastCall('budget.getForWorkspace')!.args, {
        'workspace_id': 'ws-1',
      });
      expect(budget.limitMicros, 5000000);
      expect(budget.spentMicros, 1250000);
      expect(budget.spentPercent, 25);
      expect(budget.monthStart, DateTime.utc(2026, 12));
    });

    test('watches the budget', () async {
      host.snapshotFor('budget.watchForWorkspace', {'budget': wire});
      final budget = await RpcWorkspaceBudgetRepository(
        client,
      ).watch(workspaceId: 'ws-1').first;
      expect(host.lastSubscribe!.args, {'workspace_id': 'ws-1'});
      expect(budget.hardStop, isTrue);
    });

    test('sets a limit, and sends null to remove it', () async {
      host.callResults['budget.setForWorkspace'] = {
        'budget': {...wire, 'monthly_micros': null},
      };
      final repository = RpcWorkspaceBudgetRepository(client);
      await repository.set(
        workspaceId: 'ws-1',
        limitMicros: 9000000,
        hardStop: false,
      );
      expect(host.lastCall('budget.setForWorkspace')!.args, {
        'workspace_id': 'ws-1',
        'monthly_micros': 9000000,
        'hard_stop': false,
      });
      final cleared = await repository.set(
        workspaceId: 'ws-1',
        limitMicros: null,
      );
      final args = host.lastCall('budget.setForWorkspace')!.args;
      expect(args.containsKey('monthly_micros'), isTrue);
      expect(args['monthly_micros'], isNull);
      expect(args.containsKey('soft_threshold_percent'), isFalse);
      expect(cleared.hasLimit, isFalse);
    });
  });

  group('RpcRunModelsRepository', () {
    test('lists the models with their effort levels', () async {
      host.callResults['runModels.list'] = {
        'models': [
          {
            'adapter_id': 'claude-code',
            'adapter_name': 'Claude Code',
            'model_id': 'opus',
            'name': 'Opus',
            'effort_levels': [
              {'id': 'low', 'label': 'Low'},
              {'id': 'high', 'label': 'High'},
            ],
            'default_effort': 'high',
            'context_window': 200000,
          },
          {'adapter_id': 'builtin', 'model_id': 'gpt-5'},
        ],
        'failed_lanes': <Object>[],
      };
      final models = await RpcRunModelsRepository(
        client,
      ).list(workspaceId: 'ws-1');
      // An ordinary read takes the server's cached answer.
      expect(host.lastCall('runModels.list')!.args, {
        'workspace_id': 'ws-1',
        'refresh': false,
      });
      expect(models, hasLength(2));
      final first = models.first;
      expect(first.ref, 'claude-code/opus');
      expect(first.adapterName, 'Claude Code');
      expect(first.name, 'Opus');
      expect(first.effortLevels, const [
        ThinkingLevel(id: 'low', label: 'Low'),
        ThinkingLevel(id: 'high', label: 'High'),
      ]);
      expect(first.defaultEffort, 'high');
      expect(first.contextWindow, 200000);
      expect(first.matches(opus), isTrue);
      // A bare entry names itself after its ids and takes no effort.
      final bare = models.last;
      expect(bare.adapterName, 'builtin');
      expect(bare.name, 'gpt-5');
      expect(bare.effortLevels, isEmpty);
      expect(bare.defaultEffort, isNull);
      expect(bare.contextWindow, isNull);
    });

    test('drops an entry without ids and reads an unknown default as none', () {
      host.callResults['runModels.list'] = {
        'models': [
          {'adapter_id': 'claude-code'},
          'junk',
          {
            'adapter_id': 'codex',
            'model_id': 'gpt-5-codex',
            'effort_levels': [
              {'id': 'medium'},
              {'id': ''},
            ],
            'default_effort': 'max',
            'context_window': 0,
          },
        ],
        'failed_lanes': <Object>[],
      };
      expect(
        RpcRunModelsRepository(client).list(workspaceId: 'ws-1'),
        completion(
          isA<List<RunModelOption>>()
              .having((m) => m.single.ref, 'ref', 'codex/gpt-5-codex')
              .having((m) => m.single.effortLevels, 'levels', const [
                ThinkingLevel(id: 'medium', label: 'medium'),
              ])
              .having((m) => m.single.defaultEffort, 'default', isNull)
              .having((m) => m.single.contextWindow, 'window', isNull),
        ),
      );
    });

    test('an answer without either list is malformed', () async {
      // Nothing answered at all.
      await expectLater(
        RpcRunModelsRepository(client).list(workspaceId: 'ws-1'),
        throwsFormatException,
      );
      host.callResults['runModels.list'] = {'models': <Object>[]};
      await expectLater(
        RpcRunModelsRepository(client).list(workspaceId: 'ws-1'),
        throwsFormatException,
      );
      host.callResults['runModels.list'] = {'failed_lanes': <Object>[]};
      await expectLater(
        RpcRunModelsRepository(client).list(workspaceId: 'ws-1'),
        throwsFormatException,
      );
    });

    test('a refresh asks the server to read the lanes anew', () async {
      host.callResults['runModels.list'] = {
        'models': <Object>[],
        'failed_lanes': <Object>[],
      };
      await RpcRunModelsRepository(
        client,
      ).listing(workspaceId: 'ws-1', refresh: true);
      expect(host.lastCall('runModels.list')!.args, {
        'workspace_id': 'ws-1',
        'refresh': true,
      });
    });

    test('a fresh read is asked for one workspace and kept until a read '
        'goes through', () async {
      final repository = RpcRunModelsRepository(client);
      final fresh = RunModelsFreshReads();
      bool? sent() => host.lastCall('runModels.list')!.args['refresh'] as bool?;
      host.callResults['runModels.list'] = {
        'models': <Object>[],
        'failed_lanes': <Object>[],
      };
      await fresh.read(repository, 'ws-1');
      expect(sent(), isFalse);
      fresh.ask('ws-1');
      // The read fails: the request stays for the next one.
      host.errors['runModels.list'] = {'code': -32000, 'message': 'down'};
      await expectLater(fresh.read(repository, 'ws-1'), throwsA(anything));
      expect(sent(), isTrue);
      host.errors.remove('runModels.list');
      await fresh.read(repository, 'ws-1');
      expect(sent(), isTrue);
      await fresh.read(repository, 'ws-1');
      expect(sent(), isFalse);
      // Another workspace was not asked: its read takes the cached answer.
      await fresh.read(repository, 'ws-2');
      expect(sent(), isFalse);
    });

    test('one press forces one read: the other workspaces wait for it and '
        'take the caches it refreshed', () async {
      final repository = RpcRunModelsRepository(client);
      final fresh = RunModelsFreshReads();
      final release = Completer<void>();
      host.callResults['runModels.list'] = {
        'models': <Object>[],
        'failed_lanes': <Object>[],
      };
      host.holds['runModels.list'] = release.future;
      fresh.ask('ws-1');
      // Every listing is read again at once, in no set order: here the
      // workspaces not asked start first.
      final others = [
        fresh.read(repository, 'ws-2'),
        fresh.read(repository, 'ws-3'),
      ];
      final active = fresh.read(repository, 'ws-1');
      await pumpEventQueue();
      expect(
        host.calls.where((c) => c.op == 'runModels.list').map((c) => c.args),
        [
          {'workspace_id': 'ws-1', 'refresh': true},
        ],
        reason: 'only the asked workspace reads, and the others wait for it',
      );
      host.holds.remove('runModels.list')?.ignore();
      release.complete();
      await active;
      await Future.wait(others);
      expect(
        host.calls.where((c) => c.op == 'runModels.list').map((c) => c.args),
        [
          {'workspace_id': 'ws-1', 'refresh': true},
          {'workspace_id': 'ws-2', 'refresh': false},
          {'workspace_id': 'ws-3', 'refresh': false},
        ],
      );
    });

    test('reads the lanes whose list failed', () async {
      host.callResults['runModels.list'] = {
        'models': [
          {'adapter_id': 'builtin', 'model_id': 'gpt-5'},
        ],
        'failed_lanes': [
          {'adapter_id': 'claude-code', 'adapter_name': 'Claude Code'},
          {'adapter_name': 'no id'},
          'junk',
        ],
      };
      final listing = await RpcRunModelsRepository(
        client,
      ).listing(workspaceId: 'ws-1', refresh: false);
      expect(listing.models.single.ref, 'builtin/gpt-5');
      expect(listing.failedLanes, {'claude-code': 'Claude Code'});
      // A partial list is still a list.
      expect(modelsOf(listing), hasLength(1));
    });

    test('an empty list is "none can run" only when no lane failed', () async {
      host.callResults['runModels.list'] = {
        'models': <Object>[],
        'failed_lanes': [
          {'adapter_id': 'builtin'},
        ],
      };
      await expectLater(
        RpcRunModelsRepository(client).list(workspaceId: 'ws-1'),
        throwsA(
          isA<RunModelListFailedException>().having(
            (e) => e.failedLanes,
            'failed lanes',
            {'builtin'},
          ),
        ),
      );
      host.callResults['runModels.list'] = {
        'models': <Object>[],
        'failed_lanes': <Object>[],
      };
      expect(
        await RpcRunModelsRepository(client).list(workspaceId: 'ws-1'),
        isEmpty,
      );
    });
  });

  group('child conversations', () {
    Map<String, dynamic> conversation(
      String id, {
      String? parent,
      int depth = 0,
      String? state,
      String? task,
      String createdAt = '2026-12-01T10:00:00.000Z',
    }) => {
      'id': id,
      'workspace_id': 'ws-1',
      'space_id': 'sp-1',
      'title': 'Title of $id',
      'status': 'active',
      'mode': 'chat',
      'created_at': createdAt,
      'updated_at': createdAt,
      'parent_conversation_id': ?parent,
      'spawn_depth': depth,
      'sub_agent_state': ?state,
      'task': ?task,
      'read_only': parent != null,
    };

    test(
      'the space watch carries children with their parent, state and task',
      () async {
        host.snapshotFor('conversation.watchForSpace', {
          'conversations': [
            conversation('root'),
            conversation(
              'child',
              parent: 'root',
              depth: 1,
              state: 'running',
              task: 'Audit the auth module',
            ),
            // A child without a task is unreadable: dropped.
            conversation('broken', parent: 'root', depth: 1, state: 'idle'),
          ],
        });
        final list = await RpcConversationRepository(
          client,
        ).watchForSpace(workspaceId: 'ws-1', spaceId: 'sp-1').first;
        expect(list.map((c) => c.id), ['root', 'child']);
        final root = list.first;
        expect(root.isChild, isFalse);
        expect(root.subAgentState, isNull);
        final child = list.last;
        expect(child.isChild, isTrue);
        expect(child.parentConversationId, 'root');
        expect(child.spawnDepth, 1);
        expect(child.subAgentState, SubAgentState.running);
        expect(child.task, 'Audit the auth module');
        expect(child.readOnly, isTrue);
      },
    );

    test('list sends roots_only only when asked', () async {
      host.callResults['conversation.list'] = {
        'conversations': [conversation('root')],
      };
      final repo = RpcConversationRepository(client);
      await repo.listForSpace(workspaceId: 'ws-1', spaceId: 'sp-1');
      expect(host.lastCall('conversation.list')!.args, {
        'workspace_id': 'ws-1',
        'space_id': 'sp-1',
      });
      await repo.listForSpace(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        rootsOnly: true,
      );
      expect(host.lastCall('conversation.list')!.args['roots_only'], isTrue);
    });

    test(
      'children and the tree read from the space list, oldest first',
      () async {
        host.callResults['conversation.getById'] = {
          'conversation': conversation('root'),
        };
        host.callResults['conversation.list'] = {
          'conversations': [
            conversation('root'),
            conversation(
              'late',
              parent: 'root',
              depth: 1,
              state: 'idle',
              task: 't',
              createdAt: '2026-12-01T12:00:00.000Z',
            ),
            conversation(
              'early',
              parent: 'root',
              depth: 1,
              state: 'stopped',
              task: 't',
              createdAt: '2026-12-01T11:00:00.000Z',
            ),
            conversation(
              'grandchild',
              parent: 'early',
              depth: 2,
              state: 'queued',
              task: 't',
              createdAt: '2026-12-01T11:30:00.000Z',
            ),
            conversation('other-root'),
          ],
        };
        final repo = RpcConversationRepository(client);
        final children = await repo.childrenOf(
          workspaceId: 'ws-1',
          parentConversationId: 'root',
        );
        expect(children.map((c) => c.id), ['early', 'late']);
        final tree = await repo.treeOf(
          workspaceId: 'ws-1',
          rootConversationId: 'root',
        );
        expect(tree.map((c) => c.id), ['root', 'early', 'grandchild', 'late']);
      },
    );

    test('the server alone writes a child or its state', () {
      final repo = RpcConversationRepository(client);
      expect(
        () => repo.setSubAgentState(
          workspaceId: 'ws-1',
          conversationId: 'c',
          from: {SubAgentState.running},
          to: SubAgentState.idle,
        ),
        throwsUnsupportedError,
      );
      expect(
        () => repo.archiveTree(workspaceId: 'ws-1', rootConversationId: 'r'),
        throwsUnsupportedError,
      );
    });

    test('stop and close name the child', () async {
      final actions = RpcChildConversationActions(client);
      await actions.stopRun(workspaceId: 'ws-1', conversationId: 'child');
      expect(host.lastCall('conversation.stopChildRun')!.args, {
        'workspace_id': 'ws-1',
        'conversation_id': 'child',
      });
      await actions.close(workspaceId: 'ws-1', conversationId: 'child');
      expect(host.lastCall('conversation.closeChild')!.args, {
        'workspace_id': 'ws-1',
        'conversation_id': 'child',
      });
    });

    test('closing a root is a typed child refusal', () async {
      host.errors['conversation.closeChild'] = {
        'code': RpcErrorCodes.validation,
        'message': 'Not a child conversation.',
        'data': {'kind': 'conversation_not_child'},
      };
      await expectLater(
        RpcChildConversationActions(
          client,
        ).close(workspaceId: 'ws-1', conversationId: 'root'),
        throwsA(
          isA<ChildConversationRefusedException>().having(
            (e) => e.code,
            'code',
            'conversation_not_child',
          ),
        ),
      );
    });
  });

  group('RpcPlanRepository', () {
    const planWire = {
      'id': 'plan-1',
      'workspace_id': 'ws-1',
      'conversation_id': 'conv-1',
      'plan_json': '{"goal":"Ship the fix","graph":{"nodes":[]}}',
      'status': 'proposed',
      'revision': 2,
      'created_at': '2026-12-01T10:00:00.000Z',
      'updated_at': '2026-12-01T10:05:00.000Z',
    };

    test('watches one plan of a conversation', () async {
      host.snapshotFor('messaging.planById', {'plan': planWire});
      final plan = await RpcPlanRepository(client)
          .watchById(
            workspaceId: 'ws-1',
            conversationId: 'conv-1',
            planId: 'plan-1',
          )
          .first;
      expect(host.lastSubscribe!.query, 'messaging.planById');
      expect(host.lastSubscribe!.args, {
        'workspace_id': 'ws-1',
        'conversation_id': 'conv-1',
        'plan_id': 'plan-1',
      });
      expect(plan!.goal, 'Ship the fix');
      expect(plan.status, PlanDocumentStatus.proposed);
      expect(plan.revision, 2);
    });

    test('a plan that is gone reads as null', () async {
      host.snapshotFor('messaging.planById', {'plan': null});
      expect(
        await RpcPlanRepository(client)
            .watchById(workspaceId: 'ws-1', conversationId: 'c', planId: 'p')
            .first,
        isNull,
      );
    });

    test('approve returns the run; reject sends the trimmed reason', () async {
      host.callResults['messaging.approvePlan'] = {'run_id': 'run-9'};
      final repo = RpcPlanRepository(client);
      expect(
        await repo.approve(
          workspaceId: 'ws-1',
          conversationId: 'conv-1',
          planId: 'plan-1',
        ),
        'run-9',
      );
      expect(host.lastCall('messaging.approvePlan')!.args, {
        'workspace_id': 'ws-1',
        'conversation_id': 'conv-1',
        'plan_id': 'plan-1',
      });
      await repo.reject(
        workspaceId: 'ws-1',
        conversationId: 'conv-1',
        planId: 'plan-1',
        reason: '  Too broad  ',
      );
      expect(host.lastCall('messaging.rejectPlan')!.args, {
        'workspace_id': 'ws-1',
        'conversation_id': 'conv-1',
        'plan_id': 'plan-1',
        'reason': 'Too broad',
      });
      await repo.reject(
        workspaceId: 'ws-1',
        conversationId: 'conv-1',
        planId: 'plan-1',
        reason: ' ',
      );
      expect(
        host.lastCall('messaging.rejectPlan')!.args.containsKey('reason'),
        isFalse,
      );
    });
  });

  group('RpcRepoSkillsRepository', () {
    test('reads the flat and the scoped shape and drops a bad ref', () async {
      host.callResults['skills.repoSkillsForWorkspace'] = {
        'skills': [
          {
            'ref': 'repo:r1:lint',
            'name': 'Lint',
            'description': 'Runs the linters',
            'repo_id': 'r1',
            'repo_name': 'acme/app',
          },
          ListedSkill(
            ref: SkillRef.repo('r2', 'release'),
            name: 'Release',
            description: '',
            scope: RepositorySkillScope(repoId: 'r2', repoName: 'acme/api'),
          ).toJson(),
          {'ref': 'not a ref', 'name': 'x'},
        ],
      };
      final skills = await RpcRepoSkillsRepository(
        client,
      ).repoSkillsForWorkspace('ws-1');
      expect(host.lastCall('skills.repoSkillsForWorkspace')!.args, {
        'workspace_id': 'ws-1',
      });
      expect(skills, hasLength(2));
      expect(skills.first.ref.toString(), 'repo:r1:lint');
      expect(skills.first.name, 'Lint');
      expect(skills.first.description, 'Runs the linters');
      expect(
        skills.first.scope,
        RepositorySkillScope(repoId: 'r1', repoName: 'acme/app'),
      );
      expect(skills.last.name, 'Release');
      expect(
        skills.last.scope,
        RepositorySkillScope(repoId: 'r2', repoName: 'acme/api'),
      );
    });
  });

  group('RpcSpaceCheckerRepository', () {
    test('reads the checker of a space', () async {
      host.callResults['checker.get'] = {'run_settings': opus.toJson()};
      final repo = RpcSpaceCheckerRepository(client);
      expect(await repo.checkerOf('ws-1', 'sp-1'), opus);
      expect(host.lastCall('checker.get')!.args, {
        'workspace_id': 'ws-1',
        'space_id': 'sp-1',
      });
      host.callResults['checker.get'] = {'run_settings': null};
      expect(await repo.checkerOf('ws-1', 'sp-1'), isNull);
    });

    test('sets the checker, and clears it with an explicit null', () async {
      final repo = RpcSpaceCheckerRepository(client);
      await repo.setChecker('ws-1', 'sp-1', opus);
      expect(host.lastCall('checker.setForSpace')!.args, {
        'workspace_id': 'ws-1',
        'space_id': 'sp-1',
        'run_settings': opus.toJson(),
      });
      await repo.clearChecker('ws-1', 'sp-1');
      final cleared = host.lastCall('checker.setForSpace')!.args;
      expect(cleared.containsKey('run_settings'), isTrue);
      expect(cleared['run_settings'], isNull);
    });
  });

  group('RpcSpaceAutonomyRepository', () {
    test('watches the level; unset and unknown read as null', () async {
      final repo = RpcSpaceAutonomyRepository(client);
      host.snapshotFor('autonomy.watchForSpace', {
        'level': AutonomyLevel.actWithApproval.wire,
      });
      expect(
        await repo.watch(workspaceId: 'ws-1', spaceId: 'sp-1').first,
        AutonomyLevel.actWithApproval,
      );
      expect(host.lastSubscribe!.args, {
        'workspace_id': 'ws-1',
        'space_id': 'sp-1',
      });
      host.snapshotFor('autonomy.watchForSpace', {'level': null});
      expect(
        await repo.watch(workspaceId: 'ws-1', spaceId: 'sp-1').first,
        isNull,
      );
      host.snapshotFor('autonomy.watchForSpace', {'level': 7});
      expect(
        await repo.watch(workspaceId: 'ws-1', spaceId: 'sp-1').first,
        isNull,
      );
    });

    test('sets the level, and clears it with an explicit null', () async {
      final repo = RpcSpaceAutonomyRepository(client);
      await repo.set(
        workspaceId: 'ws-1',
        spaceId: 'sp-1',
        level: AutonomyLevel.actWithApproval,
      );
      expect(host.lastCall('autonomy.setForSpace')!.args, {
        'workspace_id': 'ws-1',
        'space_id': 'sp-1',
        'level': AutonomyLevel.actWithApproval.wire,
      });
      await repo.set(workspaceId: 'ws-1', spaceId: 'sp-1', level: null);
      final cleared = host.lastCall('autonomy.setForSpace')!.args;
      expect(cleared.containsKey('level'), isTrue);
      expect(cleared['level'], isNull);
    });
  });

  group('WorkspaceRunSettingsAccess', () {
    test('reads, writes and clears the workspace default', () async {
      final settings = _MemorySettings();
      expect(await settings.defaultRunSettings('ws-1'), isNull);
      await settings.setDefaultRunSettings('ws-1', opus);
      expect(
        settings.values[('ws-1', defaultRunSettingsSettingKey)],
        encodeRunSettingsSetting(opus),
      );
      expect(await settings.defaultRunSettings('ws-1'), opus);
      expect(await settings.smallTaskRunSettings('ws-1'), isNull);
      await settings.setDefaultRunSettings('ws-1', null);
      expect(
        settings.values.containsKey(('ws-1', defaultRunSettingsSettingKey)),
        isFalse,
      );
    });

    test(
      'the small-task key is its own and an unreadable value is null',
      () async {
        final settings = _MemorySettings();
        final haiku = RunSettings(adapterId: 'claude-code', modelId: 'haiku');
        await settings.setSmallTaskRunSettings('ws-1', haiku);
        expect(await settings.smallTaskRunSettings('ws-1'), haiku);
        expect(await settings.defaultRunSettings('ws-1'), isNull);
        await settings.set(
          'ws-1',
          defaultRunSettingsSettingKey,
          '{"adapter_id"',
        );
        expect(await settings.defaultRunSettings('ws-1'), isNull);
      },
    );

    test('the watch follows its own key only, without repeats', () async {
      final settings = _MemorySettings();
      final seen = <RunSettings?>[];
      final sub = settings.watchDefaultRunSettings('ws-1').listen(seen.add);
      await pumpEventQueue();
      await settings.setDefaultRunSettings('ws-1', opus);
      await pumpEventQueue();
      // Another key changing emits the same default again: dropped.
      await settings.setSmallTaskRunSettings('ws-1', opus);
      await pumpEventQueue();
      await settings.setDefaultRunSettings('ws-1', null);
      await pumpEventQueue();
      await sub.cancel();
      expect(seen, [null, opus, null]);
    });
  });

  group('runRefusalOf', () {
    test('run_settings_missing is RunSettingsMissingException', () {
      expect(
        runRefusalOf(
          RemoteRpcException(RpcErrorCodes.validation, 'Pick a model', {
            'kind': 'run_settings_missing',
          }),
        ),
        isA<RunSettingsMissingException>(),
      );
    });

    test('only an unavailable workspace default refuses the default', () {
      RemoteRpcException refusal(Map<String, Object?> data) =>
          RemoteRpcException(RpcErrorCodes.validation, 'refused', data);
      expect(
        refusesWorkspaceDefaultRunSettings(
          refusal({
            'kind': 'run_settings_unavailable',
            'source': 'workspace_default',
          }),
        ),
        isTrue,
      );
      for (final data in [
        {'kind': 'run_settings_unavailable', 'source': 'conversation'},
        {'kind': 'run_settings_unavailable'},
        {'kind': 'run_settings_missing', 'source': 'workspace_default'},
      ]) {
        expect(refusesWorkspaceDefaultRunSettings(refusal(data)), isFalse);
      }
      expect(refusesWorkspaceDefaultRunSettings(StateError('x')), isFalse);
    });

    test('every bus kind is AgentBusRefusedException, whatever the code', () {
      expect(agentBusRefusalKinds, hasLength(17));
      expect(
        agentBusRefusalKinds,
        containsAll(<String>[
          'agent_title_taken',
          'agent_title_invalid',
          'agent_unknown_title',
          'agent_child_closed',
          'agent_spawn_failed',
        ]),
      );
      for (final kind in agentBusRefusalKinds) {
        final refusal = runRefusalOf(
          RemoteRpcException(RpcErrorCodes.rateLimited, 'words for $kind', {
            'kind': kind,
          }),
        );
        expect(
          refusal,
          isA<AgentBusRefusedException>()
              .having((e) => e.code, 'code', kind)
              .having((e) => e.message, 'message', 'words for $kind'),
        );
      }
    });

    test('child rules are ChildConversationRefusedException', () {
      expect(childConversationRefusalKinds, {
        'conversation_not_child',
        'conversation_child_mode',
        'conversation_child_target',
        'conversation_child_archive',
        'conversation_child_fork',
      });
      for (final kind in childConversationRefusalKinds) {
        expect(
          runRefusalOf(
            RemoteRpcException(RpcErrorCodes.validation, 'no', {'kind': kind}),
          ),
          isA<ChildConversationRefusedException>().having(
            (e) => e.code,
            'code',
            kind,
          ),
        );
      }
    });

    test('cap kinds carry the stored cap', () {
      expect(pipelineCapRefusalKinds, {
        'pipeline_run_not_yours',
        'pipeline_cap_invalid',
        'pipeline_cap_changed',
      });
      expect(
        runRefusalOf(
          RemoteRpcException(RpcErrorCodes.conflict, 'Raised meanwhile', {
            'kind': 'pipeline_cap_changed',
            'max_cost_micros': 9000000,
          }),
        ),
        isA<PipelineCapRefusedException>()
            .having((e) => e.code, 'code', 'pipeline_cap_changed')
            .having((e) => e.currentMicros, 'currentMicros', 9000000),
      );
      expect(
        runRefusalOf(
          RemoteRpcException(RpcErrorCodes.unauthorized, 'Not yours', {
            'kind': 'pipeline_run_not_yours',
          }),
        ),
        isA<PipelineCapRefusedException>().having(
          (e) => e.currentMicros,
          'currentMicros',
          isNull,
        ),
      );
    });

    test('ticket kinds carry the existing conversation when given', () {
      expect(ticketAiStartRefusalKinds, {
        'ticket_already_started',
        'ticket_closed',
        'ticket_space_missing',
      });
      expect(
        runRefusalOf(
          RemoteRpcException(RpcErrorCodes.conflict, 'Already started', {
            'kind': 'ticket_already_started',
            'conversation_id': 'conv-0',
          }),
        ),
        isA<TicketAiStartRefusedException>().having(
          (e) => e.conversationId,
          'conversationId',
          'conv-0',
        ),
      );
      expect(
        runRefusalOf(
          RemoteRpcException(RpcErrorCodes.validation, 'Closed', {
            'kind': 'ticket_closed',
            'conversation_id': '',
          }),
        ),
        isA<TicketAiStartRefusedException>()
            .having((e) => e.code, 'code', 'ticket_closed')
            .having((e) => e.conversationId, 'conversationId', isNull),
      );
    });

    test('a typed refusal passes through; anything else is not one', () {
      const missing = RunSettingsMissingException();
      expect(runRefusalOf(missing), same(missing));
      expect(runRefusalOf(const ValidationException('x')), isNull);
      expect(runRefusalOf(StateError('x')), isNull);
      expect(
        runRefusalOf(RemoteRpcException(RpcErrorCodes.validation, 'x')),
        isNull,
      );
      expect(
        runRefusalOf(
          RemoteRpcException(RpcErrorCodes.validation, 'x', {
            'kind': 'space_read_only',
          }),
        ),
        isNull,
      );
      expect(
        runRefusalOf(
          RemoteRpcException(RpcErrorCodes.validation, 'x', 'agent_stopped'),
        ),
        isNull,
      );
    });

    test('review feedback and conflict fixing type the refusal', () async {
      const missing = {
        'code': RpcErrorCodes.validation,
        'message': 'Pick a model',
        'data': {'kind': 'run_settings_missing'},
      };
      host.errors['dispatch.reviewFeedbackAgent'] = missing;
      host.errors['pr_review.fixMergeConflicts'] = missing;
      await expectLater(
        RemoteReviewDispatch(client).dispatch(prompt: 'fix', spaceId: 'sp-1'),
        throwsA(isA<RunSettingsMissingException>()),
      );
      await expectLater(
        RemoteReviewStudioRepository(client).fixMergeConflicts(
          workspaceId: 'ws-1',
          owner: 'acme',
          repo: 'app',
          prNumber: 7,
        ),
        throwsA(isA<RunSettingsMissingException>()),
      );
    });

    test('callForRun returns the data and rethrows an untyped error', () async {
      host.callResults['dispatch.refinePlan'] = {'ok': true};
      expect(await client.callForRun('dispatch.refinePlan', const {}), {
        'ok': true,
      });
      host.errors['dispatch.refinePlan'] = {
        'code': RpcErrorCodes.unauthorized,
        'message': 'no',
      };
      await expectLater(
        client.callForRun('dispatch.refinePlan', const {}),
        throwsA(isA<RemoteRpcException>()),
      );
    });
  });
}

/// An in-memory [WorkspaceSettingsRepository].
class _MemorySettings extends WorkspaceSettingsRepository {
  final Map<(String, String), String> values = {};
  final _changes = StreamController<String>.broadcast();

  Map<String, String> _of(String workspaceId) => {
    for (final MapEntry(key: (ws, key), :value) in values.entries)
      if (ws == workspaceId) key: value,
  };

  @override
  Future<String?> get(String workspaceId, String key) async =>
      values[(workspaceId, key)];

  @override
  Future<Map<String, String>> getAll(String workspaceId) async =>
      _of(workspaceId);

  @override
  Stream<Map<String, String>> watchAll(String workspaceId) {
    StreamSubscription<String>? changes;
    late final StreamController<Map<String, String>> out;
    out = StreamController(
      onListen: () {
        out.add(_of(workspaceId));
        changes = _changes.stream
            .where((ws) => ws == workspaceId)
            .listen((_) => out.add(_of(workspaceId)));
      },
      onCancel: () async {
        await changes?.cancel();
        await out.close();
      },
    );
    return out.stream;
  }

  @override
  Future<void> set(String workspaceId, String key, String? value) async {
    if (value == null) {
      values.remove((workspaceId, key));
    } else {
      values[(workspaceId, key)] = value;
    }
    _changes.add(workspaceId);
  }
}

/// Records a `repo/call` invocation.
class _Call {
  const _Call({required this.op, required this.args});
  final String op;
  final Map<String, dynamic> args;
}

/// Records a `subscribe`.
class _Sub {
  const _Sub({required this.query, required this.args});
  final String query;
  final Map<String, dynamic> args;
}

/// A host stub: answers calls from [callResults] (or [errors]) and pushes
/// the snapshot of [snapshotFor] on subscribe.
class _Host {
  _Host(this.space) {
    space.incoming.listen(_onFrame);
  }

  final RemoteRpcChannelPort space;
  final List<_Call> calls = [];
  final List<_Sub> subs = [];
  final Map<String, Map<String, dynamic>> callResults = {};
  final Map<String, Map<String, dynamic>> errors = {};

  /// Ops whose answer waits until the future completes.
  final Map<String, Future<void>> holds = {};
  final Map<String, Map<String, dynamic>> _snapshots = {};

  _Call? lastCall(String op) => calls.lastWhere(
    (c) => c.op == op,
    orElse: () => _Call(op: op, args: {}),
  );

  _Sub? get lastSubscribe => subs.isEmpty ? null : subs.last;

  void snapshotFor(String query, Map<String, dynamic> data) =>
      _snapshots[query] = data;

  void _onFrame(Map<String, dynamic> frame) {
    final id = frame['id'];
    final method = frame['method'] as String?;
    final params = (frame['params'] as Map?)?.cast<String, dynamic>() ?? {};
    switch (method) {
      case 'initialize':
        _reply(id, {'capabilities': <String, dynamic>{}});
      case RpcMethods.subscribe:
        final query = params['query'] as String;
        final args = (params['args'] as Map?)?.cast<String, dynamic>() ?? {};
        subs.add(_Sub(query: query, args: args));
        _reply(id, {'subscriptionId': 's${subs.length}', 'rev': 0});
        final snapshot = _snapshots[query];
        if (snapshot != null) {
          space.send({
            'jsonrpc': '2.0',
            'method': RpcMethods.subSnapshot,
            'params': {
              'subscriptionId': 's${subs.length}',
              'rev': 1,
              'full': true,
              'data': snapshot,
            },
          });
        }
      case RpcMethods.unsubscribe:
        _reply(id, {'ok': true});
      case RpcMethods.repoCall:
        final op = params['op'] as String;
        final args = (params['args'] as Map?)?.cast<String, dynamic>() ?? {};
        calls.add(_Call(op: op, args: args));
        final hold = holds[op];
        if (hold != null) {
          hold.then((_) => _answer(id, op));
          return;
        }
        _answer(id, op);
      default:
        _reply(id, const <String, dynamic>{});
    }
  }

  void _answer(dynamic id, String op) {
    final error = errors[op];
    if (error != null) {
      space.send({'jsonrpc': '2.0', 'id': id, 'error': error});
      return;
    }
    _reply(id, {
      'op': op,
      'data': callResults[op] ?? const <String, dynamic>{},
    });
  }

  void _reply(dynamic id, Map<String, dynamic> result) =>
      space.send({'jsonrpc': '2.0', 'id': id, 'result': result});
}
