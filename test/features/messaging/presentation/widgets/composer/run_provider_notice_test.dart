import 'dart:async';

import 'package:cc_data/cc_data.dart'
    show RpcRunModelsRepository, RunModelListing;
import 'package:cc_domain/core/domain/value_objects/entity_ref.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_domain/features/settings/domain/repositories/harness_provider_repository.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/conversation_run_settings_chip.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_input_bar.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/space_attachment_upload_provider.dart';
import 'package:control_center/features/messaging/providers/space_composer_submit.dart';
import 'package:control_center/features/settings/providers/harness_providers_providers.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:control_center/shared/widgets/run_settings/run_model_lanes_note.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

class _Workspace extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => 'ws-1';
}

/// Records a send, or refuses it with the next of [refusals]; the rest of
/// the port is never reached here.
class _Port implements MessagingPort {
  String? sent;
  final List<Object> refusals = [];
  int attempts = 0;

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
    attempts++;
    if (refusals.isNotEmpty) {
      throw refusals.removeAt(0);
    }
    sent = content;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// Takes a saved key; nothing else of the repository is reached here.
class _Providers implements HarnessProviderRepository {
  @override
  Future<void> saveApiKey({
    required String providerId,
    required String apiKey,
    String? baseUrl,
    String? accountLabel,
  }) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

/// `runModels.list` as the server answers it, recording whether each read
/// asked for a fresh list (`refresh`).
class _Repo implements RpcRunModelsRepository {
  _Repo(this.answer);

  Future<RunModelListing> Function() answer;
  final List<bool> refreshes = [];

  /// Every read of another workspace than `ws-1`, with its `refresh`.
  final List<(String, bool)> elsewhere = [];

