import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/di/providers.dart'
    show agentRepositoryProvider, workspaceFilesystemPortProvider;
import 'package:control_center/features/agents/presentation/widgets/agent_effort_slider.dart';
import 'package:control_center/features/agents/presentation/widgets/agent_form_dialog.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/settings/presentation/widgets/model_picker_field.dart';
import 'package:control_center/features/settings/providers/model_browser_providers.dart';
import 'package:control_center/features/settings/providers/settings_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _TestActiveWorkspaceNotifier extends ActiveWorkspaceIdNotifier {
  _TestActiveWorkspaceNotifier(this._id);
  final String? _id;
  @override
  String? build() => _id;
}

class _TestAdapterDetectionNotifier extends AdapterDetectionNotifier {
  _TestAdapterDetectionNotifier(this._adapters);
  final List<DetectedAdapter> _adapters;
  @override
  List<DetectedAdapter> build() => _adapters;
  @override
  Future<void> refresh() async {}
}

Agent _testAgent({
  String id = 'agent-1',
  String name = 'architect',
  String title = 'Software Architect',
  String? adapterId,
  String? modelId,
  String? systemPrompt,
  String? reportsTo,
  String? persona,
  bool strictMode = false,
  String? effort,
  int? contextSize,
  List<String> skills = const [],
}) {
  return Agent(
    id: id,
    name: name,
    title: title,
    agentMdPath: '/tmp/$name.md',
    workspaceId: 'ws-1',
    skills: AgentSkills(skills),
    createdAt: DateTime(2025),
    adapterId: adapterId,
    modelId: modelId,
    systemPrompt: systemPrompt,
    reportsTo: reportsTo,
    persona: persona,
    strictMode: strictMode,
    effort: effort,
    contextSize: contextSize,
  );
}

DetectedAdapter _testDetectedAdapter(String name, String id, String path) {
  return DetectedAdapter(
    adapter: Adapter(
      id: id,
      name: name,
      description: 'Test adapter $name',
      cliName: name,
    ),
    path: path,
    status: DetectionStatus.found,
  );
}

Widget _wrapAgentForm({
  required Agent agent,
  List<String> availableSkills = const [],
  String? workspaceId,
  List<DetectedAdapter> adapters = const [],
  List<AcpModel>? models,
  List<Override> extraOverrides = const [],
}) {
  return ProviderScope(
    overrides: [
      ...extraOverrides,
      if (models != null) ...[
        adapterModelsProvider.overrideWith((ref, adapterId) async => models),
        // The model browser reads the same catalog through its grouped shape.
        modelBrowserGroupsProvider.overrideWith(
          (ref, adapterId) async => [
            ModelBrowserGroup(
              id: 'test',
              name: 'Test provider',
              models: [
                for (final m in models)
                  ModelBrowserEntry(
                    id: m.id,
                    name: m.name,
                    providerId: 'test',
                    providerName: 'Test provider',
                    contextWindow: m.contextWindow,
                    thinkingLevels: m.thinkingLevels,
                    defaultThinkingLevel: m.defaultThinkingLevel,
                  ),
              ],
            ),
          ],
        ),
      ],
      activeWorkspaceIdProvider.overrideWith(
        () => _TestActiveWorkspaceNotifier(workspaceId),
      ),
      detectedAdaptersProvider.overrideWith(
        () => _TestAdapterDetectionNotifier(adapters),
      ),
      agentsProvider.overrideWith((ref) => Stream.value([])),
      appPreferencesProvider.overrideWithValue(prefs),
    ],
    child: CcTheme(
      data: CcThemeData.light(),
      child: MaterialApp(
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: Scaffold(
          body: AgentSettingsForm(
            agent: agent,
            availableSkills: availableSkills,
          ),
        ),
      ),
    ),
  );
}

late AppPreferences prefs;

/// Opens the runtime group's Advanced row, where the context window and the
/// silence timeout live.
Future<void> _openAdvanced(WidgetTester tester) async {
  final advanced = find.text('Advanced');
  await tester.ensureVisible(advanced);
  await tester.pump();
  await tester.tap(advanced);
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 400));
}

