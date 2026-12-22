import 'dart:async';

import 'package:cc_domain/cc_domain.dart'
    show
        AgentBusRefusedException,
        RunSettingsMissingException,
        UserDto,
        WorkspaceMemberDto;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/entity_ref.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart'
    show AgentBusRefusal;
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/mode_dropdown.dart';
import 'package:control_center/features/messaging/presentation/widgets/mode_enforcement_badge.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_input_bar.dart';
import 'package:control_center/features/messaging/providers/active_runs_providers.dart';
import 'package:control_center/features/messaging/providers/editing_message_provider.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/space_attachment_upload_provider.dart';
import 'package:control_center/features/messaging/providers/space_composer_submit.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:riverpod/misc.dart' show Override;

class _TestActiveWorkspaceNotifier extends ActiveWorkspaceIdNotifier {
  _TestActiveWorkspaceNotifier(this._id);
  final String? _id;
  @override
  String? build() => _id;
}

/// Records what the composer sent, without implementing the other ~30 members
/// of [MessagingPort]. `noSuchMethod` covers the rest: this test is about ONE
/// call, and spelling out the whole port here would make it a test of the
/// interface's shape instead.
class _RecordingMessagingPort implements MessagingPort {
  /// Workspace the composer threaded into the send, or null if it never sent.
  String? sentWorkspaceId;

  /// Body of the last send, or null if it never sent.
  String? sentContent;

  /// Conversation of the last send, or null if it never sent.
  String? sentConversationId;

  /// Body of the last queued steering card, or null if nothing queued.
  String? steeredContent;

  /// Thrown by `enqueueSteering` when set.
  Object? enqueueError;

