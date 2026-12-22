import 'dart:async';

import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/run_settings_recovery.dart';
import 'package:control_center/features/messaging/providers/conversation_run_settings_provider.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

final _option = RunModelOption(
  adapterId: 'harness',
  adapterName: 'Built-in',
  modelId: 'claude-x',
  name: 'Claude X',
);

const _providersPage = 'Providers page';

RemoteRpcException _refused(String kind, {String? source}) =>
    RemoteRpcException(-32000, 'server words', {
      'kind': kind,
      'source': ?source,
    });

final _default = RunSettings(adapterId: 'claude-code', modelId: 'opus');

/// [attemptWithRunSettings], the way forward the thread start and the
/// conflict hand-off take when the server refuses their run settings.
void main() {
  late AppLocalizations l10n;
  late WidgetRef hostRef;
  late BuildContext hostContext;
  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<AppPreferences> pump(
    WidgetTester tester, {
    required List<RunModelOption> models,
    Map<String, String> failedLanes = const {},
    RunSettings? workspaceDefault,
  }) async {
    tester.view.physicalSize = const Size(900, 800);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final prefs = AppPreferences.inMemory({});
    final router = GoRouter(
      initialLocation: '/c',
      routes: [
        GoRoute(
          path: '/c',
          builder: (_, _) => Scaffold(
            body: CcToastScope(
              child: Consumer(
                builder: (context, ref, _) {
                  hostRef = ref;
                  hostContext = context;
                  // What the composer watches while it is on screen.
                  ref
                    ..watch(workspaceDefaultRunSettingsProvider('ws-1'))
                    ..watch(runModelListingProvider('ws-1'));
                  return const SizedBox.expand();
                },
              ),
            ),
          ),
        ),
        GoRoute(
          path: settingsAdaptersRoute(':ws'),
          builder: (_, _) => const Text(_providersPage),
        ),
      ],
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          appPreferencesProvider.overrideWithValue(prefs),
          runModelListingProvider('ws-1').overrideWith(
            (ref) async => (models: models, failedLanes: failedLanes),
          ),
          workspaceDefaultRunSettingsProvider(
            'ws-1',
          ).overrideWith((ref) => Stream.value(workspaceDefault)),
          isServerOwnerProvider.overrideWithValue(true),
        ],
        child: CcTheme(
          data: CcThemeData.light(),
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      ),
    );
    await tester.pump();
    return prefs;
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  testWidgets('a model the workspace cannot run is said, the picker opens, '
      'and the call goes once more on the pick', (tester) async {
    final prefs = await pump(tester, models: [_option]);
    final tried = <RunSettings?>[];
    final stale = RunSettings(adapterId: 'harness', modelId: 'gone');
    final result = attemptWithRunSettings<String>(
      context: hostContext,
      ref: hostRef,
      workspaceId: 'ws-1',
      settings: stale,
      attempt: (settings) async {
        tried.add(settings);
        if (tried.length == 1) {
          throw _refused('run_settings_unavailable');
        }
        return 'conv-2';
      },
    );
    await settle(tester);
    expect(find.text(l10n.refusalRunSettingsUnavailable), findsOneWidget);
    expect(find.text(l10n.runSettingsDialogTitle), findsOneWidget);

    await tester.tap(find.text('Claude X').last);
    await tester.pump();
    await tester.tap(find.text(l10n.apply));
    await settle(tester);

    expect(await result, 'conv-2');
    expect(tried, hasLength(2));
    expect(tried.last?.modelId, 'claude-x');
    expect(readLastRunSettingsPick(prefs, 'ws-1')?.modelId, 'claude-x');
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('a workspace default the server cannot run is said as the '
      'default, and the picker does not offer it again', (tester) async {
    // The list still has the default (read before the server lost it), so
    // only the refusal itself keeps it off the picker.
    await pump(
      tester,
      models: [
        _option,
        RunModelOption(
          adapterId: 'claude-code',
          adapterName: 'Claude Code',
          modelId: 'opus',
          name: 'Opus',
        ),
      ],
      workspaceDefault: _default,
    );
    final tried = <RunSettings?>[];
    final result = attemptWithRunSettings<String>(
      context: hostContext,
      ref: hostRef,
      workspaceId: 'ws-1',
      settings: null,
      attempt: (settings) async {
        tried.add(settings);
        if (tried.length == 1) {
          throw _refused(
            'run_settings_unavailable',
            source: 'workspace_default',
          );
        }
        return 'conv-2';
      },
    );
    await settle(tester);
    expect(
      find.text(l10n.refusalRunSettingsDefaultUnavailable),
      findsOneWidget,
    );
    expect(find.text(l10n.runSettingsMissing), findsNothing);
    expect(find.text(l10n.runSettingsDialogTitle), findsOneWidget);
    expect(find.text(l10n.runSettingsUseDefault), findsNothing);

    // The refusal's toast lies over the dialog's buttons until it goes.
    await tester.pump(const Duration(seconds: 6));
    await settle(tester);
    await tester.tap(find.text('Claude X').last);
    await tester.pump();
    await tester.tap(find.text(l10n.apply));
    await settle(tester);
    expect(await result, 'conv-2');
    expect(tried.last?.modelId, 'claude-x');
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('a refused model of the conversation\'s own leaves a runnable '
      'default on offer', (tester) async {
    final runnable = RunSettings(adapterId: 'harness', modelId: 'claude-x');
    await pump(tester, models: [_option], workspaceDefault: runnable);
    final result = attemptWithRunSettings<String>(
      context: hostContext,
      ref: hostRef,
      workspaceId: 'ws-1',
      settings: RunSettings(adapterId: 'harness', modelId: 'gone'),
      attempt: (_) async =>
          throw _refused('run_settings_unavailable', source: 'conversation'),
    );
    await settle(tester);
    expect(find.text(l10n.refusalRunSettingsUnavailable), findsOneWidget);
    expect(find.text(l10n.runSettingsUseDefault), findsOneWidget);
    await tester.tap(find.text(l10n.cancel));
    await settle(tester);
    expect(await result, isNull);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('when nothing can run, the owner is told and taken to the '
      'providers, and the call is not tried again', (tester) async {
    await pump(tester, models: const []);
    var tries = 0;
    final result = attemptWithRunSettings<String>(
      context: hostContext,
      ref: hostRef,
      workspaceId: 'ws-1',
      settings: null,
      attempt: (_) async {
        tries++;
        throw _refused('run_settings_missing');
      },
    );
    await settle(tester);
    expect(await result, isNull);
    expect(tries, 1);
    expect(find.text(l10n.runSettingsDialogTitle), findsNothing);
    expect(find.text(_providersPage), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('any other refusal is said in words, with no picker', (
    tester,
  ) async {
    await pump(tester, models: [_option]);
    final result = attemptWithRunSettings<String>(
      context: hostContext,
      ref: hostRef,
      workspaceId: 'ws-1',
      settings: null,
      attempt: (_) async => throw _refused('space_archived'),
    );
    await settle(tester);
    expect(await result, isNull);
    expect(find.text(l10n.refusalSpaceArchived), findsOneWidget);
    expect(find.text(l10n.runSettingsDialogTitle), findsNothing);
    await tester.pump(const Duration(seconds: 6));
  });
}
