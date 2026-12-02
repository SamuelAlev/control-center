import 'dart:async';

import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/messaging_tab_kinds.dart';
import 'package:control_center/features/messaging/presentation/ide/ide_conversation_tabs.dart';
import 'package:control_center/features/messaging/presentation/ide/ide_host.dart';
import 'package:control_center/features/messaging/presentation/ide/ide_tab_actions.dart';
import 'package:control_center/features/messaging/presentation/ide/ide_terminal_sessions.dart';
import 'package:control_center/features/messaging/presentation/ide/messaging_ide_tabs.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/sandboxing/providers/terminal_registry_provider.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/editor/editor_layout_controller.dart';
import 'package:control_center/shared/editor/editor_tab.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

const _ws = 'ws-1';
const _space = 'space-1';

Conversation _conv(
  String id,
  String title, {
  ConversationStatus status = ConversationStatus.active,
  DateTime? updatedAt,
  String workspaceId = _ws,
  String spaceId = _space,
}) => Conversation(
  id: id,
  workspaceId: workspaceId,
  spaceId: spaceId,
  title: title,
  status: status,
  createdAt: DateTime(2024),
  updatedAt: updatedAt ?? DateTime(2024),
);

class _FakeConversationRepository implements ConversationRepository {
  final calls =
      <({String workspaceId, String conversationId, ConversationStatus status})>[];
  Future<void> Function(ConversationStatus status)? onSetStatus;

