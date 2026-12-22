@TestOn('browser')
library;

import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_remote/conversation_drafts.dart';
import 'package:cc_remote/conversation_feed.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_remote/run_settings_providers.dart';
import 'package:cc_remote/widgets/run_settings/conversation_run_settings_chip.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'work_test_host.dart';

const _key = (workspaceId: ws, spaceId: 's1', conversationId: 'c1');

/// The composer draft the chip shows its failures on.
final _draft = ConversationDraft();

final _models = {
  'models': [
    {
      'adapter_id': 'claude_code',
      'adapter_name': 'Claude Code',
      'model_id': 'sonnet',
      'name': 'Sonnet',
    },
  ],
  'failed_lanes': <Object>[],
};

/// What `runModels.list` answers in a test: models, none (every lane read,
/// nothing listed), none because a lane's list failed, or models with a
/// lane whose list failed (Claude Code's family names after a failed check).
enum _Listing { ready, none, failed, partial }

/// The phone composer's model chip and notice while the server lists no
/// model for the workspace, or its model list could not be read.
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

  var listCalls = 0;
  // Whether each `runModels.list` asked the server to read its lanes anew.
  final refreshes = <Object?>[];

  Future<void> pump(
    WidgetTester tester, {
    required _Listing listing,
    bool owner = false,
    TextDirection? direction,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    listCalls = 0;
    refreshes.clear();
    rpc().answer = (op, args) {
      if (op != 'runModels.list') return const {'ok': true};
      listCalls++;
      refreshes.add(args['refresh']);
      return switch (listing) {
        _Listing.ready => _models,
        // What a server with no provider and no Claude Code CLI answers.
        _Listing.none => const {
          'models': <Object>[],
          'failed_lanes': <Object>[],
        },
        _Listing.failed => const {
          'models': <Object>[],
          'failed_lanes': [
            {'adapter_id': 'builtin', 'adapter_name': 'Built-in'},
          ],
        },
        _Listing.partial => {
          ..._models,
          'failed_lanes': const [
            {'adapter_id': 'claude_code', 'adapter_name': 'Claude Code'},
          ],
        },
      };
    };
    await pumpWork(
      tester,
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const RunProviderNoticeSlot(workspaceId: ws),
          Consumer(
            builder: (context, ref, _) =>
                Text(watchRunProvidersReady(ref, ws) ? 'send on' : 'send off'),
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: ConversationRunSettingsChip(
              settingsKey: _key,
              draft: _draft,
            ),
          ),
        ],
      ),
      direction: direction,
      overrides: [
        ...workOverrides(rpc(), isServerOwner: owner),
        sharedPrefsProvider.overrideWithValue(prefs),
        remoteConversationsProvider('s1').overrideWith(
          (ref) => Stream.value([
            Conversation(
              id: 'c1',
              workspaceId: ws,
              spaceId: 's1',
              title: 'Checkout',
              createdAt: DateTime.utc(2026, 12),
              updatedAt: DateTime.utc(2026, 12),
            ),
          ]),
        ),
        phoneWorkspaceDefaultRunSettingsProvider(
          ws,
        ).overrideWith((ref) => Stream.value(null as RunSettings?)),
      ],
    );
  }

  testWidgets('the owner is told to sign in on the desktop, and the chip '
      'opens no empty sheet', (tester) async {
    await pump(tester, listing: _Listing.none, owner: true);
    expect(find.text(l.composerProviderNoticeOwner), findsOneWidget);
    expect(find.text(l.runSettingsProviderSignIn), findsOneWidget);
    expect(find.text(l.runSettingsPickModel), findsNothing);
    await tapLabel(tester, l.runSettingsProviderSignIn);
    expect(find.text(l.runSettingsWorkspaceDefault), findsNothing);
    expect(rpc().ops, isEmpty);
  });

  testWidgets('anyone else is told to ask the server owner', (tester) async {
    await pump(tester, listing: _Listing.none);
    expect(find.text(l.composerProviderNoticeMember), findsOneWidget);
    expect(find.text(l.composerProviderNoticeOwner), findsNothing);
    expect(find.text(l.runSettingsProviderMissing), findsOneWidget);
    expect(find.text('send off'), findsOneWidget);
  });

  testWidgets('try again reads the list again and a provider connected '
      'since clears the notice', (tester) async {
    await pump(tester, listing: _Listing.none);
    expect(listCalls, 1);
    rpc().answer = (op, args) {
      if (op == 'runModels.list') {
        listCalls++;
        refreshes.add(args['refresh']);
      }
      return op == 'runModels.list' ? _models : const {'ok': true};
    };
    await tapLabel(tester, l.tryAgain);
    expect(listCalls, 2);
    // The first read takes the server's cache; Try again asks it anew.
    expect(refreshes, [false, true]);
    expect(find.text(l.composerProviderNoticeMember), findsNothing);
    expect(find.text('send on'), findsOneWidget);
  });

  testWidgets('coming back to the app reads the list anew', (tester) async {
    await pump(tester, listing: _Listing.none);
    rpc().answer = (op, args) {
      if (op == 'runModels.list') {
        listCalls++;
        refreshes.add(args['refresh']);
      }
      return op == 'runModels.list' ? _models : const {'ok': true};
    };
    final binding = tester.binding;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(refreshes, [false, true]);
    expect(find.text(l.composerProviderNoticeMember), findsNothing);
    expect(find.text('send on'), findsOneWidget);
  });

  Future<void> resume(WidgetTester tester) async {
    final binding = tester.binding;
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
  }

  testWidgets('coming back reads a list with a failed lane anew, though no '
      'notice shows; a complete list is kept', (tester) async {
    await pump(tester, listing: _Listing.partial);
    expect(find.text(l.composerModelsUnknownNotice), findsNothing);
    await resume(tester);
    expect(refreshes, [false, true]);

    await pump(tester, listing: _Listing.ready);
    await resume(tester);
    expect(refreshes, [false]);
  });

  testWidgets('the sheet names the lane whose models could not be read, '
      'reads the list anew on opening, and Retry reads it again', (
    tester,
  ) async {
    await pump(tester, listing: _Listing.partial);
    expect(refreshes, [false]);
    await tapLabel(tester, l.runSettingsPickModel);
    expect(find.text('Sonnet'), findsOneWidget);
    expect(find.text(l.runSettingsLanesUnread('Claude Code')), findsOneWidget);
    expect(refreshes, [false, true]);
    await tapLabel(tester, l.retry);
    expect(refreshes, [false, true, true]);
    // The list stays on screen while it is read again.
    expect(find.text('Sonnet'), findsOneWidget);
  });

  testWidgets('a complete list says nothing in the sheet and is not read '
      'again on opening', (tester) async {
    await pump(tester, listing: _Listing.ready);
    await tapLabel(tester, l.runSettingsPickModel);
    expect(find.text('Sonnet'), findsOneWidget);
    expect(find.text(l.runSettingsLanesUnread('Claude Code')), findsNothing);
    expect(refreshes, [false]);
  });

  testWidgets('a list that failed is unknown: it says so, offers a retry '
      'and blocks nothing', (tester) async {
    await pump(tester, listing: _Listing.failed);
    expect(find.text(l.composerModelsUnknownNotice), findsOneWidget);
    expect(find.text(l.composerProviderNoticeMember), findsNothing);
    expect(find.text(l.runSettingsProviderMissing), findsNothing);
    expect(find.text('send on'), findsOneWidget);
    await tapLabel(tester, l.tryAgain);
    expect(listCalls, 2);
    expect(refreshes, [false, true]);
  });

  testWidgets('with a provider connected there is no notice and the chip '
      'opens the sheet', (tester) async {
    await pump(tester, listing: _Listing.ready);
    expect(find.text(l.composerProviderNoticeMember), findsNothing);
    await tapLabel(tester, l.runSettingsPickModel);
    expect(find.text(l.runSettingsWorkspaceDefault), findsOneWidget);
    expect(find.text('Sonnet'), findsOneWidget);
  });

  testWidgets('right to left the notice starts at the right edge', (
    tester,
  ) async {
    await pump(tester, listing: _Listing.none, direction: TextDirection.rtl);
    final text = tester.getRect(find.text(l.composerProviderNoticeMember));
    final screen = tester.getRect(find.byType(Column).first);
    expect(screen.right - text.right, lessThan(screen.width / 4));
    expect(tester.takeException(), isNull);
  });
}
