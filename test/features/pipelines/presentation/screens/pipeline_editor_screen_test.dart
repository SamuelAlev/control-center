import 'dart:async';

import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_start.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/pipelines/presentation/screens/pipeline_editor_screen.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_config_editor.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_editor_canvas.dart';
import 'package:control_center/features/pipelines/presentation/widgets/trigger_node_panel.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';

const _workspaceId = 'ws-1';
const _pipelineId = 'pipeline_1';

class _FixedWorkspaceIdNotifier extends ActiveWorkspaceIdNotifier {
  _FixedWorkspaceIdNotifier(this._id);
  final String _id;

  @override
  String? build() => _id;
}

class _FakePipelineRepo implements PipelineRepository {
  _FakePipelineRepo(this.pipeline);

  PipelineDefinition pipeline;
  PipelineDefinition? lastUpsert;

  @override
  Future<PipelineDefinition?> getById(
    String workspaceId,
    String pipelineId,
  ) async => pipeline.pipelineId == pipelineId ? pipeline : null;

  @override
  Future<void> upsert(PipelineDefinition definition) async {
    lastUpsert = definition;
    pipeline = definition;
  }

  @override
  Future<List<PipelineDefinition>> forWorkspace(String workspaceId) async => [
    pipeline,
  ];

  @override
  Stream<List<PipelineDefinition>> watchForWorkspace(String workspaceId) =>
      Stream.value([pipeline]);

  @override
  Future<int> deleteById(String workspaceId, String pipelineId) async => 0;
}

class _FakeTriggerRepo implements PipelineTriggerRepository {
  final List<PipelineTrigger> items = [];

  /// What the client sent, before the "server" filled anything in.
  final List<PipelineTrigger> inserted = [];
  final _controller = StreamController<List<PipelineTrigger>>.broadcast();

  void _emit() {
    if (!_controller.isClosed) {
      _controller.add(List<PipelineTrigger>.unmodifiable(items));
    }
  }

  void dispose() {
    if (!_controller.isClosed) {
      _controller.close();
    }
  }

  /// When set, every write waits on it: the server that has not answered.
  Completer<void>? gate;

  /// When set, the next write throws it after the gate opens.
  Object? failNext;

  Future<void> _held() async {
    await gate?.future;
    final error = failNext;
    if (error != null) {
      failNext = null;
      throw error;
    }
  }

  @override
  Future<void> insert(PipelineTrigger trigger) async {
    inserted.add(trigger);
    await _held();
    // Like the table's unique key: one trigger per event for a pipeline.
    if (items.any(
      (t) =>
          t.pipelineId == trigger.pipelineId &&
          t.eventType == trigger.eventType,
    )) {
      throw StateError('UNIQUE constraint failed');
    }
    // Like the server: a webhook trigger's token is minted on insert and
    // delivered back through the trigger stream.
    items.add(
      trigger.eventType == PipelineTrigger.webhookEventType
          ? trigger.copyWith(webhookToken: 'srv${trigger.id.hashCode.abs()}')
          : trigger,
    );
    _emit();
  }

  @override
  Future<void> update(PipelineTrigger trigger) async {
    final i = items.indexWhere((t) => t.id == trigger.id);
    if (i >= 0) {
      items[i] = trigger;
    }
    _emit();
  }

  @override
  Future<void> deleteById(String workspaceId, String id) async {
    await _held();
    items.removeWhere((t) => t.id == id && t.workspaceId == workspaceId);
    _emit();
  }

  @override
  Future<List<PipelineTrigger>> forWorkspace(String workspaceId) async => [
    for (final t in items)
      if (t.workspaceId == workspaceId) t,
  ];

  @override
  Future<List<PipelineTrigger>> enabledForEvent(String eventType) async => [
    for (final t in items)
      if (t.enabled && t.eventType == eventType) t,
  ];

  @override
  Stream<List<PipelineTrigger>> watchForWorkspace(String workspaceId) async* {
    yield List<PipelineTrigger>.unmodifiable(items);
    yield* _controller.stream;
  }

  @override
  Future<PipelineTrigger?> getById(String workspaceId, String id) async {
    for (final t in items) {
      if (t.id == id && t.workspaceId == workspaceId) {
        return t;
      }
    }
    return null;
  }

  @override
  Future<List<PipelineTrigger>> scheduled() async => [
    for (final t in items)
      if (t.eventType == PipelineTrigger.scheduleEventType) t,
  ];

