import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/mode_enforcement_badge.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/space_adapter_enforcement_provider.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
// `flutter_riverpod` does not re-export `Override`; `misc.dart` is its public
// home in riverpod 3.
import 'package:riverpod/misc.dart' show Override;

const _workspaceId = 'ws-1';
const _spaceId = 'ch-1';
const _conversationId = 'conv-1';
const _key = (
  workspaceId: _workspaceId,
  spaceId: _spaceId,
  conversationId: _conversationId,
);

RunSettings _on(String adapterId) =>
    RunSettings(adapterId: adapterId, modelId: 'model-x');

Widget _wrap(Widget child) {
  return CcTheme(
    data: CcThemeData.light(),
    child: MaterialApp(
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: child),
    ),
  );
}

/// The conversation runs on [main] (the workspace default; null when no
/// model is set anywhere).
List<Override> _overrides({required RunSettings? main}) => [
  appPreferencesProvider.overrideWithValue(AppPreferences.inMemory({})),
  runModelOptionsProvider(_workspaceId).overrideWith((ref) async => const []),
  spaceConversationsProvider(
    _spaceId,
  ).overrideWith((ref) => Stream.value(const <Conversation>[])),
  workspaceDefaultRunSettingsProvider(
    _workspaceId,
  ).overrideWith((ref) => Stream.value(main)),
];

Future<void> _pumpBadge(
  WidgetTester tester, {
  required Mode mode,
  required List<Override> overrides,
}) async {
  tester.view.physicalSize = const Size(600, 300);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(() {
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
  await tester.pumpWidget(
    ProviderScope(
      overrides: overrides,
      child: _wrap(ModeEnforcementBadge(settingsKey: _key, currentMode: mode)),
    ),
  );
  await tester.pumpAndSettle();
}

/// A container whose model stream has already delivered, so a
/// synchronous read sees real data rather than the loading state.
Future<ProviderContainer> _primed({required RunSettings? main}) async {
  final container = ProviderContainer(overrides: _overrides(main: main));
  addTearDown(container.dispose);
  // The sources are autoDispose: hold them open for the life of the test.
  final subscriptions = [
    container.listen(
      workspaceDefaultRunSettingsProvider(_workspaceId),
      (_, _) {},
    ),
    container.listen(conversationAdapterEnforcementProvider(_key), (_, _) {}),
  ];
  addTearDown(() {
    for (final s in subscriptions) {
      s.close();
    }
  });
  await container.read(
    workspaceDefaultRunSettingsProvider(_workspaceId).future,
  );
  return container;
}

void main() {
  group('conversationAdapterEnforcementProvider', () {
    test("resolves the conversation's own lane", () async {
      final container = await _primed(main: _on('claude-code'));

      final resolved = container.read(
        conversationAdapterEnforcementProvider(_key),
      );
      expect(resolved?.adapter.id, 'claude-code');
      expect(resolved?.enforcement.enforcesModeGuarantees, isFalse);
    });

    test('a lane the client does not know runs on the built-in loop', () async {
      final container = await _primed(main: _on('openai'));

      final resolved = container.read(
        conversationAdapterEnforcementProvider(_key),
      );
      expect(resolved?.adapter.id, 'cc-harness');
      expect(resolved?.enforcement.enforcesModeGuarantees, isTrue);
    });

    test('is null when no model is set anywhere', () async {
      // Nothing runs until a model is picked, so there is no guarantee to
      // qualify.
      final container = await _primed(main: null);

      expect(
        container.read(conversationAdapterEnforcementProvider(_key)),
        isNull,
      );
    });

    test('is null while the model is still loading', () async {
      final container = ProviderContainer(
        overrides: _overrides(main: _on('claude-code')),
      );
      addTearDown(container.dispose);

      expect(
        container.read(conversationAdapterEnforcementProvider(_key)),
        isNull,
      );
    });
  });

  group('ModeEnforcementBadge', () {
    testWidgets('warns in plan mode on a sandbox-only lane', (tester) async {
      await _pumpBadge(
        tester,
        mode: Mode.plan,
        overrides: _overrides(main: _on('claude-code')),
      );

      expect(find.text('Degraded'), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (w) =>
              w is CcTooltip &&
              (w.message ?? '').contains('relies on the sandbox only') &&
              w.message!.contains('Claude Code') &&
              w.message!.contains('Plan'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('stays silent in chat mode', (tester) async {
      // Chat mode promises no restriction, so there is no promise to walk back.
      await _pumpBadge(
        tester,
        mode: Mode.chat,
        overrides: _overrides(main: _on('claude-code')),
      );

      expect(find.text('Degraded'), findsNothing);
    });

    testWidgets('stays silent on the fully-enforcing harness', (tester) async {
      await _pumpBadge(
        tester,
        mode: Mode.plan,
        overrides: _overrides(main: _on('cc-harness')),
      );

      expect(find.text('Degraded'), findsNothing);
    });

    testWidgets('stays silent with no model set', (tester) async {
      await _pumpBadge(
        tester,
        mode: Mode.plan,
        overrides: _overrides(main: null),
      );

      expect(find.text('Degraded'), findsNothing);
    });

    testWidgets('warns in orchestrate mode too', (tester) async {
      await _pumpBadge(
        tester,
        mode: Mode.orchestrate,
        overrides: _overrides(main: _on('claude-code')),
      );

      expect(find.text('Degraded'), findsOneWidget);
      expect(
        find.byWidgetPredicate(
          (w) => w is CcTooltip && (w.message ?? '').contains('Claude Code'),
        ),
        findsOneWidget,
      );
    });

    testWidgets('hovering the badge shows the tooltip without throwing', (
      tester,
    ) async {
      await _pumpBadge(
        tester,
        mode: Mode.plan,
        overrides: _overrides(main: _on('claude-code')),
      );

      final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await gesture.addPointer(location: Offset.zero);
      addTearDown(gesture.removePointer);
      await tester.pump();
      await gesture.moveTo(tester.getCenter(find.text('Degraded')));
      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.textContaining('relies on the sandbox only'), findsOneWidget);
    });
  });
}
