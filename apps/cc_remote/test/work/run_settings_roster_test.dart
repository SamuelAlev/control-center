@TestOn('browser')
library;

import 'package:cc_domain/cc_domain.dart' show MessageDto, TicketDto;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/conversation_wakes_repository.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_remote/conversation_drafts.dart';
import 'package:cc_remote/conversation_feed.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_remote/run_settings_providers.dart';
import 'package:cc_remote/widgets/conversation_progress/progress_roster.dart';
import 'package:cc_remote/widgets/messaging/agent_message_row.dart';
import 'package:cc_remote/widgets/run_settings/conversation_run_settings_chip.dart';
import 'package:cc_remote/widgets/ticket_detail_body.dart';
import 'package:cc_remote/work_providers.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'work_test_host.dart';

const _key = (workspaceId: ws, spaceId: 's1', conversationId: 'c1');

/// The composer draft the chip shows its failures on.
final _draft = ConversationDraft();
const _scope = (workspaceId: ws, spaceId: 's1', conversationId: 'c1');

final _models = {
  'models': [
    {
      'adapter_id': 'claude_code',
      'adapter_name': 'Claude Code',
      'model_id': 'claude-sonnet-4-5',
      'name': 'Claude Sonnet 4.5',
      'effort_levels': [
        {'id': 'low', 'label': 'Low'},
        {'id': 'high', 'label': 'High'},
      ],
      'default_effort': 'low',
    },
    {
      'adapter_id': 'harness',
      'adapter_name': 'Harness',
      'model_id': 'gpt-5',
      'name': 'GPT-5',
    },
  ],
  'failed_lanes': <Object>[],
};

Conversation _conversation({RunSettings? settings}) => Conversation(
  id: 'c1',
  workspaceId: ws,
  spaceId: 's1',
  title: 'Checkout',
  runSettings: settings,
  createdAt: DateTime.utc(2026, 12),
  updatedAt: DateTime.utc(2026, 12),
);

Conversation _child(
  String id,
  String title, {
  SubAgentState state = SubAgentState.running,
  String parent = 'c1',
  int minute = 0,
}) => Conversation(
  id: id,
  workspaceId: ws,
  spaceId: 's1',
  title: title,
  parentConversationId: parent,
  spawnDepth: 1,
  subAgentState: state,
  task: 'Read the checkout tests',
  runSettings: RunSettings(
    adapterId: 'claude_code',
    modelId: 'claude-sonnet-4-5',
    effort: 'high',
  ),
  createdAt: DateTime.utc(2026, 12, 1, 0, minute),
  updatedAt: DateTime.utc(2026, 12),
);

