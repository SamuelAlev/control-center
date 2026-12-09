import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/core/domain/value_objects/entity_ref.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_input_bar.dart';
import 'package:control_center/features/messaging/providers/editing_message_provider.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/space_attachment_upload_provider.dart';
import 'package:control_center/features/messaging/providers/space_composer_submit.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _TestActiveWorkspaceNotifier extends ActiveWorkspaceIdNotifier {
  _TestActiveWorkspaceNotifier(this._id);
  final String? _id;
  @override
  String? build() => _id;
}

Agent _agent(String id, {String name = 'architect', String? adapterId}) =>
    Agent(
      id: id,
      name: name,
      title: 'Architect',
      agentMdPath: '/path',
      workspaceId: 'ws-1',
      skills: AgentSkills(const []),
      adapterId: adapterId,
      createdAt: DateTime(2024),
    );

SpaceParticipant _agentParticipant(String agentId) => SpaceParticipant(
  id: 'p-$agentId',
  spaceId: 'ch-1',
  principalId: agentId,
  participantType: PrincipalType.agent,
  role: 'member',
  joinedAt: DateTime(2024),
);

/// Records what the composer sent, without implementing the other ~30 members
/// of [MessagingPort]. `noSuchMethod` covers the rest: this test is about ONE
/// call, and spelling out the whole port here would make it a test of the
/// interface's shape instead.
class _RecordingMessagingPort implements MessagingPort {
  /// Workspace the composer threaded into the send, or null if it never sent.
  String? sentWorkspaceId;

  /// Body of the last send, or null if it never sent.
  String? sentContent;

  /// Body of the last queued steering card, or null if nothing queued.
  String? steeredContent;

  /// Thrown by `enqueueSteering` when set.
  Object? enqueueError;

  /// Runs asked to stop, in the order asked.
  final List<String> stoppedRuns = [];

  /// Runs whose stop throws.
  final Set<String> failingStops = {};

  @override
  Future<void> stopRun(String workspaceId, String runLogId) async {
    stoppedRuns.add(runLogId);
    if (failingStops.contains(runLogId)) {
      throw StateError('stop refused: $runLogId');
    }
  }

  @override
  Future<({String messageId, bool steerable})?> enqueueSteering({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String content,
    String? senderUserId,
    List<Map<String, dynamic>> attachments = const [],
  }) async {
    if (enqueueError case final error?) {
      throw error;
    }
    steeredContent = content;
    return (messageId: 'steer-1', steerable: true);
  }

  @override
  Future<void> sendAndDispatch(
    String workspaceId,
    String spaceId,
    String content, {
    String? senderUserId,
    String? conversationId,
    List<StructuredMention>? structuredMentions,
    List<EntityRef>? entityRefs,
    Map<String, dynamic>? metadata,
  }) async {
    sentWorkspaceId = workspaceId;
    sentContent = content;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);

  /// Context and branch surfaces this fake does not exercise.
  @override
  Future<ConversationShakeResult> shakeConversation({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    String target = 'tool_output',
  }) async => const ConversationShakeResult();

  @override
  Future<ConversationSideChannelResult> askAside({
    required String workspaceId,
    required String spaceId,
    String? conversationId,
    required String kind,
    String input = '',
    String? requestedByUserId,
  }) async => const ConversationSideChannelResult();

  @override
  Future<GuidedGoalStepResult> guidedGoalStep({
    required String workspaceId,
    required String rough,
    List<String> transcript = const [],
    String? requestedByUserId,
  }) async => const GuidedGoalStepResult();
}

/// Records message edits without standing up the rest of the repository.
class _RecordingEditRepo implements MessagingRepository {
  final List<({String id, String? content})> updates = [];
  final List<String> reverts = [];

  @override
  Future<void> updateMessage(
    String workspaceId,
    String messageId, {
    String? messageType,
    String? content,
    Map<String, dynamic>? metadata,
    String? idempotencyKey,
  }) async {
    updates.add((id: messageId, content: content));
  }

