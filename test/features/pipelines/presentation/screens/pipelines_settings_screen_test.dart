import 'package:cc_domain/features/pipelines/domain/entities/pipeline_step_definition.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_repository.dart';
import 'package:cc_domain/features/pipelines/domain/repositories/pipeline_trigger_repository.dart';
import 'package:cc_domain/features/pipelines/domain/services/pipeline_start.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/pipelines/presentation/screens/pipelines_settings_screen.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_locales.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';

const _workspaceId = 'ws-1';

// ── Test doubles ─────────────────────────────────────────────────────────────

class _FixedWorkspaceIdNotifier extends ActiveWorkspaceIdNotifier {
  _FixedWorkspaceIdNotifier(this._id);
  final String _id;

  @override
  String? build() => _id;
}

class _NullWorkspaceIdNotifier extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => null;
}

class _FakePipelineRepo implements PipelineRepository {
  final List<PipelineDefinition> upserted = [];
  PipelineDefinition? stored;

  @override
  Future<void> upsert(PipelineDefinition definition) async {
    upserted.add(definition);
  }

  @override
  Future<PipelineDefinition?> getById(
    String workspaceId,
    String pipelineId,
  ) async => stored;

  @override
  Future<List<PipelineDefinition>> forWorkspace(String workspaceId) async =>
      const [];

  @override
  Stream<List<PipelineDefinition>> watchForWorkspace(String workspaceId) =>
      const Stream.empty();

  @override
  Future<int> deleteById(String workspaceId, String pipelineId) async => 0;
}

class _FakeTriggerRepo implements PipelineTriggerRepository {
  final List<PipelineTrigger> inserted = [];

