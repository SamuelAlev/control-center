import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/services/active_stream_registry.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_update.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/agent_turn.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/turn_findings_chip.dart';
import 'package:control_center/features/messaging/providers/active_runs_providers.dart';
import 'package:control_center/features/messaging/providers/live_turn_providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/github_user_avatar.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Message _msg({String content = 'Answer here'}) => Message(
  id: 't1',
  spaceId: 'c1',
  conversationId: 'c1',
  senderId: 'main',
  senderType: SenderType.agent,
  content: content,
  messageType: MessageType.agentTurn,
  metadata: const {'modelLabel': 'Architect'},
  createdAt: DateTime(2024),
);

Widget _wrap(Widget child) => SingleChildScrollView(
  child: CcTheme(data: CcThemeData.light(), child: child),
);

class _TestActiveWorkspaceNotifier extends ActiveWorkspaceIdNotifier {
  _TestActiveWorkspaceNotifier(this._id);
  final String? _id;
  @override
  String? build() => _id;
}

void main() {
  testWidgets('flat turn renders name header and answer, no avatar', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeStreamRegistryProvider.overrideWithValue(
            ActiveStreamRegistry(),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: _wrap(AgentTurn(message: _msg(), codeFont: 'monospace')),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Name-only header present, answer body renders, no avatar (flat turn).
    expect(find.text('Architect'), findsOneWidget);
    expect(find.text('Answer here'), findsOneWidget);
    expect(find.byType(GitHubUserAvatar), findsNothing);
  });

  testWidgets('timestamp, totals, thumbs and actions share one line, and the '
      'controls drop together when the column is narrow', (tester) async {
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    tester.view.devicePixelRatio = 1.0;
    final done = _msg().copyWith(
      metadata: const {
        'outcome': 'completed',
        'turn': {
          'durationMs': 533000,
          'costMicros': 2850000,
          'totalTokens': 5632500,
        },
        'streamComplete': true,
      },
    );

    TestGesture? mouse;
    Future<void> pumpAt(double width) async {
      tester.view.physicalSize = Size(width, 400);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeStreamRegistryProvider.overrideWithValue(
              ActiveStreamRegistry(),
            ),
          ],
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: _wrap(AgentTurn(message: done, codeFont: 'monospace')),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
      // One mouse for the whole test: a second pointer added under the same
      // device while the first is still down trips the mouse tracker.
      var gesture = mouse;
      if (gesture == null) {
        gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
        await gesture.addPointer(location: Offset.zero);
        addTearDown(gesture.removePointer);
        mouse = gesture;
      }
      await gesture.moveTo(tester.getCenter(find.text('Answer here')));
      await tester.pumpAndSettle();
    }

    final totals = find.textContaining('5.6M tok');

    await pumpAt(800);
    expect(totals, findsOneWidget);
    final wideLine = tester.getRect(totals).center.dy;
    expect(
      tester.getRect(find.byIcon(AppIcons.thumbsUp)).center.dy,
      closeTo(wideLine, 1),
    );
    expect(
      tester.getRect(find.byIcon(AppIcons.copy)).center.dy,
      closeTo(wideLine, 1),
    );

    await pumpAt(260);
    expect(tester.takeException(), isNull);
    final narrowLine = tester.getRect(totals).center.dy;
    final thumbs = tester.getRect(find.byIcon(AppIcons.thumbsUp)).center.dy;
    expect(thumbs, greaterThan(narrowLine + 10));
    expect(
      tester.getRect(find.byIcon(AppIcons.copy)).center.dy,
      closeTo(thumbs, 1),
    );
  });

  testWidgets('a turn that records no model reads as plain "Assistant"', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    // A row from before turns carried their model: the sender is an old id
    // that happens to read as a handle, and still names nobody.
    final old = Message(
      id: 't-old',
      spaceId: 'c1',
      conversationId: 'c1',
      senderId: 'reviewer',
      senderType: SenderType.agent,
      content: 'Answer here',
      messageType: MessageType.agentTurn,
      createdAt: DateTime(2024),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeStreamRegistryProvider.overrideWithValue(
            ActiveStreamRegistry(),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: _wrap(AgentTurn(message: old, codeFont: 'monospace')),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Assistant'), findsOneWidget);
    expect(find.textContaining('reviewer'), findsNothing);
  });

  testWidgets('collapseHeader omits the name header but keeps the answer', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeStreamRegistryProvider.overrideWithValue(
            ActiveStreamRegistry(),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: _wrap(
              AgentTurn(
                message: _msg(),
                codeFont: 'monospace',
                collapseHeader: true,
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    // Consecutive same-sender turn: name is suppressed, answer still shows.
    expect(find.text('Architect'), findsNothing);
    expect(find.text('Answer here'), findsOneWidget);
  });

  group('pending turn', () {
    /// A turn whose row has landed but which has streamed nothing yet: empty
    /// content, `streamComplete: false`, no outcome.
    Message pending() => Message(
      id: 'run-1',
      spaceId: 'c1',
      conversationId: 'c1',
      senderId: 'main',
      senderType: SenderType.agent,
      content: '',
      messageType: MessageType.agentTurn,
      metadata: const {'modelLabel': 'Architect', 'streamComplete': false},
      createdAt: DateTime(2024),
    );

    AgentRunLog run(String id) => AgentRunLog(
      id: id,
      workspaceId: 'ws-1',
      conversationId: 'c1',
      startedAt: DateTime(2024),
      status: RunStatus.running,
    );

    Future<void> pumpWithRuns(
      WidgetTester tester,
      List<AgentRunLog> activeRuns, {
      Message? persisted,
    }) async {
      tester.view.physicalSize = const Size(800, 400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            messageDetailProvider(
              'run-1',
            ).overrideWith((ref) => Stream.value(persisted)),
            activeStreamRegistryProvider.overrideWithValue(
              ActiveStreamRegistry(),
            ),
            activeWorkspaceIdProvider.overrideWith(
              () => _TestActiveWorkspaceNotifier('ws-1'),
            ),
            conversationActiveRunsProvider((
              workspaceId: 'ws-1',
              conversationId: 'c1',
            )).overrideWith((ref) => Stream.value(activeRuns)),
          ],
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: _wrap(AgentTurn(message: pending(), codeFont: 'monospace')),
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 300));
    }

    testWidgets('shows the working line while its run is still open', (
      tester,
    ) async {
      // The relay stays silent until the first segment, so `isLive` is false
      // here. Without the run-log fallback the body collapsed to nothing and
      // the turn read as a bare name + timestamp.
      await pumpWithRuns(tester, [run('run-1')]);

      expect(find.text('Thinking…'), findsOneWidget);
    });

    testWidgets('stays blank when no run is open for it', (tester) async {
      // A turn stranded by a server restart keeps `streamComplete: false`
      // forever; it must not shimmer "Thinking…" for eternity.
      await pumpWithRuns(tester, const []);

      expect(find.text('Thinking…'), findsNothing);
    });

    testWidgets('another agent\'s open run does not make this turn pending', (
      tester,
    ) async {
      // A run log's id IS its own turn's message id, so a different run in the
      // same conversation must not light this bubble up.
      await pumpWithRuns(tester, [run('some-other-run')]);

      expect(find.text('Thinking…'), findsNothing);
    });

    testWidgets('recovers a cached placeholder after the run has ended', (
      tester,
    ) async {
      await pumpWithRuns(
        tester,
        const [],
        persisted: Message(
          id: 'run-1',
          spaceId: 'c1',
          conversationId: 'c1',
          senderId: 'main',
          senderType: SenderType.agent,
          content: 'I need your answer before changing the older tests.',
          messageType: MessageType.agentTurn,
          createdAt: DateTime(2024),
          metadata: {
            'modelLabel': 'Architect',
            'streamComplete': true,
            'outcome': 'interrupted',
            'segments': encodeTranscript([
              TextSegment(
                text: 'I need your answer before changing the older tests.',
                startedAt: DateTime(2024),
                durationMs: 10,
              ),
            ]),
          },
        ),
      );

      expect(
        find.textContaining('I need your answer', findRichText: true),
        findsWidgets,
      );
      expect(find.text('Architect'), findsOneWidget);
      expect(find.text('agen'), findsNothing);
      expect(find.text('Thinking…'), findsNothing);
    });
  });

  testWidgets('completion replaces a watched unfinished detail', (
    tester,
  ) async {
    final unfinished = _msg(content: 'Partial answer').copyWith(
      metadata: const {'streamComplete': false, 'segments_elided': true},
    );
    final listed = ValueNotifier(unfinished);
    addTearDown(listed.dispose);
    var detail = unfinished;

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeStreamRegistryProvider.overrideWithValue(
            ActiveStreamRegistry(),
          ),
          messageDetailProvider(
            't1',
          ).overrideWith((ref) => Stream.value(detail)),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: _wrap(
              ValueListenableBuilder<Message>(
                valueListenable: listed,
                builder: (context, message, _) =>
                    AgentTurn(message: message, codeFont: 'monospace'),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Partial answer', findRichText: true), findsOneWidget);

    detail = unfinished.copyWith(
      content: 'Final answer',
      metadata: {
        'streamComplete': true,
        'segments': encodeTranscript([
          TextSegment(
            text: 'Final transcript after completion',
            startedAt: DateTime(2024),
            durationMs: 10,
          ),
        ]),
      },
    );
    // Rebuild below ProviderScope, as a feed emission does. Re-pumping the
    // entire app would let the scope be dirtied during its own rebuild.
    listed.value = detail.copyWith(
      metadata: const {'streamComplete': true, 'segments_elided': true},
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(
      find.text('Final transcript after completion', findRichText: true),
      findsOneWidget,
    );
    expect(find.text('Partial answer', findRichText: true), findsNothing);
  });

  testWidgets('live text survives list flushes and font changes', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    final registry = ActiveStreamRegistry();
    final started = DateTime.utc(2024);
    registry.register('t1', spaceId: 'c1');
    registry.apply(
      't1',
      SegmentOpened(0, TextSegment(text: 'Hel', startedAt: started)),
    );
    addTearDown(() async {
      if (registry.isActive('t1')) {
        await registry.unregister('t1');
      }
    });
    final host = GlobalKey<_LiveFlushHostState>();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeStreamRegistryProvider.overrideWithValue(registry),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: _wrap(_LiveFlushHost(key: host))),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.textContaining('Hel', findRichText: true), findsWidgets);

    // The feed row's stored text moved on. The open transcript did not.
    host.currentState!.show('Hello stored by the flush');
    await tester.pump();
    expect(find.textContaining('Hel', findRichText: true), findsWidgets);

    host.currentState!.show('Hello stored by the flush', font: 'serif');
    await tester.pump();
    expect(find.textContaining('Hel', findRichText: true), findsWidgets);
  });

  testWidgets('a persisted turn displays updated text on the same row', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 600);
    tester.view.devicePixelRatio = 1;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });
    final host = GlobalKey<_LiveFlushHostState>();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeStreamRegistryProvider.overrideWithValue(
            ActiveStreamRegistry(),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(body: _wrap(_LiveFlushHost(key: host))),
        ),
      ),
    );
    await tester.pump();

    expect(find.textContaining('Hel', findRichText: true), findsWidgets);

    host.currentState!.show('Hello, edited');
    await tester.pump();
    expect(
      find.textContaining('Hello, edited', findRichText: true),
      findsWidgets,
    );
  });

  testWidgets('renders inline Woke by chip and TurnFindingsChip when paired', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(800, 400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(() {
      tester.view.resetPhysicalSize();
      tester.view.resetDevicePixelRatio();
    });

    final wake = Message(
      id: 'wk-row',
      spaceId: 'c1',
      conversationId: 'c1',
      senderId: 'system',
      senderType: SenderType.system,
      content: 'Woke Architect',
      messageType: MessageType.system,
      metadata: const {
        'kind': 'wake',
        'wakeIds': ['w1', 'w2'],
        'wakeReason': 'schedule',
        'wakeHeadline': 'Nightly check',
        'wakeRunId': 't1',
        'wakeHandle': 'main',
      },
      createdAt: DateTime(2024),
    );
    final finding = Message(
      id: 'rn-1',
      spaceId: 'c1',
      conversationId: 'c1',
      senderId: 'main',
      senderType: SenderType.agent,
      content: 'Guard null input',
      messageType: MessageType.reviewNode,
      metadata: const {
        'nodeType': 'bug',
        'priority': 'p1',
        'confidence': 0.9,
        'status': 'resolved',
      },
      createdAt: DateTime(2024),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(
            () => _TestActiveWorkspaceNotifier('ws-1'),
          ),
          activeStreamRegistryProvider.overrideWithValue(
            ActiveStreamRegistry(),
          ),
        ],
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: _wrap(
              AgentTurn(
                message: _msg(),
                codeFont: 'monospace',
                wakeMessage: wake,
                reviewFindings: [finding],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.text('Woke by Schedule (+1)'), findsOneWidget);
    final tooltip = tester.widget<CcTooltip>(
      find.ancestor(
        of: find.text('Woke by Schedule (+1)'),
        matching: find.byType(CcTooltip),
      ),
    );
    expect(tooltip.message, 'Nightly check');
    expect(find.byType(TurnFindingsChip), findsOneWidget);
    expect(find.text('1 bug · Resolved'), findsOneWidget);
  });
}

class _LiveFlushHost extends StatefulWidget {
  const _LiveFlushHost({super.key});

  @override
  State<_LiveFlushHost> createState() => _LiveFlushHostState();
}

class _LiveFlushHostState extends State<_LiveFlushHost> {
  String content = 'Hel';
  String font = 'monospace';

  void show(String next, {String? font}) {
    setState(() {
      content = next;
      if (font != null) {
        this.font = font;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return AgentTurn(
      message: Message(
        id: 't1',
        spaceId: 'c1',
        conversationId: 'c1',
        senderId: 'main',
        senderType: SenderType.agent,
        content: content,
        messageType: MessageType.agentTurn,
        metadata: const {'modelLabel': 'Architect', 'streamComplete': false},
        createdAt: DateTime(2024),
      ),
      codeFont: font,
    );
  }
}
