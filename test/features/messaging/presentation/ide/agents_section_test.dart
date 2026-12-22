import 'package:cc_data/cc_data.dart' show RpcChildConversationActions;
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/agents/domain/value_objects/agent_live_state.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/conversation_wakes_repository.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/messaging_tab_kinds.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/agent_roster_row.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/agent_run_target.dart';
import 'package:control_center/features/messaging/presentation/ide/panels/agents_section.dart';
import 'package:control_center/features/messaging/providers/conversation_run_tree_provider.dart';
import 'package:control_center/features/messaging/providers/conversation_work_providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/editor/editor_tab.dart';
import 'package:control_center/shared/editor/editor_tab_opener.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

const _key = (workspaceId: 'ws-1', conversationId: 'c-1');
final _t0 = DateTime.utc(2026, 7, 26);

Conversation _root() => Conversation(
  id: 'c-1',
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  title: 'Release prep',
  createdAt: _t0,
  updatedAt: _t0,
);

Conversation _child(
  String id,
  String title, {
  SubAgentState state = SubAgentState.idle,
  int minutes = 0,
}) => Conversation(
  id: id,
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  title: title,
  createdAt: _t0.add(Duration(minutes: minutes)),
  updatedAt: _t0,
  parentConversationId: 'c-1',
  spawnDepth: 1,
  subAgentState: state,
  task: 'Read the $title notes',
  runSettings: RunSettings(adapterId: 'openai', modelId: 'gpt-x'),
);

final _models = [
  RunModelOption(
    adapterId: 'anthropic',
    adapterName: 'Anthropic',
    modelId: 'claude-x',
    name: 'Claude X',
  ),
  RunModelOption(
    adapterId: 'openai',
    adapterName: 'OpenAI',
    modelId: 'gpt-x',
    name: 'GPT X',
  ),
];

/// Records stops of a child's run.
class _Actions extends RpcChildConversationActions {
  _Actions() : super(RemoteRpcClient(InProcessRpcChannel.pair().$2));

  final stopped = <String>[];

  @override
  Future<void> stopRun({
    required String workspaceId,
    required String conversationId,
  }) async {
    stopped.add('$workspaceId:$conversationId');
  }
}