  @override
  Future<void> insert(PipelineTrigger trigger) async {
    inserted.add(trigger);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// ── Helpers ──────────────────────────────────────────────────────────────────

PipelineDefinition _pipeline({
  String pipelineId = 'hello',
  String name = 'Hello Pipeline',
}) {
  return PipelineDefinition(
    pipelineId: pipelineId,
    workspaceId: _workspaceId,
    name: name,
    steps: [
      PipelineStepDefinition(
        id: 'trigger',
        kind: StepKind.trigger,
        bodyKey: 'pipeline.trigger',
      ),
    ],
    isEnabled: true,
  );
}

/// Wraps [PipelinesSettingsScreen] with provider overrides.
///
/// [pipelines] drives [pipelinesProvider].
/// [workspaceId] drives [activeWorkspaceIdProvider]; pass null for no workspace.
Widget _wrap({
  List<PipelineDefinition> pipelines = const [],
  String? workspaceId,
  PipelineRepository? repo,
}) {
  final workspaceOverride = workspaceId == null
      ? activeWorkspaceIdProvider.overrideWith(_NullWorkspaceIdNotifier.new)
      : activeWorkspaceIdProvider.overrideWith(
          () => _FixedWorkspaceIdNotifier(workspaceId),
        );

  final overrides = [workspaceOverride];

  if (workspaceId != null) {
    overrides.add(
      pipelinesProvider(
        workspaceId,
      ).overrideWith((ref) => Stream.value(pipelines)),
    );
    overrides.add(
      pipelineTriggersForWorkspaceProvider(
        workspaceId,
      ).overrideWith((ref) => const Stream.empty()),
    );
  }
  if (repo != null) {
    overrides.add(pipelineRepositoryProvider.overrideWithValue(repo));
  }

  return ProviderScope(
    overrides: overrides,
    child: testWrap(const PipelinesSettingsScreen()),
  );
}

Widget _routedShell(GoRouter router) {
  return CcTheme(
    data: CcThemeData.light(),
    child: MaterialApp.router(
      localizationsDelegates: const [
        ...appLocalizationsDelegates,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: kSupportedAppLocales,
      routerConfig: router,
      // The app's shell provides the toasts a failed action reports through.
      builder: (_, child) => CcToastScope(child: child!),
    ),
  );
}

// ── Tests ────────────────────────────────────────────────────────────────────

void main() {
  group('PipelinesSettingsScreen', () {
    testWidgets('renders no-workspace message when workspaceId is null', (
      tester,
    ) async {
      await tester.pumpWidget(_wrap());
      await tester.pumpAndSettle();

      expect(
        find.text('Select a workspace to view its pipelines'),
        findsOneWidget,
      );
    });

    testWidgets('renders pipeline names when pipelines exist', (tester) async {
      final pipelines = [
        _pipeline(pipelineId: 'hello', name: 'Hello Pipeline'),
        _pipeline(pipelineId: 'world', name: 'World Pipeline'),
      ];

      await tester.pumpWidget(
        _wrap(pipelines: pipelines, workspaceId: _workspaceId),
      );
      await tester.pumpAndSettle();

      expect(find.text('Hello Pipeline'), findsOneWidget);
      expect(find.text('World Pipeline'), findsOneWidget);
    });

    testWidgets('New pipeline upserts a draft and opens the editor', (
      tester,
    ) async {
      final repo = _FakePipelineRepo();
      final triggers = _FakeTriggerRepo();
      final router = GoRouter(
        initialLocation: '/workspaces/$_workspaceId/settings/pipelines',
        routes: [
          GoRoute(
            path: '/workspaces/:workspaceId/settings/pipelines',
            builder: (_, _) => const PipelinesSettingsScreen(),
          ),
          GoRoute(
            path: '/workspaces/:workspaceId/settings/pipelines/:pipelineId',
            builder: (_, state) =>
                Text('editor:${state.pathParameters['pipelineId']}'),
          ),
        ],
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdProvider.overrideWith(
              () => _FixedWorkspaceIdNotifier(_workspaceId),
            ),
            pipelinesProvider(
              _workspaceId,
            ).overrideWith((ref) => Stream.value(const [])),
            pipelineTriggersForWorkspaceProvider(
              _workspaceId,
            ).overrideWith((ref) => const Stream.empty()),
            pipelineRepositoryProvider.overrideWithValue(repo),
            pipelineTriggerRepositoryProvider.overrideWithValue(triggers),
            isDemoServerProvider.overrideWith((ref) => false),
          ],
          child: _routedShell(router),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('New pipeline'));
      await tester.pumpAndSettle();

      expect(repo.upserted, hasLength(1));
      final created = repo.upserted.single;
      expect(created.pipelineId, 'pipeline_1');
      expect(created.name, 'New pipeline');
      expect(created.maxParallelRuns, isNull);
      expect(created.steps, hasLength(2));
      expect(created.steps.first.kind, StepKind.trigger);
      expect(created.steps.first.bodyKey, 'pipeline.trigger');
      expect(created.steps.first.x, 0);
      expect(created.steps.first.y, 0);
      expect(
        created.steps.first.config.extras[kPipelineStartEventTypeKey],
        PipelineTrigger.manualEventType,
      );
      final terminal = created.steps.last;
      expect(terminal.kind, StepKind.terminal);
      expect(terminal.bodyKey, '_terminal_trigger');
      expect(terminal.triggers, hasLength(1));
      expect(terminal.triggers.single.sourceStepIds, [created.steps.first.id]);
      expect(triggers.inserted, hasLength(1));
      final seeded = triggers.inserted.single;
      expect(seeded.id, created.steps.first.id);
      expect(seeded.eventType, PipelineTrigger.manualEventType);
      expect(seeded.enabled, isTrue);
      expect(seeded.pipelineId, 'pipeline_1');
      expect(seeded.workspaceId, _workspaceId);
      expect(find.text('editor:pipeline_1'), findsOneWidget);
      expect(find.text('Max parallel runs'), findsNothing);
    });

    testWidgets('New pipeline skips ids already in the list', (tester) async {
      final repo = _FakePipelineRepo();
      final router = GoRouter(
        initialLocation: '/workspaces/$_workspaceId/settings/pipelines',
        routes: [
          GoRoute(
            path: '/workspaces/:workspaceId/settings/pipelines',
            builder: (_, _) => const PipelinesSettingsScreen(),
          ),
          GoRoute(
            path: '/workspaces/:workspaceId/settings/pipelines/:pipelineId',
            builder: (_, state) =>
                Text('editor:${state.pathParameters['pipelineId']}'),
          ),
        ],
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdProvider.overrideWith(
              () => _FixedWorkspaceIdNotifier(_workspaceId),
            ),
            pipelinesProvider(_workspaceId).overrideWith(
              (ref) => Stream.value([
                _pipeline(pipelineId: 'pipeline_1', name: 'Existing'),
                _pipeline(pipelineId: 'pipeline_3', name: 'Other'),
              ]),
            ),
            pipelineTriggersForWorkspaceProvider(
              _workspaceId,
            ).overrideWith((ref) => const Stream.empty()),
            pipelineRepositoryProvider.overrideWithValue(repo),
            pipelineTriggerRepositoryProvider.overrideWithValue(
              _FakeTriggerRepo(),
            ),
            isDemoServerProvider.overrideWith((ref) => false),
          ],
          child: _routedShell(router),
        ),
      );
      await tester.pumpAndSettle();

      await tester.tap(find.text('New pipeline'));
      await tester.pumpAndSettle();

      expect(repo.upserted.single.pipelineId, 'pipeline_2');
      expect(find.text('editor:pipeline_2'), findsOneWidget);
    });

    testWidgets('demo can create a pipeline', (tester) async {
      final repo = _FakePipelineRepo();
      final triggers = _FakeTriggerRepo();
      final router = GoRouter(
        initialLocation: '/workspaces/$_workspaceId/settings/pipelines',
        routes: [
          GoRoute(
            path: '/workspaces/:workspaceId/settings/pipelines',
            builder: (_, _) => const PipelinesSettingsScreen(),
          ),
          GoRoute(
            path: '/workspaces/:workspaceId/settings/pipelines/:pipelineId',
            builder: (_, state) =>
                Text('editor:${state.pathParameters['pipelineId']}'),
          ),
        ],
      );
      addTearDown(router.dispose);

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdProvider.overrideWith(
              () => _FixedWorkspaceIdNotifier(_workspaceId),
            ),
            pipelinesProvider(
              _workspaceId,
            ).overrideWith((ref) => Stream.value(const [])),
            pipelineTriggersForWorkspaceProvider(
              _workspaceId,
            ).overrideWith((ref) => const Stream.empty()),
            pipelineRepositoryProvider.overrideWithValue(repo),
            pipelineTriggerRepositoryProvider.overrideWithValue(triggers),
            isDemoServerProvider.overrideWith((ref) => true),
          ],
          child: _routedShell(router),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('Pipelines cannot run here'), findsNothing);
      await tester.tap(find.text('New pipeline'));
      await tester.pumpAndSettle();

      expect(repo.upserted, hasLength(1));
      expect(find.text('editor:pipeline_1'), findsOneWidget);
    });