  @override
  Future<RunModelListing> listing({
    required String workspaceId,
    required bool refresh,
  }) {
    if (workspaceId != 'ws-1') {
      elsewhere.add((workspaceId, refresh));
      return Future.value((
        models: [_option],
        failedLanes: const <String, String>{},
      ));
    }
    refreshes.add(refresh);
    return answer();
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _option = RunModelOption(
  adapterId: 'harness',
  adapterName: 'Built-in',
  modelId: 'claude-x',
  name: 'Claude X',
);

const _providersPage = 'Providers page';

/// The composer of a conversation while the server lists no model for the
/// workspace, or its model list could not be read: the notice, the model
/// chip and the send button. The list is faked at `runModels.list`'s own
/// shape (models and failed lanes), so readiness is derived as in the app.
void main() {
  late AppLocalizations l10n;
  late WidgetRef settingsRef;
  late BuildContext composerContext;
  RunSettings? written;
  late _Repo repo;
  int listCalls() => repo.refreshes.length;
  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<({_Port port, GoRouter router})> pump(
    WidgetTester tester, {
    required bool? ready,
    bool owner = true,
    RunSettings? workspaceDefault,
    TextDirection textDirection = TextDirection.ltr,
    double width = 900,
    List<RunModelOption> Function()? listed,
    Map<String, String> failedLanes = const {},
    bool becomesDefault = false,
  }) async {
    tester.view.physicalSize = Size(width, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final port = _Port();
    final router = GoRouter(
      initialLocation: '/c',
      routes: [
        GoRoute(
          path: '/c',
          builder: (_, _) => Consumer(
            builder: (context, ref, child) {
              settingsRef = ref;
              return child!;
            },
            child: Scaffold(
              body: CcToastScope(
                child: Builder(
                  builder: (context) {
                    composerContext = context;
                    return const Align(
                      alignment: Alignment.bottomCenter,
                      child: SpaceInputBar(
                        spaceId: 'ch-1',
                        conversationId: 'conv-1',
                      ),
                    );
                  },
                ),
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
          appPreferencesProvider.overrideWithValue(AppPreferences.inMemory({})),
          runModelsRepositoryProvider.overrideWithValue(
            repo = _Repo(() {
              final models = switch (ready) {
                _ when listed != null => listed(),
                true => [_option],
                false => const <RunModelOption>[],
                // Still loading.
                null => null,
              };
              return models == null
                  ? Completer<RunModelListing>().future
                  : Future.value((models: models, failedLanes: failedLanes));
            }),
          ),
          workspaceDefaultRunSettingsProvider(
            'ws-1',
          ).overrideWith((ref) => Stream.value(workspaceDefault)),
          spaceConversationsProvider(
            'ch-1',
          ).overrideWith((ref) => Stream.value(const <Conversation>[])),
          spaceAttachmentUploadServiceProvider.overrideWith(
            (ref, workspaceId) => SpaceAttachmentUploadService(
              workspaceId: workspaceId,
              uploadUrl: 'https://example.invalid/upload',
              discardFile: (_, _) async {},
              post: (_, {headers, body}) => throw StateError('no upload'),
            ),
          ),
          spacesProvider.overrideWithValue(const AsyncData([])),
          activeWorkspaceIdProvider.overrideWith(_Workspace.new),
          messagingServiceProvider.overrideWithValue(port),
          isServerOwnerProvider.overrideWithValue(owner),
          harnessProviderRepositoryProvider.overrideWithValue(_Providers()),
          conversationRunSettingsWriteProvider.overrideWithValue(({
            required workspaceId,
            required conversationId,
            runSettings,
          }) async {
            written = runSettings;
            return becomesDefault;
          }),
        ],
        child: CcTheme(
          data: CcThemeData.light(),
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            builder: (context, child) =>
                Directionality(textDirection: textDirection, child: child!),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    return (port: port, router: router);
  }

  // The composer shows its send in progress while the picker is open, so
  // the frames are pumped rather than settled.
  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 8; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  CcButton sendButton(WidgetTester tester) => tester.widget<CcButton>(
    find.ancestor(
      of: find.byIcon(AppIcons.arrowUp),
      matching: find.byType(CcButton),
    ),
  );

  testWidgets('with no provider the owner is told to sign in to one, and '
      'sending is off with that reason, the draft kept', (tester) async {
    final pumped = await pump(tester, ready: false);
    expect(find.text(l10n.composerProviderNoticeOwner), findsOneWidget);
    expect(find.text(l10n.composerProviderNoticeAction), findsOneWidget);
    expect(find.text(l10n.composerProviderSignInChip), findsOneWidget);

    await tester.enterText(find.byType(CcTextField), 'Hello');
    await tester.pump();
    expect(sendButton(tester).onPressed, isNull);
    expect(
      find.byWidgetPredicate(
        (w) => w is CcTooltip && w.message == l10n.composerProviderSendBlocked,
      ),
      findsOneWidget,
    );
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(pumped.port.sent, isNull);
    expect(find.text('Hello'), findsOneWidget, reason: 'the draft stays');
  });

  testWidgets('the model chip takes the owner to the providers in Settings, '
      'never to an empty picker', (tester) async {
    final pumped = await pump(tester, ready: false);
    await tester.tap(find.text(l10n.composerProviderSignInChip));
    await tester.pumpAndSettle();
    expect(find.text(_providersPage), findsOneWidget);
    expect(find.text(l10n.runSettingsDialogTitle), findsNothing);
    final uri = pumped.router.routeInformationProvider.value.uri;
    expect(uri.path, settingsAdaptersRoute('ws-1'));
    expect(uri.queryParameters['section'], settingsProvidersSection);
  });

  testWidgets('a key saved in Settings lets the composer send without a '
      'restart', (tester) async {
    var listed = const <RunModelOption>[];
    await pump(tester, ready: false, listed: () => listed);
    expect(find.text(l10n.composerProviderNoticeOwner), findsOneWidget);

    listed = [_option];
    await saveHarnessApiKey(settingsRef, providerId: 'openai', apiKey: 'k');
    await tester.pump();
    await tester.pump();
    expect(find.text(l10n.composerProviderNoticeOwner), findsNothing);
    // The first read takes the server's cache; the one after the save asks
    // the server to read its lanes anew.
    expect(repo.refreshes, [false, true]);
    await tester.enterText(find.byType(CcTextField), 'Hello');
    await tester.pump();
    expect(sendButton(tester).onPressed, isNotNull);
  });

  testWidgets('the notice\'s button opens the same page', (tester) async {
    await pump(tester, ready: false);
    await tester.tap(find.text(l10n.composerProviderNoticeAction));
    await tester.pumpAndSettle();
    expect(find.text(_providersPage), findsOneWidget);
  });

  testWidgets('someone other than the owner is told to ask the owner, gets '
      'no link, and the chip sends them nowhere', (tester) async {
    await pump(tester, ready: false, owner: false);
    expect(find.text(l10n.composerProviderNoticeMember), findsOneWidget);
    expect(find.text(l10n.composerProviderNoticeOwner), findsNothing);
    expect(find.text(l10n.composerProviderNoticeAction), findsNothing);
    await tester.tap(find.text(l10n.composerProviderMissingChip));
    await tester.pumpAndSettle();
    expect(find.text(_providersPage), findsNothing);
    expect(find.text(l10n.runSettingsDialogTitle), findsNothing);
  });

  testWidgets('with a provider connected there is no notice, and the chip '
      'opens the picker with nothing preselected', (tester) async {
    await pump(tester, ready: true);
    expect(find.text(l10n.composerProviderNoticeOwner), findsNothing);
    expect(find.text(l10n.runSettingsChoose), findsOneWidget);
    await tester.enterText(find.byType(CcTextField), 'Hello');
    await tester.pump();
    expect(sendButton(tester).onPressed, isNotNull);

    await tester.tap(find.text(l10n.runSettingsChoose));
    await tester.pumpAndSettle();
    expect(find.text(l10n.runSettingsDialogTitle), findsOneWidget);
    expect(find.text('Claude X'), findsOneWidget);
    expect(find.text(_providersPage), findsNothing);
  });

  testWidgets('the first model picked in a workspace with no default says '
      'it is now the default and where to change it', (tester) async {
    await pump(tester, ready: true, becomesDefault: true);
    await tester.tap(find.text(l10n.runSettingsChoose));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Claude X'));
    await tester.pump();
    await tester.tap(find.text(l10n.apply));
    await tester.pumpAndSettle();
    expect(written?.modelId, 'claude-x');
    expect(find.text(l10n.runSettingsBecameWorkspaceDefault), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('first run on a fresh server: the notice, a provider '
      'connected, Check again, then the first send asks for a model, the '
      'pick becomes the default and the draft goes out', (tester) async {
    var listed = const <RunModelOption>[];
    final pumped = await pump(
      tester,
      ready: false,
      listed: () => listed,
      becomesDefault: true,
    );
    expect(find.text(l10n.composerProviderNoticeOwner), findsOneWidget);

    // The owner connects a provider somewhere the composer does not see.
    listed = [_option];
    await tester.tap(find.text(l10n.composerProviderCheckAgain));
    await tester.pump();
    await tester.pump();
    expect(find.text(l10n.composerProviderNoticeOwner), findsNothing);

    await tester.enterText(find.byType(CcTextField), 'Hello');
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();
    expect(find.text(l10n.runSettingsDialogTitle), findsOneWidget);
    expect(pumped.port.sent, isNull);

    await tester.tap(find.text('Claude X').last);
    await tester.pump();
    await tester.tap(find.text(l10n.apply));
    await tester.pumpAndSettle();
    expect(written?.modelId, 'claude-x');
    expect(find.text(l10n.runSettingsBecameWorkspaceDefault), findsOneWidget);
    expect(find.text('Hello'), findsOneWidget, reason: 'the draft stays');

    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(pumped.port.sent, 'Hello');
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('a workspace default the server cannot run: the refusal names '
      'the default, the picker does not offer it, and a send refused again '
      'after the pick is said', (tester) async {
    final pumped = await pump(
      tester,
      ready: true,
      workspaceDefault: RunSettings(adapterId: 'claude-code', modelId: 'opus'),
    );
    pumped.port.refusals.addAll([
      RemoteRpcException(-32000, 'server words', {
        'kind': 'run_settings_unavailable',
        'source': 'workspace_default',
      }),
      RemoteRpcException(-32000, 'server words', {
        'kind': 'run_settings_unavailable',
        'source': 'conversation',
      }),
    ]);
    // The composer's own submit, called as the composer calls it: it
    // rethrows a refusal so the composer keeps the draft.
    Object? failure;
    unawaited(
      submitSpaceComposer(
        ref: settingsRef,
        context: composerContext,
        spaceId: 'ch-1',
        conversationId: 'conv-1',
        submission: const ComposerSubmission(
          text: 'Hello',
          mentions: [],
          attachments: [],
        ),
      ).then((_) {}, onError: (Object e) => failure = e),
    );
    await settle(tester);
    expect(
      find.text(l10n.refusalRunSettingsDefaultUnavailable),
      findsOneWidget,
    );
    expect(find.text(l10n.runSettingsDialogTitle), findsOneWidget);
    expect(find.text(l10n.runSettingsUseDefault), findsNothing);

    // The refusal's toast lies over the dialog's buttons until it goes.
    await tester.pump(const Duration(seconds: 6));
    await settle(tester);
    expect(find.text(l10n.refusalRunSettingsDefaultUnavailable), findsNothing);
    await tester.tap(find.text('Claude X').last);
    await tester.pump();
    await tester.tap(find.text(l10n.apply));
    await settle(tester);
    expect(written?.modelId, 'claude-x');
    expect(pumped.port.attempts, 2);
    expect(pumped.port.sent, isNull);
    expect(failure, isA<RemoteRpcException>());
    // Said, and no second picker.
    expect(find.text(l10n.refusalRunSettingsUnavailable), findsOneWidget);
    expect(find.text(l10n.runSettingsDialogTitle), findsNothing);
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('a later pick says nothing about the default', (tester) async {
    await pump(tester, ready: true);
    await tester.tap(find.text(l10n.runSettingsChoose));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Claude X'));
    await tester.pump();
    await tester.tap(find.text(l10n.apply));
    await tester.pumpAndSettle();
    expect(written?.modelId, 'claude-x');
    expect(find.text(l10n.runSettingsBecameWorkspaceDefault), findsNothing);
  });

  testWidgets('while the model list is still loading nothing is blocked', (
    tester,
  ) async {
    await pump(tester, ready: null);
    expect(find.text(l10n.composerProviderNoticeOwner), findsNothing);
    await tester.enterText(find.byType(CcTextField), 'Hello');
    await tester.pump();
    expect(sendButton(tester).onPressed, isNotNull);
  });

  testWidgets('a list empty only because a lane failed is unknown: it says '
      'so, blocks nothing and offers to read it again', (tester) async {
    await pump(tester, ready: false, failedLanes: {'harness': 'Harness'});
    expect(find.text(l10n.composerModelsUnknownNotice), findsOneWidget);
    expect(find.text(l10n.composerProviderNoticeOwner), findsNothing);
    expect(find.text(l10n.composerProviderSignInChip), findsNothing);
    await tester.enterText(find.byType(CcTextField), 'Hello');
    await tester.pump();
    expect(sendButton(tester).onPressed, isNotNull);

    await tester.tap(find.text(l10n.composerProviderCheckAgain));
    await tester.pump();
    expect(repo.refreshes, [false, true], reason: 'Check again reads fresh');
  });

  testWidgets('the picker shows an unreadable list as an error with a retry, '
      'never as "no models"', (tester) async {
    await pump(tester, ready: false, failedLanes: {'harness': 'Harness'});
    await tester.tap(find.byType(ConversationRunSettingsChip));
    await tester.pumpAndSettle();
    expect(find.text(l10n.runSettingsModelsUnreadable), findsOneWidget);
    expect(find.text(l10n.runSettingsNoModels), findsNothing);
    expect(repo.refreshes, [false, true], reason: 'opening reads fresh');
    await tester.tap(find.text(l10n.retry));
    await tester.pump();
    expect(repo.refreshes, [false, true, true], reason: 'Retry reads fresh');
  });

  testWidgets('someone other than the owner can check again, and a provider '
      'the owner connected since clears the notice', (tester) async {
    var listed = const <RunModelOption>[];
    await pump(tester, ready: false, owner: false, listed: () => listed);
    expect(find.text(l10n.composerProviderNoticeMember), findsOneWidget);
    listed = [_option];
    await tester.tap(find.text(l10n.composerProviderCheckAgain));
    await tester.pump();
    await tester.pump();
    expect(find.text(l10n.composerProviderNoticeMember), findsNothing);
    expect(find.text(l10n.runSettingsChoose), findsOneWidget);
  });

  testWidgets('coming back to the app reads the list again while nothing '
      'can run', (tester) async {
    var listed = const <RunModelOption>[];
    await pump(tester, ready: false, listed: () => listed);
    expect(listCalls(), 1);
    listed = [_option];
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pump();
    expect(repo.refreshes, [false, true], reason: 'a resume reads fresh');
    expect(find.text(l10n.composerProviderNoticeOwner), findsNothing);
  });

  Future<void> resume(WidgetTester tester) async {
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pump();
    await tester.pump();
  }

  testWidgets('coming back reads a list with a failed lane anew, though the '
      'composer shows no notice', (tester) async {
    await pump(
      tester,
      ready: true,
      failedLanes: {'claude-code': 'Claude Code'},
    );
    expect(find.text(l10n.composerModelsUnknownNotice), findsNothing);
    await resume(tester);
    expect(repo.refreshes, [false, true], reason: 'a resume reads fresh');
  });

  testWidgets('coming back keeps a complete list', (tester) async {
    await pump(tester, ready: true);
    await resume(tester);
    expect(repo.refreshes, [false]);
  });

  testWidgets('the picker names the lane whose models could not be read, '
      'reads the list anew on opening, and Retry reads it again', (
    tester,
  ) async {
    await pump(
      tester,
      ready: true,
      failedLanes: {'claude-code': 'Claude Code'},
    );
    await tester.tap(find.byType(ConversationRunSettingsChip));
    await tester.pumpAndSettle();
    expect(find.text('Claude X'), findsOneWidget);
    expect(
      find.text(l10n.runSettingsLanesUnread('Claude Code')),
      findsOneWidget,
    );
    expect(repo.refreshes, [false, true], reason: 'opening reads fresh');
    await tester.tap(find.text(l10n.retry));
    await tester.pumpAndSettle();
    expect(repo.refreshes, [false, true, true], reason: 'Retry reads fresh');
    // The list stays while it is read again.
    expect(find.text('Claude X'), findsOneWidget);
  });

  testWidgets('a list read again while the picker is open keeps the '
      'highlighted model, so Apply picks what the person chose', (
    tester,
  ) async {
    final opus = RunModelOption(
      adapterId: 'claude-code',
      adapterName: 'Claude Code',
      modelId: 'opus',
      name: 'Opus',
    );
    await pump(
      tester,
      ready: true,
      listed: () => [opus, _option],
      failedLanes: {'claude-code': 'Claude Code'},
    );
    final fresh = Completer<RunModelListing>();
    repo.answer = () => fresh.future;
    await tester.tap(find.byType(ConversationRunSettingsChip));
    await tester.pump();
    await tester.pump();
    // Default row, Opus, Claude X: down twice rests on Claude X.
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    fresh.complete((
      models: [
        RunModelOption(
          adapterId: 'claude-code',
          adapterName: 'Claude Code',
          modelId: 'claude-opus-4-5',
          name: 'Claude Opus 4.5',
        ),
        RunModelOption(
          adapterId: 'claude-code',
          adapterName: 'Claude Code',
          modelId: 'claude-sonnet-4-5',
          name: 'Claude Sonnet 4.5',
        ),
        _option,
      ],
      failedLanes: const <String, String>{},
    ));
    await tester.pumpAndSettle();
    expect(find.text('Claude Sonnet 4.5'), findsOneWidget);
    await tester.tap(find.text(l10n.apply));
    await tester.pumpAndSettle();
    expect(written?.modelId, 'claude-x');
  });

  testWidgets('a complete list says nothing in the picker and is not read '
      'again on opening', (tester) async {
    await pump(tester, ready: true);
    await tester.tap(find.byType(ConversationRunSettingsChip));
    await tester.pumpAndSettle();
    expect(find.text('Claude X'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(RunModelLanesNote),
        matching: find.byType(Text),
      ),
      findsNothing,
    );
    expect(repo.refreshes, [false]);
  });

  testWidgets('one press reads only the open workspace fresh; a workspace '
      'visited before reads after it, from the caches it refreshed', (
    tester,
  ) async {
    await pump(
      tester,
      ready: true,
      failedLanes: {'claude-code': 'Claude Code'},
    );
    // A workspace visited earlier keeps its list alive.
    final earlier = settingsRef.listenManual(
      runModelListingProvider('ws-2'),
      (_, _) {},
    );
    addTearDown(earlier.close);
    await tester.pump();
    expect(repo.elsewhere, [('ws-2', false)]);
    final open = Completer<RunModelListing>();
    final answer = repo.answer;
    repo.answer = () => open.future;
    refreshRunModels(settingsRef, 'ws-1');
    await tester.pump();
    await tester.pump();
    expect(repo.refreshes, [false, true]);
    expect(repo.elsewhere, [
      ('ws-2', false),
    ], reason: 'the other workspace waits for the forced read');
    open.complete(answer());
    for (var i = 0; i < 4; i++) {
      await tester.pump(const Duration(milliseconds: 10));
    }
    expect(repo.elsewhere, [('ws-2', false), ('ws-2', false)]);
  });

  testWidgets('right to left: the notice and its buttons start at the right '
      'edge, the providers link first', (tester) async {
    await pump(tester, ready: false, textDirection: TextDirection.rtl);
    final text = tester.getRect(find.text(l10n.composerProviderNoticeOwner));
    final buttons = [
      for (final label in [
        l10n.composerProviderNoticeAction,
        l10n.composerProviderCheckAgain,
      ])
        tester.getRect(
          find.ancestor(of: find.text(label), matching: find.byType(CcButton)),
        ),
    ];
    expect(buttons.first.top, greaterThan(text.top));
    expect(buttons.first.right, closeTo(text.right, 1));
    expect(buttons.last.right, lessThan(buttons.first.left));
    expect(tester.takeException(), isNull);
  });

  testWidgets('a narrow window wraps the notice without overflowing', (
    tester,
  ) async {
    await pump(tester, ready: false, width: 360);
    expect(find.text(l10n.composerProviderNoticeOwner), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
