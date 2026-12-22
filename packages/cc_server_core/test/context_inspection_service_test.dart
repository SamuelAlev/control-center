import 'dart:io';

import 'package:cc_domain/cc_domain.dart' show RepoOpKind;
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/ports/mode_resolver.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/code_mode/domain/value_objects/code_mode.dart';
import 'package:cc_domain/features/code_mode/domain/value_objects/code_mode_limits.dart';
import 'package:cc_domain/features/dispatch/domain/context/context_inspection.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/build_conversation_context_use_case.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart';
import 'package:cc_domain/features/memory/domain/ports/space_memory_port.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/testing/fake_workspace_repository.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_host/cc_host.dart' show RepoOpContext, SessionCapability;
import 'package:cc_server_core/src/context/context_inspection_service.dart';
import 'package:cc_server_core/src/context/context_rpc_ops.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

void main() {
  late Directory tmp;
  late RunActor actor;
  late _FakeSpaces spaces;
  late _FakeConversations conversations;
  late _FakeFilesystem filesystem;
  late McpToolRegistry mcpRegistry;

  const workspaceId = 'ws-1';
  const spaceId = 'space-1';
  const conversationId = 'conversation-1';
  const role = RunRole.agent;

  RunActor buildActor({
    String adapterId = 'cc-harness',
    String modelId = 'anthropic/claude-x',
  }) => RunActor(
    workspaceId: workspaceId,
    conversationId: conversationId,
    role: role,
    settings: RunSettings(adapterId: adapterId, modelId: modelId),
    instructions: 'Be thorough.',
    skills: const ['review'],
  );

  /// The actor a run of the conversation would be: [actor] for its agent
  /// in [workspaceId]; a checker has no actor there.
  Future<RunActor> actorOf(String ws, String conv, RunRole r) async {
    if (ws != workspaceId || r != role) {
      throw ArgumentError('no ${r.wire} in $conv');
    }
    return actor;
  }

  ContextInspectionService buildService({
    BuildConversationContextUseCase? history,
    int? Function(String qualifiedModel)? modelWindowOf,
    Future<int?> Function(String? modelId)? claudeCodeWindowOf,
    CodeRunnerAvailability scripts = const CodeRunnerAvailability.unavailable(
      'not under test',
    ),
    SpaceMemoryPromptPort? spaceMemory,
  }) => ContextInspectionService(
    actors: actorOf,
    conversationRepository: conversations,
    messagingRepository: spaces,
    modeResolver: _FakeModeResolver(),
    filesystem: filesystem,
    mcpRegistry: mcpRegistry,
    mcpServers: (_) async => McpServerGrant.none,
    fileSearch: _FakeFileSearch(),
    codeRunnerAvailability: () => scripts,
    codeModeLimits: (_) async => CodeModeLimits.defaults,
    spaceMemory: spaceMemory ?? _SpaceMemory(null),
    conversationContextUseCase: history,
    modelWindowOf: modelWindowOf,
    claudeCodeWindowOf: claudeCodeWindowOf,
  );

  setUp(() async {
    tmp = await Directory.systemTemp.createTemp('context_inspection_test');
    actor = buildActor();
    spaces = _FakeSpaces()..seed(workspaceId, spaceId);
    conversations = _FakeConversations()
      ..seed(workspaceId, spaceId, conversationId);
    filesystem = _FakeFilesystem(tmp.path);
    mcpRegistry = McpToolRegistry([_FakeMcpTool('recall_facts')]);

    // The run's overlay in the space: an AGENTS.md plus one linked skill,
    // exactly where a real dispatch reads them.
    final overlay = Directory(
      p.join(tmp.path, 'conversations', spaceId, 'agents', conversationId),
    );
    await overlay.create(recursive: true);
    await File(
      p.join(overlay.path, 'AGENTS.md'),
    ).writeAsString('# House rules\n\nAlways test.');
    final skillDir = Directory(
      p.join(overlay.path, '.agents', 'skills', 'review'),
    );
    await skillDir.create(recursive: true);
    await File(p.join(skillDir.path, 'SKILL.md')).writeAsString(
      '---\nname: review\ndescription: Reviews code\n---\n\nDo a careful review.\n',
    );
  });

  tearDown(() async {
    await tmp.delete(recursive: true);
  });

  test(
    'the space memory is the section a run for the inspector gets',
    () async {
      final memory = _SpaceMemory('Release on Fridays.');
      final inspection = await buildService(spaceMemory: memory).inspect(
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
        runRole: role,
        actingUserId: 'u-7',
        includeContent: true,
      );

      expect(memory.askedFor, ['u-7']);
      final texts = [
        for (final segment in inspection.segments)
          for (final part in segment.parts) part.content ?? '',
      ];
      expect(texts.where((t) => t.contains('Release on Fridays.')), isNotEmpty);
    },
  );

  test(
    'segments arrive in declaration order with per-part attribution',
    () async {
      final inspection = await buildService().inspect(
        actingUserId: 'u-1',
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
        runRole: role,
        includeContent: true,
      );

      expect(inspection.workspaceId, workspaceId);
      expect(inspection.runRole, role);
      expect(inspection.modelId, 'anthropic/claude-x');
      expect(inspection.mode, 'chat');
      expect(inspection.hasContent, isTrue);
      expect(inspection.windowTokens, greaterThan(0));
      expect(
        inspection.workingDirectory,
        endsWith(p.join('agents', conversationId)),
      );

      // Order is the load-bearing contract the stacked bar renders.
      final kinds = [for (final s in inspection.segments) s.kind];
      final order = [
        for (final k in ContextSegmentKind.values)
          if (kinds.contains(k)) k,
      ];
      expect(kinds, order);

      // No conversation segment: the client composes it from live messages.
      expect(kinds, isNot(contains(ContextSegmentKind.conversation)));

      // Segment totals are the sums of their parts.
      for (final segment in inspection.segments) {
        expect(
          segment.tokens,
          segment.parts.fold<int>(0, (sum, part) => sum + part.tokens),
          reason: segment.kind.name,
        );
      }

      // Rules carry the AGENTS.md content verbatim, one part per file.
      final rules = inspection.segmentFor(ContextSegmentKind.rules)!;
      final agentsMd = rules.parts.where((p) => p.title == 'AGENTS.md');
      expect(agentsMd, hasLength(1));
      expect(agentsMd.single.content, contains('Always test.'));
      // …plus the run's own instructions.
      expect(rules.parts.map((p) => p.title), contains('Instructions'));

      // Skills: the scanned skill is its own part; with content, the SKILL.md
      // body is drill-in-able while the count stays the index line's.
      final skills = inspection.segmentFor(ContextSegmentKind.skills)!;
      final review = skills.parts.where((p) => p.title == 'review');
      expect(review, hasLength(1));
      expect(review.single.content, contains('Do a careful review.'));

      // Tool definitions: the resident built-ins land in toolDefinitions.
      final builtins = inspection.segmentFor(
        ContextSegmentKind.toolDefinitions,
      )!;
      final builtinNames = [for (final p in builtins.parts) p.title];
      expect(builtinNames, containsAll(['read', 'write', 'bash']));

      // A bridged MCP tool outside the resident set is reported as DEFERRED, not
      // as absent — it is callable, it just carries no schema until first use.
      // Reporting it under `mcpTools` would claim a per-request cost no request
      // pays, which is the exact lie this service exists to prevent.
      final deferred = inspection.segmentFor(ContextSegmentKind.deferredTools)!;
      final deferredPart = deferred.parts.singleWhere(
        (p) => p.title == 'recall_facts',
      );
      expect(deferredPart.subtitle, contains('withheld'));
      expect(
        inspection.segmentFor(ContextSegmentKind.mcpTools),
        isNull,
        reason: 'nothing bridged is resident in this fixture',
      );

      // The run scope names where the run works: its conversation.
      final scope = inspection
          .segmentFor(ContextSegmentKind.systemPrompt)!
          .parts
          .singleWhere((p) => p.title == 'Run scope');
      expect(scope.content, contains('- conversation_id: $conversationId'));
    },
  );

  group('code mode', () {
    const unavailable = CodeRunnerAvailability.unavailable(
      'the script runner is unavailable on this server',
    );

    Future<ContextInspection> inspectUnder(CodeRunnerAvailability scripts) =>
        buildService(scripts: scripts).inspect(
          actingUserId: 'u-1',
          workspaceId: workspaceId,
          spaceId: spaceId,
          conversationId: conversationId,
          runRole: role,
          includeContent: true,
        );

    List<String> resident(ContextInspection inspection) => [
      for (final kind in [
        ContextSegmentKind.toolDefinitions,
        ContextSegmentKind.mcpTools,
      ])
        for (final part
            in inspection.segmentFor(kind)?.parts ?? const <ContextPart>[])
          part.title,
    ];

    ContextPart preamblePart(ContextInspection inspection) => inspection
        .segmentFor(ContextSegmentKind.systemPrompt)!
        .parts
        .singleWhere((p) => p.id == 'system:capability-preamble');

    String preamble(ContextInspection inspection) =>
        preamblePart(inspection).content!;

    test('a server without scripts sends no repl, defers the rest, and the '
        'preamble says why', () async {
      final none = await inspectUnder(unavailable);
      expect(resident(none), isNot(contains('repl')));
      expect(
        none
            .segmentFor(ContextSegmentKind.deferredTools)!
            .parts
            .map((p) => p.title),
        contains('recall_facts'),
      );
      expect(
        preamblePart(none).subtitle,
        'mode: chat · scripts: no (the script runner is unavailable on this '
        'server)',
      );
    });

    test('with scripts, repl comes first, the direct set beside it, and a '
        'script reaches the rest', () async {
      final none = await inspectUnder(unavailable);
      final withRepl = await inspectUnder(
        const CodeRunnerAvailability.available(),
      );
      final tools = withRepl.segmentFor(ContextSegmentKind.toolDefinitions)!;
      expect(tools.parts.first.title, 'repl');
      expect(resident(withRepl), contains('bash'));
      expect(resident(withRepl), isNot(contains('recall_facts')));
      expect(resident(withRepl), isNot(contains('list_my_tools')));
      // The same direct set as a run without scripts.
      expect(
        resident(withRepl).where((n) => n != 'repl' && n != 'search_tools'),
        resident(
          none,
        ).where((n) => n != 'search_tools' && n != 'list_my_tools'),
      );
      final repl = tools.parts.first;
      expect(repl.subtitle, contains('script-only tools'));
      // The description counts the script-only tools; the prompt's index
      // names them.
      expect(repl.content, contains('- control-center ('));
      expect(repl.content, isNot(contains('recall_facts')));
      expect(preamble(withRepl), contains('`recall_facts`'));
      expect(preamble(withRepl), contains('repl'));
      expect(preamblePart(withRepl).subtitle, 'mode: chat · scripts: yes');
    });

    test('a tool a script may not call stays deferred, listed with the '
        'deferred tools', () async {
      mcpRegistry = McpToolRegistry([
        _FakeMcpTool('recall_facts'),
        _FakeMcpTool('hand_off', scriptCallable: false),
      ]);
      final inspection = await inspectUnder(
        const CodeRunnerAvailability.available(),
      );
      final deferred = inspection
          .segmentFor(ContextSegmentKind.deferredTools)!
          .parts
          .map((p) => p.title);
      expect(deferred, contains('hand_off'));
      expect(deferred, isNot(contains('recall_facts')));
      final names = resident(inspection);
      expect(names.take(2), ['repl', 'search_tools']);
      expect(names, isNot(contains('hand_off')));
      final repl = inspection
          .segmentFor(ContextSegmentKind.toolDefinitions)!
          .parts
          .first;
      expect(repl.content, contains('- control-center (1 tool)'));
      expect(preamble(inspection), contains('callable from `repl`'));
      expect(preamble(inspection), contains('`recall_facts`'));
      expect(preamble(inspection), contains('not loaded yet'));
    });

    test('a bridged MCP tool named repl is never the script tool', () async {
      mcpRegistry = McpToolRegistry([
        _FakeMcpTool('recall_facts'),
        _FakeMcpTool('repl'),
      ]);
      final none = await inspectUnder(unavailable);
      expect(resident(none), isNot(contains('repl')));
      final withRepl = await inspectUnder(
        const CodeRunnerAvailability.available(),
      );
      final repl = withRepl
          .segmentFor(ContextSegmentKind.toolDefinitions)!
          .parts
          .first;
      expect(repl.title, 'repl');
      expect(repl.content, isNot(contains('Fake repl tool')));
      expect(withRepl.segmentFor(ContextSegmentKind.mcpTools)?.parts ?? [], [
        for (final p
            in withRepl.segmentFor(ContextSegmentKind.mcpTools)?.parts ??
                const <ContextPart>[])
          if (p.title != 'repl') p,
      ]);
    });

    test('an answer that cannot be read is no scripts, as it is for a '
        'run', () async {
      final service = ContextInspectionService(
        actors: actorOf,
        conversationRepository: conversations,
        messagingRepository: spaces,
        modeResolver: _FakeModeResolver(),
        filesystem: filesystem,
        mcpRegistry: mcpRegistry,
        mcpServers: (_) async => McpServerGrant.none,
        fileSearch: _FakeFileSearch(),
        codeRunnerAvailability: () => throw StateError('db closed'),
        codeModeLimits: (_) async => CodeModeLimits.defaults,
        spaceMemory: _SpaceMemory(null),
      );
      final inspection = await service.inspect(
        actingUserId: 'u-1',
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
        runRole: role,
        includeContent: true,
      );
      expect(resident(inspection), isNot(contains('repl')));
    });
  });

  group('window', () {
    test('the harness runs the model window', () async {
      final inspection =
          await buildService(
            modelWindowOf: (q) => q == 'anthropic/claude-x' ? 200000 : null,
          ).inspect(
            actingUserId: 'u-1',
            workspaceId: workspaceId,
            spaceId: spaceId,
            conversationId: conversationId,
            runRole: role,
          );
      expect(inspection.runner, ContextRunner.harness);
      expect(inspection.windowTokens, 200000);
    });

    test('an unknown model falls back to the harness default', () async {
      final inspection = await buildService().inspect(
        actingUserId: 'u-1',
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
        runRole: role,
      );
      expect(inspection.windowTokens, 128000);
    });
  });

  group('Claude Code run', () {
    setUp(() {
      actor = buildActor(adapterId: 'claude-code', modelId: 'opus');
    });

    test('the window is the one the CLI reports for the model', () async {
      // What the installed CLI answers per `--model` id.
      Future<int?> cliWindow(String? id) async => switch (id) {
        'claude-opus-4-6[1m]' => 1000000,
        'claude-opus-4-6' => 200000,
        _ => null,
      };
      Future<int> windowOf(String modelId) async {
        actor = buildActor(adapterId: 'claude-code', modelId: modelId);
        final inspection = await buildService(claudeCodeWindowOf: cliWindow)
            .inspect(
              actingUserId: 'u-1',
              workspaceId: workspaceId,
              spaceId: spaceId,
              conversationId: conversationId,
              runRole: role,
            );
        return inspection.windowTokens;
      }

      expect(await windowOf('claude-opus-4-6[1m]'), 1000000);
      expect(await windowOf('claude-opus-4-6'), 200000);
      // Unknown to the CLI: reported as unknown (0), never guessed.
      expect(await windowOf('claude-unknown'), 0);
    });

    test('an unreadable CLI leaves the window unknown', () async {
      final inspection =
          await buildService(
            claudeCodeWindowOf: (_) async => throw StateError('no claude'),
          ).inspect(
            actingUserId: 'u-1',
            workspaceId: workspaceId,
            spaceId: spaceId,
            conversationId: conversationId,
            runRole: role,
          );
      expect(inspection.runner, ContextRunner.claudeCode);
      expect(inspection.windowTokens, 0);
    });

    test(
      'only what the run receives is listed, plus the runner remainder',
      () async {
        final inspection =
            await buildService(
              history: _FakeHistory(spaces, '## Conversation History\n\nhi'),
            ).inspect(
              actingUserId: 'u-1',
              workspaceId: workspaceId,
              spaceId: spaceId,
              conversationId: conversationId,
              runRole: role,
              includeContent: true,
            );
        final kinds = [for (final s in inspection.segments) s.kind];
        // None of the harness surface reaches `claude -p`.
        expect(kinds, isNot(contains(ContextSegmentKind.toolDefinitions)));
        expect(kinds, isNot(contains(ContextSegmentKind.deferredTools)));
        expect(kinds, isNot(contains(ContextSegmentKind.subagents)));
        final rules = inspection.segmentFor(ContextSegmentKind.rules)!;
        expect(rules.parts.map((p) => p.title), isNot(contains('AGENTS.md')));
        // The `<context>` prompt sections still do.
        expect(rules.parts.map((p) => p.title), contains('Instructions'));
        // The history block, not the stored conversation.
        final conversation = inspection.segmentFor(
          ContextSegmentKind.conversation,
        )!;
        expect(conversation.parts.single.content, contains('hi'));
        // Claude Code's own part, sized client-side from the reading.
        final runner = inspection.segmentFor(ContextSegmentKind.runner)!;
        expect(runner.tokens, 0);
        expect(runner.parts.single.content, contains('Claude Code'));
      },
    );

    test(
      'RPC inspection shows only the selected Claude Code history',
      () async {
        const secondId = 'conversation-2';
        conversations.seed(workspaceId, spaceId, secondId);
        spaces.seedMessage(
          workspaceId,
          Message(
            id: 'message-1',
            spaceId: spaceId,
            conversationId: conversationId,
            senderId: 'user-1',
            senderType: SenderType.user,
            content: 'apricot plans from the first conversation',
            messageType: MessageType.text,
            createdAt: DateTime(2026),
          ),
        );
        spaces.seedMessage(
          workspaceId,
          Message(
            id: 'message-2',
            spaceId: spaceId,
            conversationId: secondId,
            senderId: 'user-1',
            senderType: SenderType.user,
            content: 'cobalt plans from the second conversation',
            messageType: MessageType.text,
            createdAt: DateTime(2026),
          ),
        );
        final op = buildContextOps(
          inspection: buildService(
            history: BuildConversationContextUseCase(
              messagingRepository: spaces,
            ),
          ),
          workspaces: FakeWorkspaceRepository(),
          requireSpace: _spaceReadable,
        ).single;

        Future<String> historyFor(String selectedId) async {
          final data = await op.handler(
            RepoOpContext(
              args: {
                'space_id': spaceId,
                'conversation_id': selectedId,
                'run_role': 'agent',
                'include_content': true,
              },
              workspaceId: workspaceId,
              deviceId: 'device-1',
              userId: 'user-1',
            ),
          );
          final inspection = ContextInspection.fromJson(
            (data['inspection'] as Map).cast<String, dynamic>(),
          );
          return inspection
              .segmentFor(ContextSegmentKind.conversation)!
              .parts
              .single
              .content!;
        }

        final first = await historyFor(conversationId);
        final second = await historyFor(secondId);
        expect(first, contains('apricot plans'));
        expect(first, isNot(contains('cobalt plans')));
        expect(second, contains('cobalt plans'));
        expect(second, isNot(contains('apricot plans')));
      },
    );
  });

  test('the runner survives the wire round-trip', () async {
    actor = buildActor(adapterId: 'claude-code', modelId: 'opus');
    final inspection = await buildService().inspect(
      actingUserId: 'u-1',
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      runRole: role,
    );
    final back = ContextInspection.fromJson(inspection.toJson());
    expect(back.runner, ContextRunner.claudeCode);
    expect(
      back.segmentFor(ContextSegmentKind.runner)?.parts.single.title,
      'Claude Code',
    );
  });

  test('summary mode carries sizes but no content', () async {
    final inspection = await buildService().inspect(
      actingUserId: 'u-1',
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      runRole: role,
    );
    expect(inspection.hasContent, isFalse);
    expect(inspection.segments, isNotEmpty);
    for (final segment in inspection.segments) {
      expect(segment.tokens, greaterThan(0), reason: segment.kind.name);
      for (final part in segment.parts) {
        expect(part.content, isNull, reason: part.id);
        expect(part.chars, greaterThan(0), reason: part.id);
      }
    }
  });

  test('a role the conversation has no actor for is refused', () async {
    await expectLater(
      buildService().inspect(
        actingUserId: 'u-1',
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
        runRole: RunRole.checker,
      ),
      throwsArgumentError,
    );
  });

  test('a foreign-workspace conversation resolves to nothing', () async {
    await expectLater(
      buildService().inspect(
        actingUserId: 'u-1',
        workspaceId: 'ws-OTHER',
        spaceId: spaceId,
        conversationId: conversationId,
        runRole: role,
      ),
      throwsArgumentError,
    );
  });

  test('an unknown space in the workspace is refused', () async {
    await expectLater(
      buildService().inspect(
        actingUserId: 'u-1',
        workspaceId: workspaceId,
        spaceId: 'no-such-space',
        conversationId: conversationId,
        runRole: role,
      ),
      throwsArgumentError,
    );
  });

  test('context.inspect refuses a space the caller cannot read', () async {
    // The inspection returns the conversation's history; the repository
    // grant is not the space's read gate.
    final asked = <(String, String, String)>[];
    final op = buildContextOps(
      inspection: buildService(),
      workspaces: FakeWorkspaceRepository(),
      requireSpace: (ws, user, space) async {
        asked.add((ws, user, space));
        throw StateError('private space');
      },
    ).single;

    await expectLater(
      op.handler(
        const RepoOpContext(
          args: {
            'space_id': spaceId,
            'conversation_id': conversationId,
            'run_role': 'agent',
            'include_content': true,
          },
          workspaceId: workspaceId,
          deviceId: 'device-1',
          userId: 'user-1',
        ),
      ),
      throwsStateError,
    );
    expect(asked, [(workspaceId, 'user-1', spaceId)]);
  });

  test('foreign-space, foreign-workspace and unknown conversations are refused'
      ' before resource inspection', () async {
    spaces.seed(workspaceId, 'space-2');
    conversations
      ..seed(workspaceId, 'space-2', 'other-space-conversation')
      ..seed('ws-OTHER', spaceId, 'other-workspace-conversation');
    final op = buildContextOps(
      inspection: buildService(),
      workspaces: FakeWorkspaceRepository(),
      requireSpace: _spaceReadable,
    ).single;

    for (final id in [
      'other-space-conversation',
      'other-workspace-conversation',
      'no-such-conversation',
    ]) {
      await expectLater(
        op.handler(
          RepoOpContext(
            args: {
              'space_id': spaceId,
              'conversation_id': id,
              'run_role': 'agent',
            },
            workspaceId: workspaceId,
            deviceId: 'device-1',
            userId: 'user-1',
          ),
        ),
        throwsArgumentError,
        reason: id,
      );
    }
  });

  test('without a provisioned overlay the run works in the space', () async {
    await Directory(
      p.join(tmp.path, 'conversations', spaceId, 'agents'),
    ).delete(recursive: true);

    final inspection = await buildService().inspect(
      actingUserId: 'u-1',
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      runRole: role,
      includeContent: true,
    );
    expect(
      inspection.workingDirectory,
      p.join(tmp.path, 'conversations', spaceId),
    );
    expect(
      inspection
          .segmentFor(ContextSegmentKind.rules)!
          .parts
          .map((p) => p.title),
      isNot(contains('AGENTS.md')),
    );
  });

  test(
    'context.inspect op returns the inspection over the wire shape',
    () async {
      final ops = buildContextOps(
        inspection: buildService(),
        workspaces: FakeWorkspaceRepository(),
        requireSpace: _spaceReadable,
      );
      expect(ops, hasLength(1));
      final op = ops.single;
      expect(op.name, 'context.inspect');
      expect(op.kind, RepoOpKind.read);
      // It answers the space's AGENTS.md, skills and worktree text: full
      // clients only, behind the space read gate (a read grant and forge
      // read on every repository the space exposes).
      expect(op.requiredCapability, SessionCapability.fullClient);
      expect(op.repoAccess, RepoGrantLevel.read);
      expect(op.repoAccessVia, isNotNull);
      expect(op.requiredArgs, containsAll(['space_id', 'conversation_id']));

      final data = await op.handler(
        const RepoOpContext(
          args: {
            'space_id': spaceId,
            'conversation_id': conversationId,
            'run_role': 'agent',
          },
          workspaceId: workspaceId,
          deviceId: 'device-1',
          userId: 'user-1',
        ),
      );
      final inspection = ContextInspection.fromJson(
        (data['inspection'] as Map).cast<String, dynamic>(),
      );
      expect(inspection.runRole, role);
      expect(inspection.hasContent, isFalse);
      expect(
        inspection.segments.map((s) => s.kind),
        isNot(contains(ContextSegmentKind.conversation)),
      );

      final withContent = await op.handler(
        const RepoOpContext(
          args: {
            'space_id': spaceId,
            'conversation_id': conversationId,
            'run_role': 'agent',
            'include_content': true,
          },
          workspaceId: workspaceId,
          deviceId: 'device-1',
          userId: 'user-1',
        ),
      );
      final full = ContextInspection.fromJson(
        (withContent['inspection'] as Map).cast<String, dynamic>(),
      );
      expect(full.hasContent, isTrue);
      expect(
        full.segments.expand((s) => s.parts).any((p) => p.content != null),
        isTrue,
      );
    },
  );

  test('wire round-trip preserves the payload the client renders', () async {
    final inspection = await buildService().inspect(
      actingUserId: 'u-1',
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      runRole: role,
      includeContent: true,
    );
    final restored = ContextInspection.fromJson(inspection.toJson());
    expect(restored.toJson(), inspection.toJson());
  });
}