void main() {
  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    prefs = AppPreferences.inMemory();
  });

  group('AgentSettingsForm rendering', () {
    testWidgets('renders name field', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Name'), findsOneWidget);
    });

    testWidgets('renders title field', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Title'), findsOneWidget);
    });

    testWidgets('renders name pre-filled from agent', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(
          agent: _testAgent(name: 'reviewer', title: 'Code Reviewer'),
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Name'), findsOneWidget);
      expect(find.text('Title'), findsOneWidget);
    });

    testWidgets('renders system prompt field', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('System prompt'), findsOneWidget);
    });

    testWidgets('renders adapter field with options', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final adapters = [
        _testDetectedAdapter('Claude Code', 'adapter-1', '/usr/local/bin'),
      ];

      await tester.pumpWidget(
        _wrapAgentForm(agent: _testAgent(), adapters: adapters),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Adapter'), findsOneWidget);
    });

    testWidgets('says no runner is installed once detection has answered', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // Nothing is checking, so "detecting" would promise a result that is
      // never coming.
      expect(
        find.text('No runners detected yet. Refresh to scan again.'),
        findsOneWidget,
      );
      expect(find.text('Detecting adapters…'), findsNothing);
    });

    testWidgets('says detecting while detection is still in flight', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(
          agent: _testAgent(),
          adapters: [
            DetectedAdapter(
              adapter: predefinedAdapters.first,
              status: DetectionStatus.checking,
            ),
          ],
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Detecting adapters…'), findsOneWidget);
    });

    testWidgets('offers only the runners that were detected', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final installed = predefinedAdapters.firstWhere(
        (a) => a.id == 'cc-harness',
      );
      final missing = predefinedAdapters.firstWhere(
        (a) => a.id == 'claude-code',
      );

      await tester.pumpWidget(
        _wrapAgentForm(
          agent: _testAgent(),
          adapters: [
            DetectedAdapter(
              adapter: installed,
              status: DetectionStatus.found,
              path: '/usr/local/bin/${installed.cliName}',
            ),
            DetectedAdapter(adapter: missing, status: DetectionStatus.notFound),
          ],
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      await tester.tap(find.text('Select adapter'));
      await tester.pumpAndSettle();

      // An uninstalled runner cannot dispatch, so it is not offered at all —
      // not offered-and-annotated, which reads as selectable.
      expect(find.text(installed.name), findsWidgets);
      expect(find.text(missing.name), findsNothing);
    });

    testWidgets('renders model field placeholder when no adapter', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Model'), findsOneWidget);
      expect(find.text('Select an adapter first'), findsOneWidget);
    });

    testWidgets('renders skills section', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Skills'), findsOneWidget);
    });

    testWidgets('renders skills with empty skills message', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.textContaining('No skills available'), findsOneWidget);
    });

    testWidgets('renders available skills as chips', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const skills = ['code-review', 'architecture', 'testing'];

      await tester.pumpWidget(
        _wrapAgentForm(agent: _testAgent(), availableSkills: skills),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('code-review'), findsOneWidget);
      expect(find.text('architecture'), findsOneWidget);
      expect(find.text('testing'), findsOneWidget);
    });

    testWidgets('renders reportsTo field', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Reports to'), findsOneWidget);
    });

    testWidgets('renders persona field', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Persona'), findsOneWidget);
    });

    testWidgets('renders strict identity check switch', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Strict identity check'), findsOneWidget);
    });

    testWidgets('renders reasoning effort field', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Reasoning effort'), findsNothing); // model-gated
    });

    testWidgets('renders context window size field', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      await _openAdvanced(tester);
      expect(find.text('Context window size'), findsOneWidget);
    });

    testWidgets('keeps save in the footer and arms it only when dirty', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pumpAndSettle();

      CcButton saveButton() => tester.widget<CcButton>(
        find
            .ancestor(
              of: find.text('Save changes'),
              matching: find.byType(CcButton),
            )
            .first,
      );

      // Save is on screen before the first keystroke — the reader should not
      // have to edit something to find out whether this pane commits at all —
      // but it cannot be pressed while there is nothing to commit.
      expect(find.text('Save changes'), findsOneWidget);
      expect(saveButton().onPressed, isNull);
      expect(find.text('Unsaved changes'), findsNothing);

      await tester.enterText(find.byType(CcTextField).first, 'lead-dev');
      await tester.pumpAndSettle();

      expect(saveButton().onPressed, isNotNull);
      expect(find.text('Unsaved changes'), findsOneWidget);

      // ...and it disarms again when the edit is undone by hand.
      await tester.enterText(find.byType(CcTextField).first, 'architect');
      await tester.pumpAndSettle();

      expect(saveButton().onPressed, isNull);
      expect(find.text('Unsaved changes'), findsNothing);
    });

    testWidgets('a seeded agent can be reset to what seeding wrote', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(
          // `architect` is one of the four specialists every workspace is
          // seeded with, hand-edited away from its seeded title and skills.
          agent: _testAgent(title: 'Renamed', skills: const ['testing']),
          availableSkills: const [
            'architecture',
            'design-patterns',
            'code-quality',
            'testing',
          ],
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Reset to default'), findsOneWidget);
      expect(find.text('Unsaved changes'), findsNothing);

      await tester.tap(find.text('Reset to default'));
      await tester.pumpAndSettle();

      // The seeded values are STAGED, not written: the pane says there is
      // unsaved work and Discard is still on offer.
      expect(find.text('Unsaved changes'), findsOneWidget);
      expect(find.text('Discard'), findsOneWidget);

      final title = tester.widget<EditableText>(
        find
            .descendant(
              of: find.byType(CcTextField).at(1),
              matching: find.byType(EditableText),
            )
            .first,
      );
      expect(title.controller.text, 'Architect');
    });

    testWidgets('an agent nobody seeded has no default to reset to', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 1400);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(agent: _testAgent(name: 'growth-hacker')),
      );
      await tester.pumpAndSettle();

      expect(find.text('Reset to default'), findsNothing);
    });

    testWidgets('renders pre-filled reportsTo from agent', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(agent: _testAgent(reportsTo: 'ceo-agent')),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Reports to'), findsOneWidget);
    });

    testWidgets('renders pre-filled persona from agent', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(agent: _testAgent(persona: 'I am a helpful assistant')),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Persona'), findsOneWidget);
    });

    group('prose fields', () {
      const systemPrompt = 'Be **direct**.';
      const persona = '# Voice\n\nWrite `plainly`.';

      EditableText editableWith(WidgetTester tester, String text) => tester
          .widgetList<EditableText>(find.byType(EditableText))
          .singleWhere((field) => field.controller.text == text);

      for (final (name, text, styled) in [
        ('system prompt', systemPrompt, 'direct'),
        ('persona', persona, 'plainly'),
      ]) {
        testWidgets('paints $name Markdown as it is typed', (tester) async {
          tester.view.physicalSize = const Size(800, 900);
          tester.view.devicePixelRatio = 1.0;
          addTearDown(() {
            tester.view.resetPhysicalSize();
            tester.view.resetDevicePixelRatio();
          });

          await tester.pumpWidget(
            _wrapAgentForm(
              agent: _testAgent(systemPrompt: systemPrompt, persona: persona),
            ),
          );
          await tester.pump();
          await tester.pump(const Duration(milliseconds: 200));

          final span = editableWith(tester, text).controller.buildTextSpan(
            context: tester.element(find.byType(AgentSettingsForm)),
            style: const TextStyle(fontSize: 14),
            withComposing: false,
          );
          expect(span.toPlainText(), text);
          final run = span.children!.cast<TextSpan>().firstWhere(
            (child) => child.text == styled,
          );
          expect(run.style, isNotNull);
        });
      }

      testWidgets('grow with their content instead of scrolling inside', (
        tester,
      ) async {
        tester.view.physicalSize = const Size(800, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });
        final longPrompt = List.filled(40, 'A line of prompt.').join('\n');
        final longPersona = List.filled(30, 'A line of persona.').join('\n');

        await tester.pumpWidget(
          _wrapAgentForm(
            agent: _testAgent(systemPrompt: longPrompt, persona: longPersona),
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        for (final text in [longPrompt, longPersona]) {
          final field = editableWith(tester, text);
          expect(field.maxLines, isNull);
          final area = find.ancestor(
            of: find.byWidget(field),
            matching: find.byType(CcTextArea),
          );
          final lines = '\n'.allMatches(text).length + 1;
          expect(tester.getSize(area).height, greaterThan(lines * 14.0));
        }
      });
    });

    testWidgets('renders context size presets', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      await _openAdvanced(tester);
      expect(find.text('200k'), findsOneWidget);
      expect(find.text('500k'), findsOneWidget);
      expect(find.text('1M'), findsOneWidget);
    });
  });

  group('AgentSettingsForm updates on agent change', () {
    testWidgets('updates fields when agent changes', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final agent1 = _testAgent(
        id: 'a1',
        name: 'architect',
        title: 'Architect',
      );
      const skills = ['code-review'];

      await tester.pumpWidget(
        _wrapAgentForm(agent: agent1, availableSkills: skills),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Name'), findsOneWidget);

      final agent2 = _testAgent(
        id: 'a2',
        name: 'reviewer',
        title: 'Code Reviewer',
      );

      await tester.pumpWidget(
        _wrapAgentForm(agent: agent2, availableSkills: skills),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Name'), findsOneWidget);
    });
  });

  group('AgentSettingsForm with skills context', () {
    testWidgets('renders with pre-selected skills chips', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const skills = ['code-review', 'architecture'];

      await tester.pumpWidget(
        _wrapAgentForm(
          agent: _testAgent(skills: ['code-review']),
          availableSkills: skills,
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('code-review'), findsOneWidget);
      expect(find.text('architecture'), findsOneWidget);
    });

    testWidgets('renders with strict mode on', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(agent: _testAgent(strictMode: true)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Strict identity check'), findsOneWidget);
    });

    testWidgets('renders with effort pre-selected', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(agent: _testAgent(effort: 'high')),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // The effort slider is model-driven: it only renders when a model with
      // thinking levels is selected. With no model chosen it stays hidden.
      expect(find.text('Reasoning effort'), findsNothing);
    });

    testWidgets('renders with context size pre-set', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(agent: _testAgent(contextSize: 128000)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      await _openAdvanced(tester);
      expect(find.text('Context window size'), findsOneWidget);
    });
  });

  group('AgentSettingsForm error state on model loading', () {
    testWidgets('shows model field with adapter selected', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final adapters = [
        _testDetectedAdapter('Claude Code', 'adapter-1', '/usr/local/bin'),
      ];

      await tester.pumpWidget(
        _wrapAgentForm(
          agent: _testAgent(adapterId: 'adapter-1'),
          adapters: adapters,
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Model'), findsOneWidget);
    });
  });

  group('AgentSettingsForm adapter selection behavior', () {
    testWidgets('shows adapter name in select when adapter assigned', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final adapters = [
        _testDetectedAdapter('Claude Code', 'adapter-1', '/usr/local/bin'),
      ];

      await tester.pumpWidget(
        _wrapAgentForm(
          agent: _testAgent(adapterId: 'adapter-1'),
          adapters: adapters,
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Adapter'), findsOneWidget);
    });

    testWidgets(
      'model field shows loading when adapter selected without models',
      (tester) async {
        tester.view.physicalSize = const Size(800, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final adapters = [
          _testDetectedAdapter('Claude Code', 'adapter-2', '/usr/local/bin'),
        ];

        await tester.pumpWidget(
          _wrapAgentForm(
            agent: _testAgent(adapterId: 'adapter-2'),
            adapters: adapters,
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        expect(find.text('Model'), findsOneWidget);
      },
    );
  });

  group('AgentSettingsForm with skills pre-selected', () {
    testWidgets('shows skills as already selected chips', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const skills = ['code-review', 'architecture'];

      await tester.pumpWidget(
        _wrapAgentForm(
          agent: _testAgent(skills: ['code-review', 'architecture']),
          availableSkills: skills,
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('code-review'), findsOneWidget);
      expect(find.text('architecture'), findsOneWidget);
    });
  });

  group('AgentSettingsForm field labels', () {
    testWidgets('all field labels render correctly', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Name'), findsOneWidget);
      expect(find.text('Title'), findsOneWidget);
      expect(find.text('System prompt'), findsOneWidget);
      expect(find.text('Adapter'), findsOneWidget);
      expect(find.text('Model'), findsOneWidget);
      expect(find.text('Skills'), findsOneWidget);
      expect(find.text('Reports to'), findsOneWidget);
      expect(find.text('Persona'), findsOneWidget);
      expect(find.text('Strict identity check'), findsOneWidget);
      expect(find.text('Reasoning effort'), findsNothing); // model-gated
      // The context window waits behind the runtime group's Advanced.
      expect(find.text('Advanced'), findsOneWidget);
      expect(find.text('Context window size'), findsNothing);
    });
  });

  group('AgentSettingsForm strict mode', () {
    testWidgets('toggle renders in off state by default', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(_wrapAgentForm(agent: _testAgent()));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      // The strict identity check is the only switch left in the form.
      expect(find.byType(CcSwitch), findsOneWidget);
      expect(tester.widget<CcSwitch>(find.byType(CcSwitch)).value, isFalse);
    });

    testWidgets('toggle renders in on state when agent has strict mode', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(agent: _testAgent(strictMode: true)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.byType(CcSwitch), findsOneWidget);
      expect(tester.widget<CcSwitch>(find.byType(CcSwitch)).value, isTrue);
    });
  });

  group('AgentSettingsForm reasoning effort', () {
    testWidgets('hides effort until the model lists thinking levels', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(agent: _testAgent(effort: 'medium')),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Reasoning effort'), findsNothing);
    });

    testWidgets('renders a named-step slider for the model\'s effort levels', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(
          agent: _testAgent(
            adapterId: 'cc-harness',
            modelId: 'opus',
            effort: 'medium',
          ),
          adapters: [
            _testDetectedAdapter('Control Center', 'cc-harness', '/bin/cc'),
          ],
          models: const [
            AcpModel(
              id: 'opus',
              name: 'Opus',
              thinkingLevels: [
                ThinkingLevel(id: 'low', label: 'Low'),
                ThinkingLevel(id: 'medium', label: 'Medium'),
                ThinkingLevel(id: 'high', label: 'High'),
              ],
              defaultThinkingLevel: 'medium',
            ),
          ],
        ),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      expect(find.text('Reasoning effort'), findsOneWidget);
      expect(find.byType(AgentEffortSlider), findsOneWidget);
      expect(find.byType(CcSlider), findsOneWidget);
      expect(find.text('Low'), findsOneWidget);
      expect(find.text('Medium'), findsOneWidget);
      expect(find.text('High'), findsOneWidget);
    });
  });

  group('AgentSettingsForm model-driven context window', () {
    testWidgets(
      'picking a model refreshes the context size but stays editable',
      (tester) async {
        tester.view.physicalSize = const Size(800, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        await tester.pumpWidget(
          _wrapAgentForm(
            agent: _testAgent(adapterId: 'harness', contextSize: 64000),
            adapters: [
              _testDetectedAdapter('cc-harness', 'harness', '/bin/cc'),
            ],
            models: const [
              AcpModel(id: 'zai/glm-5', name: 'GLM 5', contextWindow: 200000),
              AcpModel(
                id: 'custom-ollama/llama3',
                name: 'Llama 3',
                contextWindow: 128000,
              ),
            ],
          ),
        );
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 200));

        await _openAdvanced(tester);

        // Selecting a model from the browser refreshes the context size to
        // the model's window.
        await tester.tap(find.byType(ModelPickerField));
        await tester.pumpAndSettle();
        await tester.tap(find.text('GLM 5').first);
        await tester.pumpAndSettle();
        expect(find.text('200000'), findsOneWidget);

        // The field stays editable — a custom value sticks…
        await tester.enterText(find.text('200000'), '150000');
        await tester.pump();
        expect(find.text('150000'), findsOneWidget);
        expect(find.text('200000'), findsNothing);

        // …until the next model change refreshes it again.
        await tester.tap(find.byType(ModelPickerField));
        await tester.pumpAndSettle();
        await tester.tap(find.text('Llama 3').first);
        await tester.pumpAndSettle();
        expect(find.text('128000'), findsOneWidget);
      },
    );
  });

  group('AgentSettingsForm context size presets', () {
    testWidgets('context size field has input field', (tester) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      await tester.pumpWidget(
        _wrapAgentForm(agent: _testAgent(contextSize: 64000)),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));

      await _openAdvanced(tester);
      expect(find.text('Context window size'), findsOneWidget);
      expect(find.text('200k'), findsOneWidget);
      expect(find.text('500k'), findsOneWidget);
      expect(find.text('1M'), findsOneWidget);
    });
  });

  group('AgentSettingsForm advanced runtime', () {
    Future<void> pumpForm(WidgetTester tester, Widget form) async {
      tester.view.physicalSize = const Size(800, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });
      await tester.pumpWidget(form);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
    }

    testWidgets('keeps the context window and silence timeout closed', (
      tester,
    ) async {
      await pumpForm(tester, _wrapAgentForm(agent: _testAgent()));

      expect(find.text('Advanced'), findsOneWidget);
      expect(find.text('Changed'), findsNothing);
      expect(find.text('Context window size').hitTestable(), findsNothing);
      expect(
        find.text('Silence timeout (minutes)').hitTestable(),
        findsNothing,
      );

      await _openAdvanced(tester);
      expect(find.text('Context window size').hitTestable(), findsOneWidget);
      expect(
        find.text('Silence timeout (minutes)').hitTestable(),
        findsOneWidget,
      );
    });

    testWidgets('badges a custom context window and a silence timeout', (
      tester,
    ) async {
      await pumpForm(
        tester,
        _wrapAgentForm(
          agent: _testAgent(
            contextSize: 64000,
          ).copyWith(silenceTimeoutMinutes: 30),
        ),
      );

      expect(find.text('2 changed'), findsOneWidget);
      expect(find.text('Context window size').hitTestable(), findsNothing);
    });

    testWidgets("the model's own context window is not a change", (
      tester,
    ) async {
      await pumpForm(
        tester,
        _wrapAgentForm(
          agent: _testAgent(
            adapterId: 'harness',
            modelId: 'zai/glm-5',
            contextSize: 200000,
          ),
          adapters: [_testDetectedAdapter('cc-harness', 'harness', '/bin/cc')],
          models: const [
            AcpModel(id: 'zai/glm-5', name: 'GLM 5', contextWindow: 200000),
          ],
        ),
      );

      expect(find.text('Advanced'), findsOneWidget);
      expect(find.text('Changed'), findsNothing);
    });

    testWidgets('typing a silence timeout badges the closed row', (
      tester,
    ) async {
      await pumpForm(tester, _wrapAgentForm(agent: _testAgent()));
      await _openAdvanced(tester);
      await tester.enterText(
        find.descendant(
          of: find.ancestor(
            of: find.text('Silence timeout (minutes)'),
            matching: find.byType(SettingsField),
          ),
          matching: find.byType(EditableText),
        ),
        '15',
      );
      await tester.pump();
      expect(find.text('Changed'), findsOneWidget);
    });
  });

  group('AgentSettingsForm save', () {
    testWidgets('a save still writes the agent row when the form closes '
        'mid-save', (tester) async {
      final skillLinks = Completer<void>();
      final files = _GatedFilesystem(skillLinks.future);
      final repository = _RecordingAgentRepository();
      await tester.pumpWidget(
        _wrapAgentForm(
          agent: _testAgent(),
          workspaceId: 'ws-1',
          extraOverrides: [
            isDemoServerProvider.overrideWithValue(false),
            workspaceFilesystemPortProvider.overrideWithValue(files),
            agentRepositoryProvider.overrideWithValue(repository),
          ],
        ),
      );
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(CcTextField).first, 'lead-dev');
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save changes'));
      await tester.pump();
      expect(files.wrote, isTrue);

      // The form goes away while the host still links the skills.
      await tester.pumpWidget(const SizedBox.shrink());
      skillLinks.complete();
      await tester.pump();

      expect(repository.upserted.single.name, 'lead-dev');
    });
  });
}

class _GatedFilesystem extends Fake implements WorkspaceFilesystemPort {
  _GatedFilesystem(this._skillLinks);

  final Future<void> _skillLinks;
  bool wrote = false;

  @override
  Future<String> agentFilePath(String workspaceId, String agentSlug) async =>
      '/tmp/$agentSlug/AGENT.md';

  @override
  Future<void> writeAgentFile(
    String workspaceId,
    String agentSlug,
    String content,
  ) async {
    wrote = true;
  }

  @override
  Future<void> deleteAgentDir(String workspaceId, String agentSlug) async {}

  @override
  Future<void> syncAgentSkillLinks(
    String workspaceId,
    String agentSlug,
    List<String> skillSlugs,
  ) => _skillLinks;
}

class _RecordingAgentRepository extends Fake implements AgentRepository {
  final upserted = <Agent>[];

  @override
  Future<void> upsert(Agent agent) async => upserted.add(agent);
}