  @override
  Future<void> markFired(String workspaceId, String id, DateTime when) async {}

  @override
  Future<void> setSchedule(
    String workspaceId,
    String id, {
    DateTime? nextRunAt,
    DateTime? lastFiredAt,
  }) async {}

  @override
  Future<PipelineTrigger?> byWebhookToken(String token) async {
    for (final t in items) {
      if (t.webhookToken == token) {
        return t;
      }
    }
    return null;
  }
}

PipelineDefinition _draft() {
  return PipelineDefinition(
    pipelineId: _pipelineId,
    workspaceId: _workspaceId,
    name: 'New pipeline',
    steps: [
      PipelineStepDefinition(
        id: 'trigger',
        kind: StepKind.trigger,
        bodyKey: 'pipeline.trigger',
        config: const PipelineNodeConfig(label: 'Trigger'),
        x: 0,
        y: 0,
      ),
      PipelineStepDefinition(
        id: 'step',
        kind: StepKind.listen,
        bodyKey: 'conversation.promptAgent',
        triggers: const [
          StepTrigger(sourceStepIds: ['trigger']),
        ],
        x: 280,
        y: 0,
      ),
      PipelineStepDefinition(
        id: r'step$terminal',
        kind: StepKind.terminal,
        bodyKey: '_terminal_step',
        triggers: const [
          StepTrigger(sourceStepIds: ['step']),
        ],
      ),
    ],
  );
}

PipelineTrigger _manualRow(String id) => PipelineTrigger(
  id: id,
  eventType: PipelineTrigger.manualEventType,
  pipelineId: _pipelineId,
  workspaceId: _workspaceId,
  enabled: true,
);

/// cc_ui wraps icon buttons in [CcTooltip], which [CommonFinders.byTooltip]
/// (Material-only) cannot see — match the button's own tooltip instead.
Finder _iconButton(String tooltip) =>
    find.byWidgetPredicate((w) => w is CcIconButton && w.tooltip == tooltip);

Widget _wrap(_FakePipelineRepo repo, _FakeTriggerRepo triggers) {
  return ProviderScope(
    overrides: [
      activeWorkspaceIdProvider.overrideWith(
        () => _FixedWorkspaceIdNotifier(_workspaceId),
      ),
      pipelineRepositoryProvider.overrideWithValue(repo),
      pipelineTriggerRepositoryProvider.overrideWithValue(triggers),
      reposForWorkspaceProvider(
        _workspaceId,
      ).overrideWith((ref) => Stream.value(const [])),
    ],
    child: testWrap(const PipelineEditorScreen(pipelineId: _pipelineId)),
  );
}

/// The editor is a three-pane desktop surface (240 sidebar + canvas + 360
/// panel); the default 800x600 test viewport overflows it.
Future<void> _pumpEditor(
  WidgetTester tester,
  _FakePipelineRepo repo, [
  _FakeTriggerRepo? triggers,
]) async {
  final triggerRepo = triggers ?? _FakeTriggerRepo();
  addTearDown(triggerRepo.dispose);
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(_wrap(repo, triggerRepo));
  await tester.pumpAndSettle();
}

PipelineEditorCanvas _canvas(WidgetTester tester) =>
    tester.widget<PipelineEditorCanvas>(find.byType(PipelineEditorCanvas));