class _FakeConversations implements ConversationRepository {
  final Map<String, Conversation> _byId = {};

  void seed(String workspaceId, String spaceId, String conversationId) {
    _byId['$workspaceId/$conversationId'] = Conversation(
      id: conversationId,
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: 'Conversation',
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );
  }

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async => _byId['$workspaceId/$conversationId'];

  /// Every seeded conversation is a root.
  @override
  Future<Conversation?> rootOf({
    required String workspaceId,
    required String conversationId,
  }) => getById(workspaceId: workspaceId, conversationId: conversationId);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeSpaces implements MessagingRepository {
  final Set<String> _spaces = {};
  final Map<String, List<Message>> _messages = {};

  void seedMessage(String workspaceId, Message message) {
    _messages
        .putIfAbsent(
          '$workspaceId/${message.spaceId}/${message.conversationId}',
          () => [],
        )
        .add(message);
  }

  @override
  Future<List<Message>> getMessages(
    String workspaceId,
    String spaceId, {
    String? conversationId,
  }) async =>
      _messages['$workspaceId/$spaceId/${conversationId ?? 'conversation-1'}'] ??
      const [];

  void seed(String workspaceId, String spaceId) =>
      _spaces.add('$workspaceId/$spaceId');

  @override
  Future<Space?> getSpaceById(String workspaceId, String spaceId) async {
    if (!_spaces.contains('$workspaceId/$spaceId')) {
      return null;
    }
    return Space(
      id: spaceId,
      name: 'Space',
      workspaceId: workspaceId,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  /// The tree is not exercised by this fake — a branch it silently accepted
  /// would be a pointer move nothing could observe, so it refuses instead.
  @override
  Future<ConversationTree> conversationTree({
    required String workspaceId,
    required String conversationId,
  }) async => throw UnimplementedError();

  @override
  Future<void> branchConversationAt({
    required String workspaceId,
    required String conversationId,
    required String messageId,
  }) async => throw UnimplementedError();

  @override
  Future<String> forkConversation({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    String? messageId,
    String? title,
  }) async => throw UnimplementedError();
}

class _FakeModeResolver implements ModeResolver {
  @override
  Future<Mode> resolveForConversation(
    String workspaceId,
    String? conversationId,
  ) async => Mode.chat;
}

class _FakeFilesystem implements WorkspaceFilesystemPort {
  _FakeFilesystem(this._root);

  final String _root;

  @override
  Future<String> skillsDir(String workspaceId) async => p.join(_root, 'skills');

  @override
  Future<List<String>> listSkillSlugs(String workspaceId) async => const [];

  @override
  Future<String> spaceDir(String workspaceId, String conversationId) async =>
      p.join(_root, 'conversations', conversationId);

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeFileSearch implements FileSearchPort {
  @override
  Future<List<FileSearchMatch>> search(
    String query, {
    int limit = 20,
    required String root,
  }) async => const [];
}

class _FakeMcpTool extends McpTool {
  _FakeMcpTool(this._name, {this.scriptCallable = true});

  final String _name;

  @override
  String get name => _name;

  @override
  final bool scriptCallable;

  @override
  String get description => 'Fake $_name tool for tests.';

  @override
  Map<String, dynamic> get inputSchema => const {
    'type': 'object',
    'properties': {
      'query': {'type': 'string'},
    },
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async =>
      CallResult.error('not implemented in tests');
}

/// A space read gate that lets every caller through.
Future<void> _spaceReadable(
  String workspaceId,
  String userId,
  String spaceId,
) async {}

/// The history block a Claude Code dispatch would inline, fixed.
class _FakeHistory extends BuildConversationContextUseCase {
  _FakeHistory(MessagingRepository repo, this._block)
    : super(messagingRepository: repo);

  final String _block;

  @override
  Future<String> execute({
    required String workspaceId,
    required String spaceId,
    RunRole readerRole = RunRole.agent,
    required String taskDescription,
    required int characterBudget,
    required String conversationId,
  }) async => _block;
}

/// A space memory whose section is [section] for every run.
class _SpaceMemory implements SpaceMemoryPromptPort {
  _SpaceMemory(this.section);

  final String? section;

  final List<String?> askedFor = [];

  @override
  Future<String?> promptSectionFor({
    required String workspaceId,
    required String conversationId,
    required String? actingUserId,
  }) async {
    askedFor.add(actingUserId);
    return section;
  }
}
