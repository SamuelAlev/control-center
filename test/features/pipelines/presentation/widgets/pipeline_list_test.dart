import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/pipelines/presentation/screens/pipeline_editor_screen.dart';
import 'package:control_center/features/pipelines/presentation/screens/pipeline_screen.dart';
import 'package:control_center/features/pipelines/presentation/screens/pipelines_settings_screen.dart';
import 'package:control_center/features/pipelines/presentation/widgets/built_in_pipeline_view.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_list.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_locales.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

const _ws = 'ws-1';

class _FixedWorkspace extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => _ws;
}

class _Pipelines implements PipelineRepository {
  _Pipelines(this.rows);

  final List<PipelineDefinition> rows;
  final upserted = <PipelineDefinition>[];
  final deleted = <String>[];

  @override
  Future<void> upsert(PipelineDefinition definition) async =>
      upserted.add(definition);

  @override
  Future<PipelineDefinition?> getById(String workspaceId, String id) async {
    for (final row in rows) {
      if (row.pipelineId == id) {
        return row;
      }
    }
    return null;
  }

  @override
  Future<List<PipelineDefinition>> forWorkspace(String workspaceId) async =>
      rows;

  @override
  Stream<List<PipelineDefinition>> watchForWorkspace(String workspaceId) =>
      Stream.value(rows);

  @override
  Future<int> deleteById(String workspaceId, String pipelineId) async {
    deleted.add(pipelineId);
    return 1;
  }
}

class _Triggers implements PipelineTriggerRepository {
  _Triggers(this.rows);

  final List<PipelineTrigger> rows;
  final inserted = <PipelineTrigger>[];

  @override
  Future<void> insert(PipelineTrigger trigger) async => inserted.add(trigger);