void main() {
  group('PipelineEditorScreen', () {
    testWidgets('does not open a config panel until a node is selected', (
      tester,
    ) async {
      final repo = _FakePipelineRepo(_draft());
      final triggers = _FakeTriggerRepo()
        ..items.add(
          PipelineTrigger(
            id: 'trig-1',
            eventType: PipelineTrigger.manualEventType,
            pipelineId: _pipelineId,
            workspaceId: _workspaceId,
            enabled: true,
          ),
        );
      await _pumpEditor(tester, repo, triggers);

      expect(find.text('New pipeline'), findsOneWidget);
      expect(
        find.text(
          'Drag node types from the sidebar onto the canvas, then wire them together.',
        ),
        findsOneWidget,
      );
      expect(find.byType(TriggerNodePanel), findsNothing);
      expect(find.byType(NodeConfigEditor), findsNothing);
      // The trigger panel carries its own CcSwitch, so scope the assertion to
      // the header row that labels the pipeline-level toggle.
      expect(
        find.descendant(
          of: find
              .ancestor(of: find.text('Enabled'), matching: find.byType(Row))
              .first,
          matching: find.byType(CcSwitch),
        ),
        findsOneWidget,
      );
    });

    test('demo node library omits shell nodes', () {
      final demo = ProviderContainer(
        overrides: [isDemoServerProvider.overrideWith((ref) => true)],
      );
      addTearDown(demo.dispose);
      final library = demo.read(nodeTypeLibraryProvider);
      expect(library.byId('bash.script'), isNull);
      expect(library.byId('bash.clonePr'), isNull);
      expect(library.byId('prompt.custom'), isNotNull);

      final installed = ProviderContainer(
        overrides: [isDemoServerProvider.overrideWith((ref) => false)],
      );
      addTearDown(installed.dispose);
      expect(
        installed.read(nodeTypeLibraryProvider).byId('bash.script'),
        isNotNull,
      );
    });

    testWidgets('pencil swaps the title for a field; Enter commits', (
      tester,
    ) async {
      final repo = _FakePipelineRepo(_draft());
      await _pumpEditor(tester, repo);

      await tester.tap(_iconButton('Rename'));
      await tester.pump();

      // The node library sidebar has its own search CcTextField; the title
      // editor is the only autofocused one.
      final titleField = find.byWidgetPredicate(
        (w) => w is CcTextField && w.autofocus,
      );
      expect(titleField, findsOneWidget);
      await tester.enterText(titleField, 'Deploy pipeline');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();

      expect(find.text('Deploy pipeline'), findsOneWidget);
      expect(find.text('Unsaved changes'), findsOneWidget);
    });

    testWidgets('the pencil puts the cursor in the title while the canvas '
        'keeps the keyboard, and Enter hands focus back to the pencil', (
      tester,
    ) async {
      final repo = _FakePipelineRepo(_draft());
      await _pumpEditor(tester, repo);

      await tester.tap(_iconButton('Rename'));
      await tester.pumpAndSettle();

      final focused = FocusManager.instance.primaryFocus?.context
          ?.findAncestorWidgetOfExactType<CcTextField>();
      expect(focused?.autofocus, isTrue, reason: 'the title field has focus');
      tester.testTextInput.enterText('Deploy pipeline');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();

      expect(find.text('Deploy pipeline'), findsOneWidget);
      expect(
        FocusManager.instance.primaryFocus?.context
            ?.findAncestorWidgetOfExactType<CcIconButton>()
            ?.tooltip,
        'Rename',
      );
    });

    testWidgets('opening a pipeline with a shared entry is not an edit', (
      tester,
    ) async {
      final repo = _FakePipelineRepo(_draft());
      final triggers = _FakeTriggerRepo()..items.add(_manualRow('trig-1'));
      await _pumpEditor(tester, repo, triggers);

      expect(find.text('Unsaved changes'), findsNothing);
      expect(repo.lastUpsert, isNull);

      // The expansion still happened, so the first real edit saves it.
      _canvas(tester).onSelectTrigger('trig-1');
      await tester.pump();
      expect(find.byType(TriggerNodePanel), findsOneWidget);

      await tester.tap(_iconButton('Rename'));
      await tester.pump();
      await tester.enterText(
        find.byWidgetPredicate((w) => w is CcTextField && w.autofocus),
        'Deploy pipeline',
      );
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pump();
      expect(find.text('Unsaved changes'), findsOneWidget);

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(repo.lastUpsert?.step('trigger'), isNull);
      expect(repo.lastUpsert?.step('trig-1'), isNotNull);
    });

    testWidgets('a row missing from the saved graph is repaired on open', (
      tester,
    ) async {
      final saved = syncPipelineTriggerSteps(
        def: _draft(),
        rows: [_manualRow('trig-1')],
      );
      final repo = _FakePipelineRepo(saved);
      final triggers = _FakeTriggerRepo()
        ..items.addAll([_manualRow('trig-1'), _manualRow('trig-2')]);
      await _pumpEditor(tester, repo, triggers);

      // The rows already decide what runs, so the drifted graph is saved
      // straight away instead of waiting for Save.
      expect(repo.lastUpsert?.step('trig-2'), isNotNull);
      expect(find.text('Unsaved changes'), findsNothing);
    });

    testWidgets('the caps edited in the trigger panel save with the draft', (
      tester,
    ) async {
      final repo = _FakePipelineRepo(
        syncPipelineTriggerSteps(def: _draft(), rows: [_manualRow('trig-1')]),
      );
      final triggers = _FakeTriggerRepo()..items.add(_manualRow('trig-1'));
      await _pumpEditor(tester, repo, triggers);
      // No header button: the settings live in the trigger panel.
      expect(find.widgetWithText(CcButton, 'Manual run'), findsNothing);

      _canvas(tester).onSelectTrigger('trig-1');
      await tester.pump();
      expect(find.text('Unsaved changes'), findsNothing);

      // The concurrency field, then the cost cap in whole dollars.
      final fields = find.descendant(
        of: find.byType(TriggerNodePanel),
        matching: find.byType(CcTextField),
      );
      expect(fields, findsNWidgets(2));
      await tester.enterText(fields.first, '2');
      await tester.pump();
      expect(find.text('Unsaved changes'), findsOneWidget);
      await tester.enterText(fields.last, '5');
      await tester.pump();

      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(repo.lastUpsert?.maxParallelRuns, 2);
      expect(repo.lastUpsert?.maxCostMicros, 5000000);
    });

    testWidgets('selecting a trigger node shows the trigger panel', (
      tester,
    ) async {
      final repo = _FakePipelineRepo(_draft());
      final triggers = _FakeTriggerRepo()
        ..items.add(
          PipelineTrigger(
            id: 'trig-1',
            eventType: PipelineTrigger.manualEventType,
            pipelineId: _pipelineId,
            workspaceId: _workspaceId,
            enabled: true,
          ),
        );
      await _pumpEditor(tester, repo, triggers);

      _canvas(tester).onSelectTrigger('trig-1');
      await tester.pump();

      expect(find.byType(TriggerNodePanel), findsOneWidget);
      expect(
        find.descendant(
          of: find.byType(TriggerNodePanel),
          matching: find.text('Manual run'),
        ),
        findsOneWidget,
      );
      // The node library's own "Triggers" eyebrow stays on screen; the panel
      // itself carries no such heading.
      expect(
        find.descendant(
          of: find.byType(TriggerNodePanel),
          matching: find.text('Triggers'),
        ),
        findsNothing,
      );
      expect(find.text('Add trigger'), findsNothing);
    });

    testWidgets('onAddTrigger inserts through the trigger repository', (
      tester,
    ) async {
      final repo = _FakePipelineRepo(_draft());
      final triggers = _FakeTriggerRepo();
      await _pumpEditor(tester, repo, triggers);

      _canvas(tester).onAddTrigger(PipelineTrigger.manualEventType);
      await tester.pump();
      await tester.pump();

      expect(triggers.items, hasLength(1));
      final created = triggers.items.single;
      expect(created.eventType, PipelineTrigger.manualEventType);
      expect(created.enabled, isTrue);
      expect(created.pipelineId, _pipelineId);
      expect(created.workspaceId, _workspaceId);
      expect(find.byType(TriggerNodePanel), findsOneWidget);
    });

    testWidgets('onAddTrigger uses per-kind defaults', (tester) async {
      final repo = _FakePipelineRepo(_draft());
      final triggers = _FakeTriggerRepo();
      await _pumpEditor(tester, repo, triggers);

      _canvas(tester).onAddTrigger(PipelineTrigger.scheduleEventType);
      await tester.pump();
      _canvas(tester).onAddTrigger(PipelineTrigger.webhookEventType);
      await tester.pump();
      _canvas(tester).onAddTrigger('PullRequestStatusChanged');
      await tester.pump();

      expect(triggers.items, hasLength(3));

      final schedule = triggers.items.firstWhere(
        (t) => t.eventType == PipelineTrigger.scheduleEventType,
      );
      expect(schedule.enabled, isFalse);
      expect(schedule.cronExpression, 'every:86400');

      final webhook = triggers.items.firstWhere(
        (t) => t.eventType == PipelineTrigger.webhookEventType,
      );
      expect(webhook.enabled, isFalse);
      // The server mints the token (it is the route and the HMAC secret); the
      // client never chooses one.
      final sent = triggers.inserted.firstWhere(
        (t) => t.eventType == PipelineTrigger.webhookEventType,
      );
      expect(sent.webhookToken, isNull);
      expect(webhook.webhookToken, isNotNull);

      final event = triggers.items.firstWhere(
        (t) => t.eventType == 'PullRequestStatusChanged',
      );
      expect(event.enabled, isFalse);
    });

    testWidgets('a new webhook shows the server-minted path', (tester) async {
      final repo = _FakePipelineRepo(_draft());
      final triggers = _FakeTriggerRepo();
      await _pumpEditor(tester, repo, triggers);

      _canvas(tester).onAddTrigger(PipelineTrigger.webhookEventType);
      await tester.pumpAndSettle();

      final minted = triggers.items.single.webhookToken!;
      _canvas(tester).onSelectTrigger(triggers.items.single.id);
      await tester.pumpAndSettle();
      expect(find.text('/webhooks/$minted'), findsOneWidget);
    });

    testWidgets('onDeleteTrigger removes the row and clears the panel', (
      tester,
    ) async {
      final repo = _FakePipelineRepo(_draft());
      final triggers = _FakeTriggerRepo()
        ..items.add(
          PipelineTrigger(
            id: 'trig-1',
            eventType: PipelineTrigger.webhookEventType,
            pipelineId: _pipelineId,
            workspaceId: _workspaceId,
            webhookToken: 'tok',
          ),
        );
      await _pumpEditor(tester, repo, triggers);

      _canvas(tester).onSelectTrigger('trig-1');
      await tester.pump();
      expect(find.byType(TriggerNodePanel), findsOneWidget);

      _canvas(tester).onDeleteTrigger('trig-1');
      await tester.pump();
      await tester.pump();

      expect(triggers.items, isEmpty);
      expect(find.byType(TriggerNodePanel), findsNothing);
    });

    testWidgets('a deleted trigger leaves the canvas before the server '
        'answers, and comes back when it refuses', (tester) async {
      final repo = _FakePipelineRepo(_draft());
      final triggers = _FakeTriggerRepo()..items.add(_manualRow('trig-1'));
      await _pumpEditor(tester, repo, triggers);
      expect(_canvas(tester).triggers.single.id, 'trig-1');

      triggers
        ..gate = Completer<void>()
        ..failNext = StateError('refused');
      _canvas(tester).onSelectTrigger('trig-1');
      await tester.pump();
      _canvas(tester).onDeleteTrigger('trig-1');
      await tester.pump();

      expect(_canvas(tester).triggers, isEmpty);
      expect(_canvas(tester).definition.step('trig-1'), isNull);
      expect(find.byType(TriggerNodePanel), findsNothing);

      triggers.gate!.complete();
      await tester.pumpAndSettle(const Duration(seconds: 5));

      expect(_canvas(tester).triggers.single.id, 'trig-1');
      expect(_canvas(tester).definition.step('trig-1'), isNotNull);
    });

    testWidgets('a trigger re-added while its delete is still on its way '
        'is inserted after it', (tester) async {
      final repo = _FakePipelineRepo(_draft());
      final triggers = _FakeTriggerRepo()..items.add(_manualRow('trig-1'));
      await _pumpEditor(tester, repo, triggers);

      triggers.gate = Completer<void>();
      _canvas(tester).onDeleteTrigger('trig-1');
      await tester.pump();
      _canvas(tester).onAddTrigger(PipelineTrigger.manualEventType);
      await tester.pump();
      // The insert waits its turn behind the delete.
      expect(triggers.inserted, isEmpty);
      final shown = _canvas(tester).triggers.single;
      expect(shown.id, isNot('trig-1'));

      triggers.gate!.complete();
      await tester.pumpAndSettle();

      expect(triggers.items.single.id, shown.id);
      expect(_canvas(tester).triggers.single.id, shown.id);
      expect(find.textContaining('UNIQUE'), findsNothing);
    });

    testWidgets('a second add of the same event inserts nothing and selects '
        'the node that is there', (tester) async {
      final repo = _FakePipelineRepo(_draft());
      final triggers = _FakeTriggerRepo()..gate = Completer<void>();
      await _pumpEditor(tester, repo, triggers);

      _canvas(tester).onAddTrigger(PipelineTrigger.manualEventType);
      await tester.pump();
      // Shown before the server answers.
      final shown = _canvas(tester).triggers.single;
      expect(shown.eventType, PipelineTrigger.manualEventType);
      expect(_canvas(tester).definition.step(shown.id), isNotNull);

      _canvas(tester).onAddTrigger(PipelineTrigger.manualEventType);
      await tester.pump();
      triggers.gate!.complete();
      await tester.pumpAndSettle();
      _canvas(tester).onAddTrigger(PipelineTrigger.manualEventType);
      await tester.pumpAndSettle();

      expect(triggers.inserted, hasLength(1));
      expect(_canvas(tester).triggers.single.id, shown.id);
      expect(_canvas(tester).selectedTriggerId, shown.id);
    });
  });
}