typedef _Pumped = ({
  List<AgentRunTarget> opened,
  List<EditorTab> tabs,
  _Actions actions,
  List<Uri> visited,
});

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<_Pumped> pump(
    WidgetTester tester, {
    required List<Conversation> children,
    TextDirection textDirection = TextDirection.ltr,
    Map<String, List<WakeView>> wakes = const {},
  }) async {
    tester.view.physicalSize = const Size(600, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final opened = <AgentRunTarget>[];
    final tabs = <EditorTab>[];
    final visited = <Uri>[];
    final actions = _Actions();
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, _) => Directionality(
            textDirection: textDirection,
            child: CcToastScope(
              child: EditorTabOpenerScope(
                opener: EditorTabOpener(tabs.add),
                child: Scaffold(
                  body: SingleChildScrollView(
                    child: AgentsSection(
                      spaceId: 'sp-1',
                      conversationId: 'c-1',
                      workspaceId: 'ws-1',
                      onOpenAgentRun: opened.add,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        GoRoute(
          path: '/workspaces/:ws/observability/runs',
          builder: (context, state) {
            visited.add(state.uri);
            return const SizedBox.shrink();
          },
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appPreferencesProvider.overrideWithValue(AppPreferences.inMemory({})),
          childConversationActionsProvider.overrideWithValue(actions),
          conversationRunTreeProvider(_key).overrideWithValue(
            const AsyncData([
              RunTreeNode(
                runId: 'run-main',
                runRole: RunRole.agent,
                label: 'main work',
                status: AgentLiveState.idle,
                turnCount: 1,
                children: [],
              ),
            ]),
          ),
          runModelOptionsProvider('ws-1').overrideWith((ref) async => _models),
          for (final MapEntry(key: child, value: list) in wakes.entries)
            conversationWakesProvider((
              workspaceId: 'ws-1',
              conversationId: child,
            )).overrideWith((ref) => Stream.value(list)),
          spaceConversationsProvider(
            'sp-1',
          ).overrideWith((ref) => Stream.value([_root(), ...children])),
          workspaceDefaultRunSettingsProvider('ws-1').overrideWith(
            (ref) => Stream.value(
              RunSettings(adapterId: 'anthropic', modelId: 'claude-x'),
            ),
          ),
        ],
        child: MaterialApp.router(
          routerConfig: router,
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          builder: (context, child) => CcTheme(
            data: CcThemeData.light(),
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    );
    // A working child's dot pulses, so the frame never settles: pump enough
    // for the streams and the model list to land.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
    return (opened: opened, tabs: tabs, actions: actions, visited: visited);
  }

  testWidgets('the conversation comes first on its own model, then each '
      'child, oldest first, with its model and task', (tester) async {
    await pump(
      tester,
      children: [
        _child('k-2', 'Write tests', minutes: 5),
        _child('k-1', 'Scout the API', state: SubAgentState.running),
      ],
    );

    expect(find.text('Release prep'), findsOneWidget);
    expect(find.text('Claude X'), findsOneWidget);
    expect(find.text('GPT X'), findsNWidgets(2));
    expect(find.text('Read the Scout the API notes'), findsOneWidget);
    final rootY = tester.getTopLeft(find.text('Release prep')).dy;
    final firstY = tester.getTopLeft(find.text('Scout the API')).dy;
    final secondY = tester.getTopLeft(find.text('Write tests')).dy;
    expect(rootY, lessThan(firstY));
    expect(firstY, lessThan(secondY));
    // One child of two is working.
    expect(find.text('1/2'), findsOneWidget);
  });

  testWidgets('stop ends a running child through stopChildRun', (tester) async {
    final pumped = await pump(
      tester,
      children: [_child('k-1', 'Scout the API', state: SubAgentState.running)],
    );

    await tester.tap(find.byIcon(AppIcons.circleStop));
    await tester.pump();

    expect(pumped.actions.stopped, ['ws-1:k-1']);
  });

  testWidgets('an idle or stopped child offers no stop', (tester) async {
    await pump(
      tester,
      children: [
        _child('k-1', 'Scout the API'),
        _child('k-2', 'Write tests', state: SubAgentState.stopped),
      ],
    );
    final stopped = tester.widget<AgentRosterRow>(
      find.ancestor(
        of: find.text('Write tests'),
        matching: find.byType(AgentRosterRow),
      ),
    );
    expect(stopped.visual.label, l10n.stopped);
    expect(find.byIcon(AppIcons.circleStop), findsNothing);
  });

  testWidgets('a child whose wake is held reads held rather than idle', (
    tester,
  ) async {
    await pump(
      tester,
      children: [_child('k-1', 'Scout the API')],
      wakes: {
        'k-1': [
          WakeView(
            id: 'w-1',
            workspaceId: 'ws-1',
            spaceId: 'sp-1',
            conversationId: 'k-1',
            reason: WakeReason.peerMessage,
            origin: 'agent-message',
            headline: 'From parent',
            state: WakeState.held,
            stateReason: 'stopped',
            lane: WakeLane.values.first,
            notBefore: _t0,
            createdAt: _t0,
            canRelease: true,
          ),
        ],
      },
    );
    await tester.pump();
    final row = tester.widget<AgentRosterRow>(
      find.ancestor(
        of: find.text('Scout the API'),
        matching: find.byType(AgentRosterRow),
      ),
    );
    expect(row.visual.label, l10n.childStateHeld);
  });

  testWidgets('tapping a child opens its conversation tab', (tester) async {
    final pumped = await pump(tester, children: [_child('k-1', 'Scout')]);

    await tester.tap(find.text('Scout'));
    await tester.pump();

    expect(pumped.tabs.single.kind, MessagingTabKinds.chat);
    expect(pumped.tabs.single.args['conversationId'], 'k-1');
    expect(pumped.opened, isEmpty);
  });

  testWidgets('tapping the conversation brings it forward', (tester) async {
    final pumped = await pump(tester, children: const []);

    await tester.tap(find.text('Release prep'));
    await tester.pump();

    expect(pumped.opened.single.isSubAgent, isFalse);
  });

  for (final (index, id) in [(0, 'c-1'), (1, 'k-1')]) {
    testWidgets('View logs on row $index opens the Runs page on that '
        "conversation's runs", (tester) async {
      final pumped = await pump(tester, children: [_child('k-1', 'Scout')]);

      final logs = find.byIcon(AppIcons.scrollText);
      expect(logs, findsNWidgets(2));
      await tester.tap(logs.at(index));
      await tester.pumpAndSettle();

      final uri = pumped.visited.single;
      expect(uri.path, '/workspaces/ws-1/observability/runs');
      expect(uri.queryParameters['conversation'], id);
      expect(l10n.agentsPanelViewLogs, 'View logs');
    });
  }

  testWidgets('lays out right to left', (tester) async {
    await pump(
      tester,
      children: [_child('k-1', 'Scout', state: SubAgentState.running)],
      textDirection: TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
    final name = tester.getTopRight(find.text('Scout')).dx;
    final stop = tester.getTopRight(find.byIcon(AppIcons.circleStop)).dx;
    expect(stop, lessThan(name));
  });
}