  @override
  Future<List<PipelineTrigger>> forWorkspace(String workspaceId) async => rows;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

PipelineDefinition _pipeline(
  String id,
  String name, {
  bool builtIn = false,
  bool enabled = true,
}) => PipelineDefinition(
  pipelineId: id,
  workspaceId: _ws,
  name: name,
  description: 'What $name does',
  isBuiltIn: builtIn,
  isEnabled: enabled,
  steps: [
    PipelineStepDefinition(
      id: 'trigger',
      kind: StepKind.trigger,
      bodyKey: 'pipeline.trigger',
    ),
  ],
);

PipelineTrigger _trigger(String id, String pipelineId, String eventType) =>
    PipelineTrigger(
      id: id,
      eventType: eventType,
      pipelineId: pipelineId,
      workspaceId: _ws,
      enabled: true,
      cronExpression: eventType == PipelineTrigger.scheduleEventType
          ? 'every:86400'
          : null,
    );

Future<({_Pipelines pipelines, _Triggers triggers})> _pump(
  WidgetTester tester, {
  required List<PipelineDefinition> pipelines,
  List<PipelineTrigger> triggers = const [],
  String? open,
}) async {
  tester.view.physicalSize = const Size(1400, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final pipelineRepo = _Pipelines(pipelines);
  final triggerRepo = _Triggers(triggers);
  const list = '/workspaces/$_ws/settings/pipelines';
  final router = GoRouter(
    initialLocation: open == null ? list : '$list/$open',
    routes: [
      GoRoute(
        path: '/workspaces/:workspaceId/settings/pipelines',
        builder: (_, _) => const PipelinesSettingsScreen(),
      ),
      GoRoute(
        path: '/workspaces/:workspaceId/settings/pipelines/:pipelineId',
        builder: (_, state) => open == null
            ? Text('opened:${state.pathParameters['pipelineId']}')
            : PipelineScreen(
                pipelineId: state.pathParameters['pipelineId']!,
              ),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        activeWorkspaceIdProvider.overrideWith(_FixedWorkspace.new),
        pipelinesProvider(
          _ws,
        ).overrideWith((ref) => Stream.value(pipelines)),
        pipelineTriggersForWorkspaceProvider(
          _ws,
        ).overrideWith((ref) => Stream.value(triggers)),
        pipelineRepositoryProvider.overrideWithValue(pipelineRepo),
        pipelineTriggerRepositoryProvider.overrideWithValue(triggerRepo),
        isDemoServerProvider.overrideWith((ref) => false),
      ],
      child: CcTheme(
        data: CcThemeData.light(),
        child: MaterialApp.router(
          localizationsDelegates: const [
            ...appLocalizationsDelegates,
            ...GlobalMaterialLocalizations.delegates,
          ],
          supportedLocales: kSupportedAppLocales,
          routerConfig: router,
          builder: (_, child) => CcToastScope(child: child!),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (pipelines: pipelineRepo, triggers: triggerRepo);
}

Finder _menuOf(String name) => find.descendant(
  of: find.widgetWithText(SettingsEntityRow, name),
  matching: find.byType(CcMenu),
);

void main() {
  test('enabled before disabled, own before built-in, then by name', () {
    final sorted = sortPipelines([
      _pipeline('b1', 'Zeta', builtIn: true, enabled: false),
      _pipeline('b2', 'Alpha', builtIn: true),
      _pipeline('u1', 'mine', enabled: false),
      _pipeline('u2', 'Yours'),
      _pipeline('b3', 'Beta', builtIn: true),
      _pipeline('u3', 'Another'),
    ]);
    expect(
      [for (final t in sorted) t.pipelineId],
      ['u3', 'u2', 'b2', 'b3', 'u1', 'b1'],
    );
  });

  test('a built-in that cannot be switched off comes last', () {
    final sorted = sortPipelines([
      _pipeline('pr_review', 'Aardvark', builtIn: true),
      _pipeline('index_code', 'Aaa', builtIn: true),
      _pipeline('b1', 'Zeta', builtIn: true, enabled: false),
      _pipeline('b2', 'Beta', builtIn: true),
      // Not built-in, so the id alone does not move it.
      _pipeline('skill_analysis', 'Mine'),
      _pipeline('u1', 'Yours', enabled: false),
    ]);
    expect(
      [for (final t in sorted) t.pipelineId],
      ['skill_analysis', 'b2', 'u1', 'b1', 'index_code', 'pr_review'],
    );
  });

  testWidgets('rows follow that order and a disabled one is muted', (
    tester,
  ) async {
    await _pump(
      tester,
      pipelines: [
        _pipeline('b1', 'Built off', builtIn: true, enabled: false),
        _pipeline('b2', 'Built on', builtIn: true),
        _pipeline('u1', 'Mine off', enabled: false),
        _pipeline('u2', 'Mine on'),
      ],
    );
    final rows = tester
        .widgetList<SettingsEntityRow>(find.byType(SettingsEntityRow))
        .toList();
    expect(
      [for (final r in rows) r.title],
      ['Mine on', 'Built on', 'Mine off', 'Built off'],
    );
    expect([for (final r in rows) r.muted], [false, false, true, true]);
    // The description alone, without the pipeline's id.
    expect(find.text('What Mine on does'), findsOneWidget);
    expect(find.textContaining('u2'), findsNothing);
  });

  testWidgets('a built-in offers Duplicate and no Delete', (tester) async {
    await _pump(
      tester,
      pipelines: [
        _pipeline('pr_review', 'Review', builtIn: true),
        _pipeline('pipeline_1', 'Mine'),
      ],
    );
    await tester.tap(_menuOf('Review'));
    await tester.pumpAndSettle();
    expect(find.text('Duplicate'), findsOneWidget);
    expect(find.text('Delete'), findsNothing);
  });

  testWidgets("the member's own pipeline can be deleted from the menu", (
    tester,
  ) async {
    final repos = await _pump(
      tester,
      pipelines: [_pipeline('pipeline_1', 'Mine')],
    );
    await tester.tap(_menuOf('Mine'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Delete'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(CcButton, 'Delete'));
    await tester.pumpAndSettle();
    expect(repos.pipelines.deleted, ['pipeline_1']);
  });

  testWidgets('Duplicate saves an editable copy with its triggers, the '
      'automatic ones off, and opens it', (tester) async {
    final repos = await _pump(
      tester,
      pipelines: [
        _pipeline('pr_review', 'Review', builtIn: true),
        _pipeline('pipeline_1', 'Mine'),
      ],
      triggers: [
        _trigger('t1', 'pr_review', PipelineTrigger.manualEventType),
        _trigger('t2', 'pr_review', PipelineTrigger.scheduleEventType),
        _trigger('t3', 'pipeline_1', PipelineTrigger.manualEventType),
      ],
    );
    await tester.tap(_menuOf('Review'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Duplicate'));
    await tester.pumpAndSettle();

    final copy = repos.pipelines.upserted.single;
    expect(copy.pipelineId, 'pipeline_2');
    expect(copy.name, 'Review (copy)');
    expect(copy.isBuiltIn, isFalse);
    expect(repos.triggers.inserted, hasLength(2));
    for (final t in repos.triggers.inserted) {
      expect(t.pipelineId, 'pipeline_2');
      expect(t.id, isNot(anyOf('t1', 't2')));
      expect(t.enabled, t.eventType == PipelineTrigger.manualEventType);
    }
    expect(find.text('opened:pipeline_2'), findsOneWidget);
  });

  testWidgets('a built-in opens read-only: no editor, a switch and Duplicate', (
    tester,
  ) async {
    final repos = await _pump(
      tester,
      open: 'dep_audit',
      pipelines: [_pipeline('dep_audit', 'Audit', builtIn: true)],
      triggers: [
        _trigger('t1', 'dep_audit', PipelineTrigger.manualEventType),
        _trigger('t2', 'dep_audit', PipelineTrigger.scheduleEventType),
      ],
    );
    expect(find.byType(BuiltInPipelineView), findsOneWidget);
    expect(find.byType(PipelineEditorScreen), findsNothing);
    expect(
      find.text(
        'Built-in pipelines are read-only. Duplicate this one to make '
        'changes.',
      ),
      findsOneWidget,
    );
    expect(find.text('Save'), findsNothing);
    // Opening it writes nothing.
    expect(repos.pipelines.upserted, isEmpty);

    await tester.tap(find.byType(CcSwitch).first);
    await tester.pumpAndSettle();
    expect(
      repos.pipelines.upserted.single,
      _pipeline('dep_audit', 'Audit', builtIn: true, enabled: false),
    );
  });

  testWidgets('an always-on built-in shows its switch on and locked', (
    tester,
  ) async {
    final repos = await _pump(
      tester,
      pipelines: [
        _pipeline('pr_review', 'Review', builtIn: true),
        // The same id on a member's own pipeline locks nothing.
        _pipeline('pipeline_1', 'Mine'),
      ],
    );
    CcSwitch switchOf(String name) => tester.widget<CcSwitch>(
      find.descendant(
        of: find.widgetWithText(SettingsEntityRow, name),
        matching: find.byType(CcSwitch),
      ),
    );
    expect(switchOf('Review').value, isTrue);
    expect(switchOf('Review').onChanged, isNull);
    expect(switchOf('Mine').onChanged, isNotNull);
    await tester.tap(
      find.descendant(
        of: find.widgetWithText(SettingsEntityRow, 'Review'),
        matching: find.byType(CcSwitch),
      ),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();
    expect(repos.pipelines.upserted, isEmpty);
  });
}