  @override
  Future<List<String>> revertConversationTo(
    String workspaceId,
    String spaceId,
    String messageId, {
    bool inclusive = false,
  }) async {
    reverts.add(messageId);
    return const ['later'];
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => null;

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

Message _editableMessage({String content = 'original wording'}) => Message(
  id: 'm1',
  spaceId: 'ch-1',
  conversationId: 'conv-1',
  senderId: 'u1',
  senderType: SenderType.user,
  content: content,
  messageType: MessageType.text,
  createdAt: DateTime(2026, 7, 1),
);

String _fieldText(WidgetTester tester) =>
    tester.widget<EditableText>(find.byType(EditableText)).controller.text;

final _composerOverrides = [
  workspaceAgentsProvider.overrideWith(
    (ref, _) => Stream.value(ref.watch(agentsProvider).value ?? const []),
  ),
  spaceAttachmentUploadServiceProvider.overrideWith(
    (ref, workspaceId) => SpaceAttachmentUploadService(
      workspaceId: workspaceId,
      uploadUrl: 'https://example.invalid/upload',
      discardFile: (_, _) async {},
      post: (_, {headers, body}) => throw StateError('Unexpected file upload'),
    ),
  ),
];

void main() {
  setUp(TestWidgetsFlutterBinding.ensureInitialized);

  group('SpaceInputBar rendering', () {
    testWidgets('renders text field and send button', (tester) async {
      tester.view.physicalSize = const Size(800, 200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._composerOverrides,
            agentsProvider.overrideWithValue(const AsyncData([])),
            spacesProvider.overrideWithValue(const AsyncData([])),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: const MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceInputBar(spaceId: 'ch-1', conversationId: 'conv-1'),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(CcTextField), findsOneWidget);
      expect(find.byIcon(AppIcons.arrowUp), findsOneWidget);
    });

    testWidgets('typing @ shows mention suggestions', (tester) async {
      tester.view.physicalSize = const Size(800, 400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final a = Agent(
        id: 'a1',
        name: 'Architect',
        title: 'Software Architect',
        agentMdPath: '/path',
        workspaceId: 'ws-1',
        skills: AgentSkills([]),
        createdAt: DateTime(2024),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._composerOverrides,
            agentsProvider.overrideWithValue(AsyncData([a])),
            spacesProvider.overrideWithValue(const AsyncData([])),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: const MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceInputBar(spaceId: 'ch-1', conversationId: 'conv-1'),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      await tester.enterText(find.byType(CcTextField), '@Arch');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Architect'), findsOneWidget);
    });

    testWidgets('hovering the degraded badge does not throw', (tester) async {
      tester.view.physicalSize = const Size(420, 700);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._composerOverrides,
            agentsProvider.overrideWithValue(const AsyncData([])),
            spacesProvider.overrideWithValue(const AsyncData([])),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
            conversationModeProvider((
              spaceId: 'ch-1',
              conversationId: 'conv-1',
            )).overrideWith((ref) => Mode.plan),
            workspaceAgentsProvider('ws-1').overrideWith(
              (ref) => Stream.value([_agent('a1', adapterId: 'claude-code')]),
            ),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value([_agentParticipant('a1')])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              builder: (context, child) => Stack(
                children: [
                  Overlay(
                    initialEntries: [
                      OverlayEntry(builder: (_) => child ?? const SizedBox()),
                    ],
                  ),
                ],
              ),
              home: const Scaffold(
                body: IndexedStack(
                  index: 0,
                  sizing: StackFit.expand,
                  children: [
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: SpaceInputBar(
                        spaceId: 'ch-1',
                        conversationId: 'conv-1',
                      ),
                    ),
                    SizedBox.shrink(),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Degraded'), findsOneWidget);

      await tester.tap(find.byType(CcTextField));
      await tester.pump();

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text('Degraded')));
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(find.textContaining('relies on the sandbox only'), findsOneWidget);
    });
  });

  group('SpaceInputBar send', () {
    testWidgets('typing text and sending works', (tester) async {
      tester.view.physicalSize = const Size(800, 200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final sender = _RecordingMessagingPort();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._composerOverrides,
            agentsProvider.overrideWithValue(const AsyncData([])),
            spacesProvider.overrideWithValue(const AsyncData([])),
            // Sending is workspace-scoped: the composer threads the active
            // workspace into the port call, so it has to be seeded.
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
            messagingServiceProvider.overrideWithValue(sender),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: const MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceInputBar(spaceId: 'ch-1', conversationId: 'conv-1'),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      await tester.enterText(find.byType(CcTextField), 'Hello');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      await tester.tap(find.byIcon(AppIcons.arrowUp));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(sender.sentWorkspaceId, 'ws-1');
    });

    Future<_RecordingMessagingPort> pumpRoom(
      WidgetTester tester, {
      required List<SpaceParticipant> participants,
      List<Agent> roster = const [],
      List<AgentRunLog> activeRuns = const [],
    }) async {
      tester.view.physicalSize = const Size(800, 200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      final sender = _RecordingMessagingPort();
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._composerOverrides,
            agentsProvider.overrideWithValue(AsyncData(roster)),
            spacesProvider.overrideWithValue(const AsyncData([])),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
            messagingServiceProvider.overrideWithValue(sender),
            spaceParticipantsProvider(
              'ch-1',
            ).overrideWith((ref) => Stream.value(participants)),
            conversationActiveRunsProvider((
              workspaceId: 'ws-1',
              conversationId: 'conv-1',
            )).overrideWith((ref) => Stream.value(activeRuns)),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: const MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: CcToastScope(
                  child: SpaceInputBar(
                    spaceId: 'ch-1',
                    conversationId: 'conv-1',
                  ),
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      return sender;
    }

    Future<void> typeAndSend(WidgetTester tester, String text) async {
      await tester.enterText(find.byType(CcTextField), text);
      await tester.pump();
      await tester.tap(find.byIcon(AppIcons.arrowUp));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }

    testWidgets('a conversation with no agent starts nothing', (tester) async {
      final sender = await pumpRoom(tester, participants: const []);
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));

      // The placeholder says what is missing before anything is typed.
      expect(find.text(l10n.conversationNeedsAgent), findsOneWidget);

      await typeAndSend(tester, 'Hello');

      expect(sender.sentContent, isNull);
      // Refused, not lost: the draft is still there to add a mention to, and
      // the toast says why (the placeholder is hidden behind the text now).
      expect(_fieldText(tester), 'Hello');
      expect(find.text(l10n.conversationNeedsAgent), findsOneWidget);
      // Let the toast time out so no timer outlives the test.
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('mentioning an agent starts the conversation', (tester) async {
      final sender = await pumpRoom(
        tester,
        participants: const [],
        roster: [_agent('a1')],
      );

      await typeAndSend(tester, '@architect review this');

      expect(sender.sentContent, '@architect review this');
    });

    testWidgets('an @ naming nobody does not bring an agent in', (
      tester,
    ) async {
      final sender = await pumpRoom(
        tester,
        participants: const [],
        roster: [_agent('a1')],
      );

      await typeAndSend(tester, 'assign @acme/platform to this');

      expect(sender.sentContent, isNull);
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(seconds: 1));
    });

    final liveRun = AgentRunLog(
      id: 'run-1',
      agentId: 'a1',
      workspaceId: 'ws-1',
      conversationId: 'conv-1',
      startedAt: DateTime(2026, 7, 1),
      status: RunStatus.running,
    );

    for (final text in [
      'change the codeowner from @acme/platform to the core team',
      'also remove @src/modules/workflow/repository',
    ]) {
      testWidgets('"$text" queues behind the running agent', (tester) async {
        final sender = await pumpRoom(
          tester,
          participants: [_agentParticipant('a1')],
          roster: [_agent('a1')],
          activeRuns: [liveRun],
        );

        await typeAndSend(tester, text);

        expect(sender.steeredContent, text);
        expect(
          sender.sentContent,
          isNull,
          reason: 'a send would start a second run beside the first',
        );
      });
    }

    testWidgets('a steering message refused for want of the write grant is '
        'worded as the forge refusals are, and nothing is sent', (
      tester,
    ) async {
      final sender = await pumpRoom(
        tester,
        participants: [_agentParticipant('a1')],
        roster: [_agent('a1')],
        activeRuns: [liveRun],
      );
      sender.enqueueError = RemoteRpcException(
        -33002,
        'server words: write needed',
        {'kind': 'repo_grant_required', 'level': 'write'},
      );
      final bar = tester.state<ConsumerState<SpaceInputBar>>(
        find.byType(SpaceInputBar),
      );
      // The submit throws so the composer keeps the draft.
      await expectLater(
        submitSpaceComposer(
          ref: bar.ref,
          context: bar.context,
          spaceId: 'ch-1',
          conversationId: 'conv-1',
          submission: const ComposerSubmission(
            text: 'try the other branch',
            mentions: [],
            attachments: [],
          ),
        ),
        throwsA(isA<RemoteRpcException>()),
      );
      await tester.pump();
      expect(
        find.text(
          'You can read this repository but not change it. A workspace '
          'admin can grant write access.',
        ),
        findsOneWidget,
      );
      expect(find.textContaining('server words'), findsNothing);
      expect(sender.sentContent, isNull, reason: 'never falls through');
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('stop asks every run, and one failing stop spares none', (
      tester,
    ) async {
      final sender = await pumpRoom(
        tester,
        participants: [_agentParticipant('a1')],
        roster: [_agent('a1')],
        activeRuns: [
          liveRun,
          AgentRunLog(
            id: 'run-2',
            agentId: 'a1',
            workspaceId: 'ws-1',
            conversationId: 'conv-1',
            startedAt: DateTime(2026, 7, 1),
            status: RunStatus.running,
          ),
        ],
      );
      sender.failingStops.add('run-1');

      final errors = <Object>[];
      await runZonedGuarded(() async {
        await tester.tap(find.byIcon(AppIcons.square));
        await tester.pump();
      }, (error, _) => errors.add(error));

      expect(sender.stoppedRuns, unorderedEquals(['run-1', 'run-2']));
      // The failure still surfaces, as it did before.
      expect(errors, [isA<StateError>()]);
    });

    testWidgets('mentioning a real agent mid-run starts its own turn', (
      tester,
    ) async {
      final sender = await pumpRoom(
        tester,
        participants: [_agentParticipant('a1')],
        roster: [_agent('a1')],
        activeRuns: [liveRun],
      );

      await typeAndSend(tester, '@architect take a look');

      expect(sender.sentContent, '@architect take a look');
      expect(sender.steeredContent, isNull);
    });

    testWidgets('an agent in the conversation answers a plain message', (
      tester,
    ) async {
      final sender = await pumpRoom(
        tester,
        participants: [_agentParticipant('a1')],
        roster: [_agent('a1')],
      );
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));

      expect(find.text(l10n.conversationNeedsAgent), findsNothing);
      await typeAndSend(tester, 'Hello');

      expect(sender.sentContent, 'Hello');
    });

    testWidgets('does not show mentions when no @ in text', (tester) async {
      tester.view.physicalSize = const Size(800, 400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final a = Agent(
        id: 'a1',
        name: 'Architect',
        title: 'Software Architect',
        agentMdPath: '/path',
        workspaceId: 'ws-1',
        skills: AgentSkills([]),
        createdAt: DateTime(2024),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._composerOverrides,
            agentsProvider.overrideWithValue(AsyncData([a])),
            spacesProvider.overrideWithValue(const AsyncData([])),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: const MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceInputBar(spaceId: 'ch-1', conversationId: 'conv-1'),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      await tester.enterText(find.byType(CcTextField), 'Hello');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Architect'), findsNothing);
    });

    testWidgets('mention partial filter works', (tester) async {
      tester.view.physicalSize = const Size(800, 400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final a = Agent(
        id: 'a1',
        name: 'Builder',
        title: 'Build Engineer',
        agentMdPath: '/path',
        workspaceId: 'ws-1',
        skills: AgentSkills([]),
        createdAt: DateTime(2024),
      );

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._composerOverrides,
            agentsProvider.overrideWithValue(AsyncData([a])),
            spacesProvider.overrideWithValue(const AsyncData([])),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: const MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body: SpaceInputBar(spaceId: 'ch-1', conversationId: 'conv-1'),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      await tester.enterText(find.byType(CcTextField), '@B');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Builder'), findsOneWidget);
    });
  });

  group('SpaceInputBar edit', () {
    const key = (spaceId: 'ch-1', conversationId: 'conv-1');

    Future<ProviderContainer> pumpBar(
      WidgetTester tester, {
      MessagingRepository? repository,
      _RecordingMessagingPort? sender,
      Widget? body,
    }) async {
      tester.view.physicalSize = const Size(800, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._composerOverrides,
            agentsProvider.overrideWithValue(const AsyncData([])),
            spacesProvider.overrideWithValue(const AsyncData([])),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
            if (repository != null)
              messagingRepositoryProvider.overrideWithValue(repository),
            if (sender != null)
              messagingServiceProvider.overrideWithValue(sender),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Scaffold(
                body:
                    body ??
                    const SpaceInputBar(
                      spaceId: 'ch-1',
                      conversationId: 'conv-1',
                    ),
              ),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      // The scope owns the container, so the presence heartbeat dies with the
      // tree. A container held past unmount leaves that timer pending.
      return ProviderScope.containerOf(
        tester.element(find.byType(SpaceInputBar)),
      );
    }

    bool fieldHasFocus(WidgetTester tester) => tester
        .widget<EditableText>(find.byType(EditableText))
        .focusNode
        .hasFocus;

    testWidgets('autofocus takes focus on mount and on every flip to true', (
      tester,
    ) async {
      // A kept-alive editor tab never remounts on a switch: only the flag
      // flips, so the composer must react to the flip, not just to mount.
      final shown = ValueNotifier(false);
      addTearDown(shown.dispose);
      await pumpBar(
        tester,
        body: ValueListenableBuilder(
          valueListenable: shown,
          builder: (context, show, _) => SpaceInputBar(
            spaceId: 'ch-1',
            conversationId: 'conv-1',
            autofocus: show,
          ),
        ),
      );
      expect(fieldHasFocus(tester), isFalse);

      shown.value = true;
      await tester.pump();
      await tester.pump();
      expect(fieldHasFocus(tester), isTrue);

      shown.value = false;
      FocusManager.instance.primaryFocus?.unfocus();
      await tester.pump();
      expect(fieldHasFocus(tester), isFalse);

      shown.value = true;
      await tester.pump();
      await tester.pump();
      expect(fieldHasFocus(tester), isTrue);
    });

    testWidgets('autofocus on a fresh mount focuses the field', (tester) async {
      await pumpBar(
        tester,
        body: const SpaceInputBar(
          spaceId: 'ch-1',
          conversationId: 'conv-1',
          autofocus: true,
        ),
      );
      expect(fieldHasFocus(tester), isTrue);
    });

    testWidgets('conversation drafts survive target changes and full unmount', (
      tester,
    ) async {
      final conversation = ValueNotifier<String?>('conv-1');
      addTearDown(conversation.dispose);
      await pumpBar(
        tester,
        body: ValueListenableBuilder(
          valueListenable: conversation,
          builder: (context, id, _) => id == null
              ? const SizedBox.shrink()
              : SpaceInputBar(spaceId: 'ch-1', conversationId: id),
        ),
      );
      await tester.enterText(find.byType(CcTextField), 'First conversation');
      conversation.value = 'conv-2';
      await tester.pump();
      expect(_fieldText(tester), isEmpty);
      await tester.enterText(find.byType(CcTextField), 'Second conversation');
      conversation.value = null;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      conversation.value = 'conv-1';
      await tester.pump();
      expect(_fieldText(tester), 'First conversation');
      conversation.value = 'conv-2';
      await tester.pump();
      expect(_fieldText(tester), 'Second conversation');
    });

    testWidgets('remounting an edit preserves its text and the parked draft', (
      tester,
    ) async {
      final visible = ValueNotifier(true);
      addTearDown(visible.dispose);
      final container = await pumpBar(
        tester,
        body: ValueListenableBuilder(
          valueListenable: visible,
          builder: (context, show, _) => show
              ? const SpaceInputBar(spaceId: 'ch-1', conversationId: 'conv-1')
              : const SizedBox.shrink(),
        ),
      );
      await tester.enterText(find.byType(CcTextField), 'Unsent draft');
      container
          .read(editingMessageProvider(key).notifier)
          .begin(_editableMessage());
      await tester.pump();
      await tester.enterText(find.byType(CcTextField), 'Half-written edit');
      visible.value = false;
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      visible.value = true;
      await tester.pump();
      expect(_fieldText(tester), 'Half-written edit');
      expect(find.text('Edit message'), findsOneWidget);
      await tester.tap(find.byIcon(AppIcons.x));
      await tester.pump();
      expect(_fieldText(tester), 'Unsent draft');
    });

    testWidgets(
      'loads the message into the field and cancel restores the draft',
      (tester) async {
        final container = await pumpBar(tester);
        await tester.enterText(find.byType(CcTextField), 'keep this draft');
        await tester.pump();

        container
            .read(editingMessageProvider(key).notifier)
            .begin(_editableMessage());
        await tester.pump();

        expect(_fieldText(tester), 'original wording');
        expect(find.text('Edit message'), findsOneWidget);

        await tester.sendKeyDownEvent(LogicalKeyboardKey.escape);
        await tester.sendKeyUpEvent(LogicalKeyboardKey.escape);
        await tester.pump();

        expect(_fieldText(tester), 'keep this draft');
        expect(find.text('Edit message'), findsNothing);

        container
            .read(editingMessageProvider(key).notifier)
            .begin(_editableMessage());
        await tester.pump();
        expect(_fieldText(tester), 'original wording');

        await tester.tap(find.byIcon(AppIcons.x));
        await tester.pump();

        expect(_fieldText(tester), 'keep this draft');
        expect(find.text('Edit message'), findsNothing);
      },
    );

    Future<void> reviseAndSend(WidgetTester tester) async {
      await tester.enterText(find.byType(CcTextField), 'revised wording');
      await tester.pump();
      await tester.tap(find.byIcon(AppIcons.arrowUp));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }

    testWidgets('sending asks, and revert writes the edit without a new send', (
      tester,
    ) async {
      final repo = _RecordingEditRepo();
      final sender = _RecordingMessagingPort();
      final container = await pumpBar(tester, repository: repo, sender: sender);
      await tester.enterText(find.byType(CcTextField), 'keep this draft');
      await tester.pump();

      container
          .read(editingMessageProvider(key).notifier)
          .begin(_editableMessage());
      await tester.pump();
      await reviseAndSend(tester);

      expect(find.text('Revert to there'), findsOneWidget);
      expect(find.text('Send as a new message'), findsOneWidget);
      expect(repo.updates, isEmpty);
      expect(sender.sentWorkspaceId, isNull);

      await tester.tap(find.text('Revert to there'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(repo.updates, hasLength(1));
      expect(repo.updates.single.id, 'm1');
      expect(repo.updates.single.content, 'revised wording');
      expect(repo.reverts, ['m1']);
      expect(sender.sentWorkspaceId, isNull);
      expect(_fieldText(tester), 'keep this draft');
      expect(find.text('Edit message'), findsNothing);
    });

    testWidgets('sending as a new message leaves the original and sends', (
      tester,
    ) async {
      final repo = _RecordingEditRepo();
      final sender = _RecordingMessagingPort();
      final container = await pumpBar(tester, repository: repo, sender: sender);
      await tester.enterText(find.byType(CcTextField), 'keep this draft');
      await tester.pump();

      container
          .read(editingMessageProvider(key).notifier)
          .begin(_editableMessage());
      await tester.pump();
      await reviseAndSend(tester);

      await tester.tap(find.text('Send as a new message'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(repo.updates, isEmpty);
      expect(repo.reverts, isEmpty);
      expect(sender.sentWorkspaceId, 'ws-1');
      expect(sender.sentContent, 'revised wording');
      expect(_fieldText(tester), 'keep this draft');
      expect(find.text('Edit message'), findsNothing);
    });

    testWidgets('dismissing the choice keeps the edit in the composer', (
      tester,
    ) async {
      final container = await pumpBar(tester);
      container
          .read(editingMessageProvider(key).notifier)
          .begin(_editableMessage());
      await tester.pump();
      await reviseAndSend(tester);

      await tester.tap(find.text('Cancel'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));

      expect(_fieldText(tester), 'revised wording');
      expect(find.text('Edit message'), findsOneWidget);
      expect(container.read(editingMessageProvider(key))?.message.id, 'm1');
    });
  });
}