void main() {
  late AppLocalizations l;
  WorkRpcHost? host;
  WorkRpcHost rpc() => host ??= WorkRpcHost();

  setUpAll(() async => l = await english());
  setUp(() {
    host = null;
    SharedPreferences.setMockInitialValues({});
  });
  tearDown(() => host?.close());

  Future<void> pumpChip(
    WidgetTester tester, {
    RunSettings? own,
    RunSettings? workspaceDefault,
    TextDirection? direction,
    Map<String, Object> listing = const {},
    Widget? child,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    rpc().answer = (op, args) => op == 'runModels.list'
        ? (listing.isEmpty ? _models : listing)
        : const {'ok': true};
    await pumpWork(
      tester,
      child ?? ConversationRunSettingsChip(settingsKey: _key, draft: _draft),
      direction: direction,
      overrides: [
        ...workOverrides(rpc()),
        sharedPrefsProvider.overrideWithValue(prefs),
        remoteConversationsProvider(
          's1',
        ).overrideWith((ref) => Stream.value([_conversation(settings: own)])),
        phoneWorkspaceDefaultRunSettingsProvider(
          ws,
        ).overrideWith((ref) => Stream.value(workspaceDefault)),
      ],
    );
  }

  test('what a send uses: own, then last pick, then the workspace default; '
      'a pending pick is written first', () {
    final own = RunSettings(adapterId: 'harness', modelId: 'gpt-5');
    final last = RunSettings(adapterId: 'claude_code', modelId: 'opus');
    final fallback = RunSettings(adapterId: 'harness', modelId: 'mini');
    PhoneConversationRunSettings at({
      RunSettings? mine,
      RunSettings? pick,
      RunSettings? def,
      bool loaded = true,
    }) => PhoneConversationRunSettings(
      own: mine,
      lastPick: pick,
      workspaceDefault: def,
      options: null,
      loaded: loaded,
    );
    final setOwn = at(mine: own, pick: last, def: fallback);
    expect(setOwn.effective, own);
    expect(setOwn.pending, isNull);
    final picked = at(pick: last, def: fallback);
    expect(picked.effective, last);
    expect(picked.pending, last);
    expect(picked.usesWorkspaceDefault, isFalse);
    final defaulted = at(def: fallback);
    expect(defaulted.effective, fallback);
    expect(defaulted.usesWorkspaceDefault, isTrue);
    expect(at().effective, isNull);
    expect(at(loaded: false).loaded, isFalse);
  });

  testWidgets('with no model anywhere the chip asks for one', (tester) async {
    await pumpChip(tester);
    expect(find.text(l.runSettingsPickModel), findsOneWidget);
  });

  testWidgets('the workspace default shows marked as the default', (
    tester,
  ) async {
    await pumpChip(
      tester,
      workspaceDefault: RunSettings(adapterId: 'harness', modelId: 'gpt-5'),
    );
    expect(find.text('GPT-5'), findsOneWidget);
    expect(find.text(l.runSettingsDefaultMarker), findsOneWidget);
  });

  testWidgets('the sheet groups models by lane, picks an effort and writes '
      'the conversation', (tester) async {
    await pumpChip(tester, direction: TextDirection.rtl);
    await tapLabel(tester, l.runSettingsPickModel);
    expect(find.text('Claude Code'), findsOneWidget);
    expect(find.text('Harness'), findsOneWidget);
    expect(find.text(l.runSettingsWorkspaceDefault), findsOneWidget);
    expect(find.text(l.runSettingsNoWorkspaceDefault), findsOneWidget);
    await tapLabel(tester, 'Claude Sonnet 4.5');
    expect(find.text(l.runSettingsEffort), findsOneWidget);
    await tapLabel(tester, 'High');
    await tapLabel(tester, l.save);
    expect(rpc().ops, ['conversation.setRunSettings']);
    expect(rpc().sent.single.args, {
      'workspace_id': ws,
      'conversation_id': 'c1',
      'run_settings': {
        'adapter_id': 'claude_code',
        'model_id': 'claude-sonnet-4-5',
        'effort': 'high',
      },
    });
    final prefs = await SharedPreferences.getInstance();
    expect(prefs.getString(lastRunSettingsPickKey(ws)), isNotNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a workspace default the lanes no longer list is not offered, '
      'and the sheet saves only a model', (tester) async {
    await pumpChip(
      tester,
      workspaceDefault: RunSettings(adapterId: 'harness', modelId: 'gone'),
    );
    await tapLabel(tester, 'gone');
    expect(find.text(l.runSettingsWorkspaceDefault), findsNothing);
    CcButton save() => tester.widget<CcButton>(
      find.ancestor(of: find.text(l.save), matching: find.byType(CcButton)),
    );
    expect(save().onPressed, isNull);
    await tapLabel(tester, 'GPT-5');
    expect(save().onPressed, isNotNull);
  });

  testWidgets('after the server refused the workspace default the sheet '
      'does not offer it', (tester) async {
    await pumpChip(
      tester,
      // Listed, but this server just refused to run it.
      workspaceDefault: RunSettings(adapterId: 'harness', modelId: 'gpt-5'),
      child: Consumer(
        builder: (context, ref, _) => CcButton(
          onPressed: () => openConversationRunSettings(
            context: context,
            ref: ref,
            key: _key,
            onError: (_) {},
            defaultRefused: true,
          ),
          child: const Text('open'),
        ),
      ),
    );
    await tapLabel(tester, 'open');
    expect(find.text(l.runSettingsTitle), findsWidgets);
    expect(find.text(l.runSettingsWorkspaceDefault), findsNothing);
  });

  testWidgets('a model saved after a refusal clears the refusal from the '
      'draft; another failure shown since stays', (tester) async {
    final draft = ConversationDraft();
    addTearDown(draft.dispose);
    const refusal = 'run_settings_unavailable';
    await pumpChip(
      tester,
      // The composer's chip keeps the conversation's settings watched.
      child: Column(
        children: [
          ConversationRunSettingsChip(settingsKey: _key, draft: draft),
          Consumer(
            builder: (context, ref, _) => CcButton(
              onPressed: () => pickRunSettingsForDraft(
                context: context,
                ref: ref,
                key: _key,
                draft: draft,
                refusal: refusal,
              ),
              child: const Text('open'),
            ),
          ),
        ],
      ),
    );
    draft.error = refusal;
    await tapLabel(tester, 'open');
    await tapLabel(tester, 'GPT-5');
    await tapLabel(tester, l.save);
    expect(draft.error, isNull);

    draft.error = StateError('upload failed');
    await tapLabel(tester, 'open');
    await tapLabel(tester, 'GPT-5');
    await tapLabel(tester, l.save);
    expect(draft.error, isA<StateError>());

    // Dismissed: the refusal still holds.
    draft.error = refusal;
    await tapLabel(tester, 'open');
    await tapLabel(tester, l.cancel);
    expect(draft.error, refusal);
  });

  testWidgets('a model picked from the chip after a refused retry clears '
      'the refusal under the composer', (tester) async {
    final draft = ConversationDraft();
    addTearDown(draft.dispose);
    await pumpChip(
      tester,
      child: ConversationRunSettingsChip(settingsKey: _key, draft: draft),
    );
    // The failed turn's Retry put the server's refusal on the draft.
    draft.error = RemoteRpcException(-32602, 'refused', {
      'kind': 'run_settings_unavailable',
      'source': 'conversation',
    });
    await tester.tap(find.byType(ConversationRunSettingsChip));
    await tester.pumpAndSettle();
    await tapLabel(tester, 'GPT-5');
    await tapLabel(tester, l.save);
    expect(draft.error, isNull);
  });

  testWidgets('a last pick on a lane whose list failed is kept while other '
      'lanes list models', (tester) async {
    SharedPreferences.setMockInitialValues({
      lastRunSettingsPickKey(ws):
          '{"adapter_id":"claude_code","model_id":"claude-opus-4-5"}',
    });
    await pumpChip(
      tester,
      listing: {
        'models': [
          {'adapter_id': 'harness', 'model_id': 'gpt-5', 'name': 'GPT-5'},
        ],
        'failed_lanes': [
          {'adapter_id': 'claude_code', 'adapter_name': 'Claude Code'},
        ],
      },
    );
    expect(find.text('claude-opus-4-5'), findsOneWidget);
    expect(find.text(l.runSettingsPickModel), findsNothing);
  });

  testWidgets('a model without levels shows no effort control', (tester) async {
    await pumpChip(tester);
    await tapLabel(tester, l.runSettingsPickModel);
    await tapLabel(tester, 'GPT-5');
    expect(find.text(l.runSettingsEffort), findsNothing);
  });

  Future<void> pumpRoster(
    WidgetTester tester,
    List<Conversation> conversations, {
    TextDirection? direction,
    List<Override> extra = const [],
  }) async {
    rpc().answer = (op, args) => switch (op) {
      'runModels.list' => _models,
      _ => const {'ok': true},
    };
    await pumpWork(
      tester,
      const ProgressRoster(scope: _scope),
      direction: direction,
      overrides: [
        ...workOverrides(rpc()),
        remoteConversationsProvider('s1').overrideWith(
          (ref) => Stream.value([_conversation(), ...conversations]),
        ),
        ...extra,
      ],
    );
  }

  WakeView wake(String child, WakeState state, String reason) => WakeView(
    id: 'w-$child',
    workspaceId: ws,
    spaceId: 's1',
    conversationId: child,
    reason: WakeReason.peerMessage,
    origin: 'agent-message',
    headline: 'From parent',
    state: state,
    stateReason: reason,
    lane: WakeLane.values.first,
    notBefore: DateTime.utc(2026, 12),
    createdAt: DateTime.utc(2026, 12),
    canRelease: true,
  );

  testWidgets('an idle child whose wake waits says waiting and why; a held '
      'one says held', (tester) async {
    await pumpRoster(
      tester,
      [
        _child('k1', 'Scout', state: SubAgentState.idle),
        _child('k2', 'Fixer', state: SubAgentState.idle, minute: 1),
      ],
      extra: [
        phoneConversationWakesProvider((
          workspaceId: ws,
          conversationId: 'k1',
        )).overrideWith(
          (ref) =>
              Stream.value([wake('k1', WakeState.pending, 'budget_blocked')]),
        ),
        phoneConversationWakesProvider((
          workspaceId: ws,
          conversationId: 'k2',
        )).overrideWith(
          (ref) => Stream.value([wake('k2', WakeState.held, 'stopped')]),
        ),
      ],
    );
    expect(find.text(l.childStateWaiting), findsOneWidget);
    expect(find.textContaining(l.wakeKindBudgetBlocked), findsOneWidget);
    expect(find.text(l.childStateHeld), findsOneWidget);
    expect(find.text(l.progressSubAgentIdle), findsNothing);
  });

  testWidgets('no child conversations says so', (tester) async {
    await pumpRoster(tester, const []);
    expect(find.text(l.progressNoChildConversations), findsOneWidget);
  });

  testWidgets('lists the conversation\'s children from the conversation '
      'watch, oldest first, and not a grandchild or another root\'s child', (
    tester,
  ) async {
    await pumpRoster(tester, [
      _child('k2', 'Write the fix', minute: 2),
      _child('k1', 'Scout the API', minute: 1),
      _child('g1', 'Grandchild', parent: 'k1'),
      _child('o1', 'Other root child', parent: 'c9'),
    ]);
    expect(find.text('Scout the API'), findsOneWidget);
    expect(find.text('Write the fix'), findsOneWidget);
    expect(find.text('Grandchild'), findsNothing);
    expect(find.text('Other root child'), findsNothing);
    expect(
      tester.getTopLeft(find.text('Scout the API')).dy,
      lessThan(tester.getTopLeft(find.text('Write the fix')).dy),
    );
  });

  testWidgets('a running child: title, state, model · effort, task and Stop '
      'calls conversation.stopChildRun', (tester) async {
    await pumpRoster(tester, [
      _child('k1', 'Scout the API'),
    ], direction: TextDirection.rtl);
    expect(find.text('Scout the API'), findsOneWidget);
    expect(find.text(l.progressRunning), findsOneWidget);
    expect(find.text('Claude Sonnet 4.5 · High'), findsOneWidget);
    expect(find.text('Read the checkout tests'), findsOneWidget);
    await tapLabel(tester, l.progressStopSubAgent);
    expect(
      find.text(l.progressStopChildTitle('Scout the API')),
      findsOneWidget,
    );
    await tapLabel(tester, l.progressStopSubAgent);
    expect(rpc().ops, ['conversation.stopChildRun']);
    expect(rpc().sent.single.args, {
      'workspace_id': ws,
      'conversation_id': 'k1',
    });
    expect(tester.takeException(), isNull);
  });

  testWidgets('an idle child offers Close, not Stop; Close confirms and '
      'calls conversation.closeChild', (tester) async {
    await pumpRoster(tester, [
      _child('k1', 'Scout the API', state: SubAgentState.idle),
    ], direction: TextDirection.rtl);
    expect(find.text(l.progressStopSubAgent), findsNothing);
    await tapLabel(tester, l.progressCloseChild);
    expect(
      find.text(l.progressCloseChildTitle('Scout the API')),
      findsOneWidget,
    );
    expect(find.text(l.progressCloseChildBody), findsOneWidget);
    await tapLabel(tester, l.progressCloseChild);
    expect(rpc().ops, ['conversation.closeChild']);
    expect(rpc().sent.single.args, {
      'workspace_id': ws,
      'conversation_id': 'k1',
    });
    expect(tester.takeException(), isNull);
  });

  testWidgets('a running child offers Stop and Close side by side on a '
      'narrow phone', (tester) async {
    tester.view.physicalSize = const Size(320, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpRoster(tester, [_child('k1', 'Scout the API')]);
    expect(find.text(l.progressStopSubAgent), findsOneWidget);
    expect(find.text(l.progressCloseChild), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a stopped child is dimmed and offers no Stop or Close', (
    tester,
  ) async {
    await pumpRoster(tester, [
      _child('k1', 'Scout the API', state: SubAgentState.stopped),
    ]);
    expect(find.text(l.progressSubAgentStopped), findsOneWidget);
    expect(find.text(l.progressStopSubAgent), findsNothing);
    expect(find.text(l.progressCloseChild), findsNothing);
    final opacity = tester.widget<Opacity>(
      find
          .ancestor(
            of: find.text('Scout the API'),
            matching: find.byType(Opacity),
          )
          .first,
    );
    expect(opacity.opacity, lessThan(1));
  });

  testWidgets('a message between agents names each end by its '
      'conversation\'s title, "Agent" when unknown; a long report folds', (
    tester,
  ) async {
    final report = List.generate(8, (i) => 'Line $i').join('\n');
    await pumpWork(
      tester,
      Column(
        children: [
          AgentMessageRow(
            message: MessageDto(
              id: 'm1',
              content: 'Which file holds the cart?',
              senderId: 'k1',
              senderType: 'agent',
              messageType: 'agent_message',
              spaceId: 's1',
              conversationId: 'c1',
              metadata: const {'from': 'k1', 'to': 'c1', 'kind': 'question'},
            ),
          ),
          AgentMessageRow(
            message: MessageDto(
              id: 'm2',
              content: report,
              senderId: 'gone',
              senderType: 'agent',
              messageType: 'agent_message',
              spaceId: 's1',
              conversationId: 'c1',
              metadata: const {'from': 'gone', 'to': 'c1', 'kind': 'report'},
            ),
          ),
        ],
      ),
      direction: TextDirection.rtl,
      overrides: [
        ...workOverrides(rpc()),
        remoteConversationsProvider('s1').overrideWith(
          (ref) =>
              Stream.value([_conversation(), _child('k1', 'Scout the API')]),
        ),
      ],
    );
    expect(find.text(l.agentMessageKindQuestion), findsOneWidget);
    expect(find.text(l.agentMessageKindReport), findsOneWidget);
    expect(find.text('Scout the API'), findsOneWidget);
    expect(find.text('Checkout'), findsNWidgets(2));
    expect(find.text(l.agent), findsOneWidget);
    expect(find.text('Which file holds the cart?'), findsOneWidget);
    await tapLabel(tester, l.agentMessageShowMore);
    expect(find.text(l.agentMessageShowLess), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a ticket offers Start with AI, or opens its conversation', (
    tester,
  ) async {
    var started = 0;
    Widget body(String? conversationId, {String? spaceId = 's1'}) =>
        TicketDetailBody(
          ticket: TicketDto(
            id: 't1',
            key: 'SHOP-1',
            title: 'Cart totals are wrong',
            status: 'todo',
            priority: 'medium',
            provider: 'internal',
            workspaceId: ws,
            spaceId: spaceId,
            conversationId: conversationId,
          ),
          assigneeName: 'Ada',
          workspaceId: ws,
          acting: false,
          canWrite: true,
          onStatusChanged: (_) {},
          onChooseAssignee: () {},
          onStartWithAi: () => started++,
        );
    await pumpWork(
      tester,
      body(null),
      overrides: workOverrides(rpc()),
      scroll: false,
    );
    await tapLabel(tester, l.ticketStartWithAi);
    expect(started, 1);
    await pumpWork(
      tester,
      body('c7'),
      overrides: workOverrides(rpc()),
      scroll: false,
    );
    expect(find.text(l.ticketStartWithAi), findsNothing);
    await tapLabel(tester, l.ticketOpenAiConversation);
    expect(find.textContaining('Opened'), findsOneWidget);

    // A ticket that belongs to no space cannot be started, and says why.
    await pumpWork(
      tester,
      body(null, spaceId: null),
      overrides: workOverrides(rpc()),
      scroll: false,
    );
    expect(find.text(l.ticketStartNoSpace), findsOneWidget);
    await tapLabel(tester, l.ticketStartWithAi);
    expect(started, 1);
  });
}
