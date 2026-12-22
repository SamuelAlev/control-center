import 'package:cc_domain/cc_domain.dart'
    show RpcErrorCodes, SpaceArchivedException;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_participant.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/standing_conversation_pending.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../../helpers/active_workspace.dart';

/// Records a restore; nothing else of the port is reached here.
class _Port implements MessagingPort {
  final restored = <(String, String)>[];

  @override
  Future<void> unarchiveSpace(String workspaceId, String spaceId) async =>
      restored.add((workspaceId, spaceId));

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final _space = Space(
  id: 'ch-1',
  workspaceId: 'ws-1',
  name: 'Release',
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
  archivedAt: DateTime(2026, 12),
);

/// The chat pane while a space's standing conversation cannot be resolved:
/// an archived space that never had one says so and offers its restore,
/// anything else is said with a retry, and neither spins on.
void main() {
  late AppLocalizations l10n;
  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<(_Port, List<int>)> pump(WidgetTester tester, Object error) async {
    tester.view.physicalSize = const Size(900, 700);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final port = _Port();
    final resolutions = <int>[];
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          activeWorkspaceIdOverride('ws-1'),
          appPreferencesProvider.overrideWithValue(AppPreferences.inMemory({})),
          runModelOptionsProvider(
            'ws-1',
          ).overrideWith((ref) async => const <RunModelOption>[]),
          spaceConversationsProvider(
            'ch-1',
          ).overrideWith((ref) => Stream.value(const <Conversation>[])),
          workspaceDefaultRunSettingsProvider(
            'ws-1',
          ).overrideWith((ref) => Stream.value(null as RunSettings?)),
          spaceParticipantsProvider(
            'ch-1',
          ).overrideWith((ref) => Stream.value(const <SpaceParticipant>[])),
          standingConversationIdProvider('ch-1').overrideWith((ref) async {
            resolutions.add(resolutions.length);
            throw error;
          }),
          messagingServiceProvider.overrideWithValue(port),
        ],
        child: CcTheme(
          data: CcThemeData.light(),
          child: MaterialApp(
            localizationsDelegates: appLocalizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: Scaffold(
              body: CcToastScope(
                child: StandingConversationPending(
                  space: _space,
                  onManage: () {},
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    return (port, resolutions);
  }

  testWidgets('an archived space with no conversation says so and restores '
      'the space, then resolves again', (tester) async {
    final (port, resolutions) = await pump(
      tester,
      RemoteRpcException(RpcErrorCodes.validation, 'refused', {
        'kind': 'space_archived',
      }),
    );
    expect(find.byType(CcSpinner), findsNothing);
    expect(find.text(l10n.refusalSpaceArchived), findsOneWidget);
    expect(find.text(l10n.retry), findsNothing);

    await tester.tap(find.text(l10n.restoreSpace));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    expect(port.restored, [('ws-1', 'ch-1')]);
    expect(resolutions, hasLength(2));
  });

  testWidgets('the same when the client finds the space archived first', (
    tester,
  ) async {
    await pump(tester, const SpaceArchivedException());
    expect(find.byType(CcSpinner), findsNothing);
    expect(find.text(l10n.refusalSpaceArchived), findsOneWidget);
    expect(find.text(l10n.restoreSpace), findsOneWidget);
  });

  testWidgets('any other failure is said with a retry', (tester) async {
    final (port, resolutions) = await pump(
      tester,
      // A refusal the app does not retry (a transient one is retried
      // first, as everywhere).
      RemoteRpcException(RpcErrorCodes.validation, 'The server is busy', {}),
    );
    expect(find.byType(CcSpinner), findsNothing);
    expect(find.text('The server is busy'), findsOneWidget);
    expect(find.text(l10n.restoreSpace), findsNothing);
    await tester.tap(find.text(l10n.retry));
    await tester.pump();
    expect(resolutions, hasLength(2));
    expect(port.restored, isEmpty);
  });
}