  /// Thrown by the next `sendAndDispatch`, then cleared.
  Object? sendError;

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
    List<EntityRef>? entityRefs,
    Map<String, dynamic>? metadata,
  }) async {
    if (sendError case final error?) {
      sendError = null;
      throw error;
    }
    sentWorkspaceId = workspaceId;
    sentConversationId = conversationId;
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

/// One workspace member the `@` can name.
final _people = <Override>[
  workspaceMembersProvider('ws-1').overrideWith(
    (ref) => Stream.value([
      WorkspaceMemberDto(
        id: 'm-1',
        workspaceId: 'ws-1',
        userId: 'u-2',
        role: 'member',
      ),
    ]),
  ),
  usersByIdProvider.overrideWith(
    (ref) => Stream.value({
      'u-2': UserDto(id: 'u-2', handle: 'grace', displayName: 'Grace'),
    }),
  ),
];

/// The conversation's model when nothing else is said: the workspace default.
final _claude = RunSettings(adapterId: 'anthropic', modelId: 'claude-x');

/// What every composer test needs: the model sources the run settings chip
/// and the send read, and a stub upload service.
List<Override> _composer({
  RunSettings? workspaceDefault,
  List<Conversation> conversations = const [],
}) => [
  appPreferencesProvider.overrideWithValue(AppPreferences.inMemory({})),
  // A model the workspace can run: an empty list means nothing can run here
  // and keeps sending off (see run_provider_notice_test.dart).
  runModelOptionsProvider('ws-1').overrideWith(
    (ref) async => [
      RunModelOption(
        adapterId: 'anthropic',
        adapterName: 'Anthropic',
        modelId: 'claude-x',
        name: 'Claude X',
      ),
    ],
  ),
  workspaceDefaultRunSettingsProvider(
    'ws-1',
  ).overrideWith((ref) => Stream.value(workspaceDefault ?? _claude)),
  spaceConversationsProvider(
    'ch-1',
  ).overrideWith((ref) => Stream.value(conversations)),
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
            ..._composer(),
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

    testWidgets('typing @ suggests the workspace\'s people', (tester) async {
      tester.view.physicalSize = const Size(800, 400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._composer(),
            ..._people,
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

      await tester.enterText(find.byType(CcTextField), '@gra');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('grace'), findsOneWidget);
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
            ..._composer(
              workspaceDefault: RunSettings(
                adapterId: 'claude-code',
                modelId: 'sonnet',
              ),
            ),
            spacesProvider.overrideWithValue(const AsyncData([])),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
            conversationModeProvider((
              spaceId: 'ch-1',
              conversationId: 'conv-1',
            )).overrideWith((ref) => Mode.plan),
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
            ..._composer(),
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
      List<AgentRunLog> activeRuns = const [],
      List<Override> extra = const [],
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
            ..._composer(),
            spacesProvider.overrideWithValue(const AsyncData([])),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
            messagingServiceProvider.overrideWithValue(sender),
            conversationActiveRunsProvider((
              workspaceId: 'ws-1',
              conversationId: 'conv-1',
            )).overrideWith((ref) => Stream.value(activeRuns)),
            ...extra,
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

    testWidgets('a plain message goes to the conversation', (tester) async {
      final sender = await pumpRoom(tester);

      await typeAndSend(tester, 'Hello');

      expect(sender.sentContent, 'Hello');
      expect(sender.steeredContent, isNull);
    });

    testWidgets('an @ is text, never a routing: it reaches the conversation', (
      tester,
    ) async {
      final sender = await pumpRoom(tester);

      await typeAndSend(tester, '@scout look at this');

      expect(sender.sentContent, '@scout look at this');
    });

    testWidgets('a send refused for want of a model opens the run settings '
        'dialog, and dismissing it sends nothing', (tester) async {
      final sender = await pumpRoom(tester);
      // Room for the dialog over the composer.
      tester.view.physicalSize = const Size(900, 800);
      await tester.pump();
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      sender.sendError = const RunSettingsMissingException();
      final bar = tester.state<ConsumerState<SpaceInputBar>>(
        find.byType(SpaceInputBar),
      );

      // The submit throws on a dismissal so the composer keeps the draft.
      final submitted = submitSpaceComposer(
        ref: bar.ref,
        context: bar.context,
        spaceId: 'ch-1',
        conversationId: 'conv-1',
        submission: const ComposerSubmission(
          text: 'Hello',
          mentions: [],
          attachments: [],
        ),
      );
      Object? failed;
      final refused = submitted.then<void>(
        (_) {},
        onError: (Object e) => failed = e,
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(failed, isNull, reason: 'the dialog is still open');
      expect(find.text(l10n.runSettingsDialogTitle), findsOneWidget);

      await tester.tap(find.text(l10n.cancel));
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await refused;
      expect(failed, isA<RunSettingsMissingException>());
      expect(find.text(l10n.runSettingsDialogTitle), findsNothing);
      expect(sender.sentContent, isNull);
    });

    testWidgets('a send refused in a stopped child whose tree is full says '
        'so, and the submit throws so the draft stays', (tester) async {
      final sender = await pumpRoom(tester);
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      sender.sendError = const AgentBusRefusedException(
        'server words: tree full',
        kind: AgentBusRefusal.rosterFullKind,
      );
      final bar = tester.state<ConsumerState<SpaceInputBar>>(
        find.byType(SpaceInputBar),
      );
      await expectLater(
        submitSpaceComposer(
          ref: bar.ref,
          context: bar.context,
          spaceId: 'ch-1',
          conversationId: 'conv-1',
          submission: const ComposerSubmission(
            text: 'pick this back up',
            mentions: [],
            attachments: [],
          ),
        ),
        throwsA(isA<AgentBusRefusedException>()),
      );
      await tester.pump();
      expect(find.text(l10n.refusalAgentRosterFull), findsOneWidget);
      expect(find.textContaining('server words'), findsNothing);
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('a send refused because the tree is archived says to '
        'unarchive it, and the submit throws so the draft stays', (
      tester,
    ) async {
      final sender = await pumpRoom(tester);
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      sender.sendError = RemoteRpcException(-32000, 'server words: archived', {
        'kind': 'conversation_archived',
      });
      final bar = tester.state<ConsumerState<SpaceInputBar>>(
        find.byType(SpaceInputBar),
      );
      await expectLater(
        submitSpaceComposer(
          ref: bar.ref,
          context: bar.context,
          spaceId: 'ch-1',
          conversationId: 'conv-1',
          submission: const ComposerSubmission(
            text: 'pick this back up',
            mentions: [],
            attachments: [],
          ),
        ),
        throwsA(isA<RemoteRpcException>()),
      );
      await tester.pump();
      expect(find.text(l10n.refusalConversationArchived), findsOneWidget);
      expect(find.textContaining('server words'), findsNothing);
      expect(sender.sentContent, isNull);
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(seconds: 1));
    });

    testWidgets('a send refused because the workspace cannot run the model '
        'says so and opens the picker; a pick sends the draft again', (
      tester,
    ) async {
      RunSettings? written;
      final sender = await pumpRoom(
        tester,
        extra: [
          conversationRunSettingsWriteProvider.overrideWithValue(({
            required workspaceId,
            required conversationId,
            runSettings,
          }) async {
            written = runSettings;
            return false;
          }),
        ],
      );
      tester.view.physicalSize = const Size(900, 800);
      await tester.pump();
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      sender.sendError = RemoteRpcException(-32000, 'server words', {
        'kind': 'run_settings_unavailable',
      });
      final bar = tester.state<ConsumerState<SpaceInputBar>>(
        find.byType(SpaceInputBar),
      );
      final submitted = submitSpaceComposer(
        ref: bar.ref,
        context: bar.context,
        spaceId: 'ch-1',
        conversationId: 'conv-1',
        submission: const ComposerSubmission(
          text: 'Hello',
          mentions: [],
          attachments: [],
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      expect(find.text(l10n.refusalRunSettingsUnavailable), findsOneWidget);
      expect(find.text(l10n.runSettingsDialogTitle), findsOneWidget);
      expect(sender.sentContent, isNull);

      // The list row (the chip and the dialog's summary say it too).
      await tester.tap(find.text('Claude X').last);
      await tester.pump();
      await tester.tap(find.text(l10n.apply));
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
      await submitted;
      expect(written?.modelId, 'claude-x');
      expect(sender.sentContent, 'Hello');
      await tester.pump(const Duration(seconds: 6));
      await tester.pump(const Duration(seconds: 1));
    });

    final liveRun = AgentRunLog(
      id: 'run-1',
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
        final sender = await pumpRoom(tester, activeRuns: [liveRun]);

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
      final sender = await pumpRoom(tester, activeRuns: [liveRun]);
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
        activeRuns: [
          liveRun,
          AgentRunLog(
            id: 'run-2',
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

    testWidgets('an @ mid-run queues behind the running agent too', (
      tester,
    ) async {
      final sender = await pumpRoom(tester, activeRuns: [liveRun]);

      await typeAndSend(tester, '@scout take a look');

      expect(sender.steeredContent, '@scout take a look');
      expect(sender.sentContent, isNull);
    });

    testWidgets('does not show mentions when no @ in text', (tester) async {
      tester.view.physicalSize = const Size(800, 400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._composer(),
            ..._people,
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

      expect(find.text('grace'), findsNothing);
    });

    testWidgets('mention partial filter works', (tester) async {
      tester.view.physicalSize = const Size(800, 400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            ..._composer(),
            ..._people,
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

      await tester.enterText(find.byType(CcTextField), '@Gr');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('grace'), findsOneWidget);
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
            ..._composer(),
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

  group('a child conversation', () {
    final created = DateTime.utc(2026, 12, 1);
    final child = Conversation(
      id: 'conv-1',
      workspaceId: 'ws-1',
      spaceId: 'ch-1',
      title: 'Scout the API',
      createdAt: created,
      updatedAt: created,
      parentConversationId: 'root-1',
      spawnDepth: 1,
      subAgentState: SubAgentState.idle,
      task: 'Map the endpoints.',
    );

    Future<_RecordingMessagingPort> pumpChild(
      WidgetTester tester, {
      TextDirection textDirection = TextDirection.ltr,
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
            ..._composer(conversations: [child]),
            spacesProvider.overrideWithValue(const AsyncData([])),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
            messagingServiceProvider.overrideWithValue(sender),
            conversationActiveRunsProvider((
              workspaceId: 'ws-1',
              conversationId: 'conv-1',
            )).overrideWith((ref) => Stream.value(const <AgentRunLog>[])),
          ],
          child: CcTheme(
            data: CcThemeData.light(),
            child: MaterialApp(
              localizationsDelegates: appLocalizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              home: Directionality(
                textDirection: textDirection,
                child: const Scaffold(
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
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      return sender;
    }

    for (final direction in TextDirection.values) {
      testWidgets('offers no mode selector, and its composer sends to the '
          'child (${direction.name})', (tester) async {
        final sender = await pumpChild(tester, textDirection: direction);

        expect(find.byType(ModeDropdown), findsNothing);
        expect(find.byType(ModeEnforcementBadge), findsNothing);

        await tester.enterText(find.byType(CcTextField), 'Also check auth');
        await tester.pump();
        await tester.tap(find.byIcon(AppIcons.arrowUp));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        expect(sender.sentContent, 'Also check auth');
        expect(sender.sentConversationId, 'conv-1');
      });
    }
  });
}