    Future<GoRouter> pumpRouted(
      WidgetTester tester, {
      required PipelineDefinition pipeline,
      required PipelineRepository repo,
    }) async {
      final router = GoRouter(
        initialLocation: '/workspaces/$_workspaceId/settings/pipelines',
        routes: [
          GoRoute(
            path: '/workspaces/:workspaceId/settings/pipelines',
            builder: (_, _) => const PipelinesSettingsScreen(),
          ),
          GoRoute(
            path: '/workspaces/:workspaceId/settings/pipelines/:pipelineId',
            builder: (_, state) =>
                Text('editor:${state.pathParameters['pipelineId']}'),
          ),
        ],
      );
      addTearDown(router.dispose);
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdProvider.overrideWith(
              () => _FixedWorkspaceIdNotifier(_workspaceId),
            ),
            pipelinesProvider(
              _workspaceId,
            ).overrideWith((ref) => Stream.value([pipeline])),
            pipelineTriggersForWorkspaceProvider(
              _workspaceId,
            ).overrideWith((ref) => const Stream.empty()),
            pipelineRepositoryProvider.overrideWithValue(repo),
            isDemoServerProvider.overrideWith((ref) => false),
          ],
          child: _routedShell(router),
        ),
      );
      await tester.pumpAndSettle();
      return router;
    }

    testWidgets('clicking a row opens the editor', (tester) async {
      await pumpRouted(
        tester,
        pipeline: _pipeline(),
        repo: _FakePipelineRepo(),
      );

      expect(find.byTooltip('Edit'), findsNothing);
      await tester.tap(find.text('Hello Pipeline'));
      await tester.pumpAndSettle();

      expect(find.text('editor:hello'), findsOneWidget);
    });

    testWidgets('the switch toggles the pipeline without opening it', (
      tester,
    ) async {
      final pipeline = _pipeline();
      final repo = _FakePipelineRepo()..stored = pipeline;
      await pumpRouted(tester, pipeline: pipeline, repo: repo);

      await tester.tap(find.byType(CcSwitch));
      await tester.pumpAndSettle();

      expect(repo.upserted.single.isEnabled, isFalse);
      expect(find.text('editor:hello'), findsNothing);
    });

    testWidgets('the switch and the menu stay in view without hover', (
      tester,
    ) async {
      await pumpRouted(
        tester,
        pipeline: _pipeline(),
        repo: _FakePipelineRepo(),
      );
      expect(find.byType(SettingsHoverReveal), findsNothing);
      expect(find.byType(CcSwitch), findsOneWidget);
      expect(find.byType(CcMenu), findsOneWidget);
    });

    testWidgets('renders empty state when no pipelines exist', (tester) async {
      await tester.pumpWidget(
        _wrap(pipelines: const [], workspaceId: _workspaceId),
      );
      await tester.pumpAndSettle();

      expect(
        find.text('No pipelines yet. Create one to get started.'),
        findsOneWidget,
      );
    });
  });
}