  @override
  Future<void> setStatus({
    required String workspaceId,
    required String conversationId,
    required ConversationStatus status,
  }) async {
    calls.add((
      workspaceId: workspaceId,
      conversationId: conversationId,
      status: status,
    ));
    if (onSetStatus case final action?) {
      await action(status);
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Host implements IdeHost {
  _Host(this.context, this.ref, this.layout, this.terminals);

  @override
  final BuildContext context;

  @override
  final WidgetRef ref;

  @override
  final EditorLayoutController layout;

  @override
  final IdeTerminalSessions terminals;

  @override
  bool mounted = true;

  @override
  String get hostWorkspaceId => _ws;

  @override
  String? activeWorkspaceId = _ws;

  @override
  String? selectedSpaceId = _space;

  @override
  IdeConversationView conversations = const IdeConversationView();
}

void main() {
  late _Host host;
  late IdeTabActions actions;
  late _FakeConversationRepository repository;
  late StreamController<List<Conversation>> stream;

  Future<void> pump(
    WidgetTester tester, {
    required List<EditorTab> initialTabs,
    required List<Conversation> initialConversations,
    String? standingId = 'c-1',
  }) async {
    repository = _FakeConversationRepository();
    stream = StreamController<List<Conversation>>.broadcast();
    final group = EditorTabGroupController();
    for (final t in initialTabs) {
      group.insert(group.tabs.length, t);
    }
    final layout = EditorLayoutController.single(controller: group);
    addTearDown(() async {
      actions.dispose();
      layout.dispose();
      await stream.close();
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          conversationRepositoryProvider.overrideWithValue(repository),
          spaceConversationsProvider(_space).overrideWith((ref) async* {
            yield initialConversations;
            yield* stream.stream;
          }),
        ],
        child: testWrap(
          CcToastScope(
            child: Consumer(
              builder: (context, ref, _) {
                final live = ref.watch(spaceConversationsProvider(_space)).value;
                host = _Host(
                  context,
                  ref,
                  layout,
                  IdeTerminalSessions(
                    registry: () => ref.read(terminalRegistryProvider.notifier),
                    registryState: () => ref.read(terminalRegistryProvider),
                  ),
                );
                final list = live ?? initialConversations;
                host.conversations = IdeConversationView(
                  byId: {for (final c in list) c.id: c},
                  standingId: standingId,
                );
                return const SizedBox();
              },
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    actions = IdeTabActions(host);
  }

  testWidgets('non-chat tab reopens synchronously at its previous slot', (
    tester,
  ) async {
    final chat = MessagingIdeTabs.chat(_space, conversationId: 'c-1');
    const file = EditorTab(
      kind: MessagingTabKinds.file,
      label: 'main.dart',
      dedupKey: 'file:main.dart',
      args: {'path': 'lib/main.dart'},
    );
    final terminal = MessagingIdeTabs.terminal('term-1');
    await pump(
      tester,
      initialTabs: [chat, file, terminal],
      initialConversations: [_conv('c-1', 'Main')],
    );

    host.layout.closeTab('leaf-0', 1);
    expect(host.layout.allTabs(), hasLength(2));

    await actions.reopenClosedTab();
    final tabs = host.layout.activeLeaf.controller.tabs;
    expect(tabs.map((t) => t.label), ['Chat', 'main.dart', 'Terminal']);
    expect(host.layout.activeLeaf.controller.selectedIndex, 1);
    expect(repository.calls, isEmpty);
  });

  testWidgets(
    'closed chat tab waits for in-flight archive, unarchives, waits for stream, and reopens',
    (tester) async {
      final c1 = _conv('c-1', 'Main');
      final c2 = _conv('c-2', 'Side thread');
      final t1 = MessagingIdeTabs.chat(_space, conversationId: 'c-1', title: 'Main');
      final t2 = MessagingIdeTabs.chat(
        _space,
        conversationId: 'c-2',
        title: 'Side thread',
      );
      await pump(
        tester,
        initialTabs: [t1, t2],
        initialConversations: [c1, c2],
      );

      final archivePending = Completer<void>();
      repository.onSetStatus = (status) async {
        if (status == ConversationStatus.archived) {
          await archivePending.future;
        }
      };

      actions.archiveOnClose(t2);
      host.layout.closeTab('leaf-0', 1);

      final reopenFuture = actions.reopenClosedTab();
      await tester.pump();
      // Must wait for the archive RPC to settle before calling active.
      expect(repository.calls.map((c) => c.status), [
        ConversationStatus.archived,
      ]);

      archivePending.complete();
      stream.add([c1, c2.copyWith(status: ConversationStatus.archived)]);
      await tester.pump();
      expect(repository.calls.map((c) => c.status), [
        ConversationStatus.archived,
        ConversationStatus.active,
      ]);
      // Still waiting on the stream to confirm `!isArchived` before inserting.
      expect(host.layout.allTabs(), hasLength(1));

      stream.add([c1, c2.copyWith(status: ConversationStatus.active)]);
      await reopenFuture;
      await tester.pump();

      final tabs = host.layout.activeLeaf.controller.tabs;
      expect(tabs, hasLength(2));
      expect(tabs[1].args['conversationId'], 'c-2');
      expect(tabs[1].label, 'Side thread');
    },
  );

  testWidgets(
    'no-arg standing chat tab remembers its conversation id across standing change and failed retry',
    (tester) async {
      final c1 = _conv('c-1', 'Original standing');
      final c2 = _conv('c-2', 'New standing');
      final seeded = MessagingIdeTabs.chat(_space, title: 'Original standing');
      final t2 = MessagingIdeTabs.chat(
        _space,
        conversationId: 'c-2',
        title: 'New standing',
      );
      await pump(
        tester,
        initialTabs: [seeded, t2],
        initialConversations: [c1, c2],
        standingId: 'c-1',
      );

      var failRestore = true;
      repository.onSetStatus = (status) async {
        if (status == ConversationStatus.active && failRestore) {
          throw StateError('network offline');
        }
      };

      actions.archiveOnClose(seeded);
      host.layout.closeTab('leaf-0', 0);
      await tester.pump();

      // Standing conversation changes before reopen!
      host.conversations = IdeConversationView(
        byId: {
          'c-1': c1.copyWith(status: ConversationStatus.archived),
          'c-2': c2,
        },
        standingId: 'c-2',
      );

      // First reopen fails -> entry is pushed back and danger toast shown.
      await actions.reopenClosedTab();
      await tester.pump();
      final l10n = await appLocalizationsDelegate.load(const Locale('en'));
      expect(find.text(l10n.somethingWentWrong), findsOneWidget);
      expect(host.layout.hasClosedTabs, isTrue);
      expect(host.layout.allTabs(), hasLength(1));

      // Retry succeeds and restores c-1 (not c-2).
      failRestore = false;
      final retry = actions.reopenClosedTab();
      await tester.pump();
      stream.add([c1.copyWith(status: ConversationStatus.active), c2]);
      await retry;
      await tester.pump();

      final tabs = host.layout.activeLeaf.controller.tabs;
      expect(tabs, hasLength(2));
      expect(tabs[0].args['conversationId'], 'c-1');
    },
  );

  testWidgets(
    'empty closed-tab stack falls back to most recently updated archived conversation',
    (tester) async {
      final active = _conv('c-1', 'Active');
      final older = _conv(
        'c-old',
        'Older archived',
        status: ConversationStatus.archived,
        updatedAt: DateTime(2024, 1, 1),
      );
      final newer = _conv(
        'c-new',
        'Newer archived',
        status: ConversationStatus.archived,
        updatedAt: DateTime(2024, 2, 1),
      );
      final otherSpace = _conv(
        'c-other',
        'Other space',
        status: ConversationStatus.archived,
        updatedAt: DateTime(2024, 3, 1),
        spaceId: 'space-2',
      );
      await pump(
        tester,
        initialTabs: [MessagingIdeTabs.chat(_space, conversationId: 'c-1')],
        initialConversations: [active, older, newer, otherSpace],
      );

      expect(host.layout.hasClosedTabs, isFalse);
      final future = actions.reopenClosedTab();
      await tester.pump();
      expect(repository.calls, [
        (
          workspaceId: _ws,
          conversationId: 'c-new',
          status: ConversationStatus.active,
        ),
      ]);

      stream.add([
        active,
        older,
        newer.copyWith(status: ConversationStatus.active),
      ]);
      await future;
      await tester.pump();

      final tabs = host.layout.activeLeaf.controller.tabs;
      expect(tabs.map((t) => t.args['conversationId']), ['c-1', 'c-new']);
    },
  );
}
