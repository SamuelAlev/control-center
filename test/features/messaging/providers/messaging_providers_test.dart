import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show SpaceArchivedException;
import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/feed_position.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/conversation_status.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_activity.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_kind.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/providers/active_runs_providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_conversation_read_repository.dart';

/// Records every conversation watch it is asked for, so a test can assert
/// which `(workspaceId, spaceId)` pairs ever reached the transport. Every
/// other method is unreachable from the watch path under test.
class _RecordingConversationRepository implements ConversationRepository {
  final List<({String workspaceId, String spaceId})> watched = [];
  int cancellations = 0;
  int ensures = 0;

  @override
  Future<Conversation> ensure({
    required String workspaceId,
    required String spaceId,
  }) async {
    ensures++;
    return Conversation(
      id: 'minted',
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: spaceId,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );
  }

  @override
  Stream<List<Conversation>> watchForSpace({
    required String workspaceId,
    required String spaceId,
  }) {
    watched.add((workspaceId: workspaceId, spaceId: spaceId));
    // Deliberately non-empty, so "the guard closed the stream down" is
    // distinguishable from "the provider never re-ran".
    // Ownership transfers to the provider's subscription: its cancel drives
    // this controller's onCancel, which is what the test counts.
    // ignore: close_sinks
    late final StreamController<List<Conversation>> controller;
    controller = StreamController<List<Conversation>>(
      onListen: () => controller.add([
        Conversation(
          id: 'conv-of-$spaceId',
          workspaceId: workspaceId,
          spaceId: spaceId,
          title: spaceId,
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
        ),
      ]),
      onCancel: () => cancellations++,
    );
    return controller.stream;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName} is not under test');
}

void main() {
  group('SelectSpaceNotifier', () {
    test('builds with null', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      expect(container.read(selectedSpaceIdProvider), isNull);
    });

    test('select sets new value', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(selectedSpaceIdProvider.notifier).select('ch-1');
      expect(container.read(selectedSpaceIdProvider), 'ch-1');
    });

    test('select null clears value', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);

      container.read(selectedSpaceIdProvider.notifier).select('ch-1');
      container.read(selectedSpaceIdProvider.notifier).select(null);
      expect(container.read(selectedSpaceIdProvider), isNull);
    });
  });

  group('visibleSpacesProvider', () {
    Space space(
      String id, {
      SpaceKind kind = SpaceKind.topic,
      String? pipelineRunId,
    }) => Space(
      id: id,
      name: id,
      kind: kind,
      pipelineRunId: pipelineRunId,
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    test('excludes pipeline-managed spaces', () {
      final visible = space('ch-1');
      final hidden = space('ch-2', pipelineRunId: 'run-1');

      final container = ProviderContainer(
        overrides: [
          spacesProvider.overrideWithValue(AsyncData([visible, hidden])),
        ],
      );
      addTearDown(container.dispose);

      final spaces = container.read(visibleSpacesProvider);
      expect(spaces, hasLength(1));
      expect(spaces.first.id, 'ch-1');
    });

    test('returns all spaces when none are pipeline-managed', () {
      final a = space('ch-1');
      final b = space('ch-2');

      final container = ProviderContainer(
        overrides: [
          spacesProvider.overrideWithValue(AsyncData([a, b])),
        ],
      );
      addTearDown(container.dispose);

      final spaces = container.read(visibleSpacesProvider);
      expect(spaces, hasLength(2));
    });

    test('returns empty when there are no spaces', () {
      final container = ProviderContainer(
        overrides: [spacesProvider.overrideWithValue(const AsyncData([]))],
      );
      addTearDown(container.dispose);

      expect(container.read(visibleSpacesProvider), isEmpty);
    });

    test('excludes PR-workbench spaces (no workspace activity to consult)', () {
      final manual = space('ch-1');
      final workbench = Space(
        id: 'ch-2',
        name: 'PR #7',
        kind: SpaceKind.pr,
        createdAt: DateTime(2024),
        updatedAt: DateTime(2024),
      );

      final container = ProviderContainer(
        overrides: [
          spacesProvider.overrideWithValue(AsyncData([manual, workbench])),
        ],
      );
      addTearDown(container.dispose);

      final spaces = container.read(visibleSpacesProvider);
      expect(spaces.map((c) => c.id), ['ch-1']);
    });
  });

  group('workspaceVisibleSpacesProvider', () {
    const ws = 'ws-1';

    Space space(
      String id, {
      SpaceKind kind = SpaceKind.topic,
      bool isHidden = false,
    }) => Space(
      id: id,
      name: id,
      workspaceId: ws,
      kind: kind,
      isHidden: isHidden,
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    ProviderContainer containerWith(
      List<Space> spaces,
      Map<String, SpaceActivity> activity,
    ) {
      final container = ProviderContainer(
        overrides: [
          workspaceSpacesProvider(ws).overrideWithValue(AsyncData(spaces)),
          workspaceSpaceActivityProvider(
            ws,
          ).overrideWithValue(AsyncData(activity)),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    test('hides a never-messaged PR-workbench space', () {
      final container = containerWith([
        space('ch-manual'),
        space('ch-pr', kind: SpaceKind.pr),
      ], const {});

      final visible = container.read(workspaceVisibleSpacesProvider(ws));
      expect(visible.map((c) => c.id), ['ch-manual']);
    });

    test('surfaces a PR-workbench space once it has messages', () {
      final container = containerWith(
        [space('ch-pr', kind: SpaceKind.pr)],
        {
          'ch-pr': SpaceActivity(
            spaceId: 'ch-pr',
            lastMessageAt: DateTime(2024, 2),
          ),
        },
      );

      final visible = container.read(workspaceVisibleSpacesProvider(ws));
      expect(visible.map((c) => c.id), ['ch-pr']);
    });

    test('hides PR-workbench spaces while the activity aggregate loads', () {
      final container = ProviderContainer(
        overrides: [
          workspaceSpacesProvider(
            ws,
          ).overrideWithValue(AsyncData([space('ch-pr', kind: SpaceKind.pr)])),
          workspaceSpaceActivityProvider(
            ws,
          ).overrideWithValue(const AsyncLoading()),
        ],
      );
      addTearDown(container.dispose);

      expect(container.read(workspaceVisibleSpacesProvider(ws)), isEmpty);
    });

    test('keeps user spaces visible regardless of activity', () {
      final container = containerWith([space('ch-manual')], const {});

      final visible = container.read(workspaceVisibleSpacesProvider(ws));
      expect(visible.map((c) => c.id), ['ch-manual']);
    });

    test('hides spaces marked isHidden even if messaged or non-PR', () {
      final container = containerWith(
        [
          space('ch-visible'),
          space('ch-hidden-topic', isHidden: true),
          space('ch-hidden-pr', kind: SpaceKind.pr, isHidden: true),
        ],
        {
          'ch-hidden-pr': SpaceActivity(
            spaceId: 'ch-hidden-pr',
            lastMessageAt: DateTime(2024, 2),
          ),
        },
      );

      final visible = container.read(workspaceVisibleSpacesProvider(ws));
      expect(visible.map((c) => c.id), ['ch-visible']);
    });
  });

  group('conversationLastReadProvider', () {
    const ws = 'ws-1';
    final read = FeedPosition(at: DateTime(2024), seq: 0);

    Space space(String id, {String? workspaceId = ws}) => Space(
      id: id,
      name: id,
      workspaceId: workspaceId,
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    ProviderContainer containerWith(
      List<Space> spaces,
      FakeConversationReadRepository repo,
    ) {
      final container = ProviderContainer(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_StubActiveWorkspaceId.new),
          workspaceSpacesProvider(ws).overrideWithValue(AsyncData(spaces)),
          conversationReadRepositoryProvider.overrideWithValue(repo),
          currentUserIdProvider.overrideWithValue('user-1'),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    /// Reads the cursor once it settles, holding a listener open: the
    /// provider is autoDispose.
    Future<FeedPosition?> readCursor(
      ProviderContainer container,
      ConversationRef key,
    ) async {
      final sub = container.listen(
        conversationLastReadProvider(key),
        (_, _) {},
      );
      addTearDown(sub.close);
      await container.read(userConversationReadsProvider(ws).future);
      return container.read(conversationLastReadProvider(key)).value;
    }

    test('reads the conversation\'s cursor from the workspace watch', () async {
      final repo = FakeConversationReadRepository(reads: {'conv-1': read});
      final container = containerWith([space('ch-1')], repo);

      expect(
        await readCursor(container, (
          spaceId: 'ch-1',
          conversationId: 'conv-1',
        )),
        read,
      );
      expect(
        await readCursor(container, (
          spaceId: 'ch-1',
          conversationId: 'conv-2',
        )),
        isNull,
      );
      // One workspace subscription serves every conversation.
      expect(repo.watched, [ws]);
    });

    test('never answers for a space belonging to another workspace', () async {
      // A mis-scoped space list can hand back a FOREIGN workspace's spaces
      // (the switch race this guard backstops); matching on the space's own
      // workspaceId keeps that space from reading this workspace's cursors.
      final repo = FakeConversationReadRepository(reads: {'conv-1': read});
      final container = containerWith([
        space('ch-foreign', workspaceId: 'ws-2'),
      ], repo);
      const key = (spaceId: 'ch-foreign', conversationId: 'conv-1');
      final sub = container.listen(
        conversationLastReadProvider(key),
        (_, _) {},
      );
      addTearDown(sub.close);

      expect(container.read(conversationLastReadProvider(key)).value, isNull);
      expect(repo.watched, isEmpty);
    });
  });

  group('spaceConversationsProvider', () {
    const wsA = 'ws-1';
    const wsB = 'ws-2';

    Space space(String id, String? workspaceId) => Space(
      id: id,
      name: id,
      workspaceId: workspaceId,
      createdAt: DateTime(2024),
      updatedAt: DateTime(2024),
    );

    ProviderContainer containerWith({
      required AsyncValue<List<Space>> inA,
      required AsyncValue<List<Space>> inB,
      required _RecordingConversationRepository repo,
    }) {
      final container = ProviderContainer(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_MutableActiveWorkspaceId.new),
          workspaceSpacesProvider(wsA).overrideWithValue(inA),
          workspaceSpacesProvider(wsB).overrideWithValue(inB),
          conversationRepositoryProvider.overrideWithValue(repo),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    /// Reads the conversation list while holding a listener open — the
    /// provider is autoDispose, so a bare `read(...future)` would dispose it
    /// mid-loading.
    Future<List<Conversation>> readConversations(
      ProviderContainer container,
      String spaceId,
    ) async {
      final sub = container.listen(
        spaceConversationsProvider(spaceId),
        (_, _) {},
      );
      addTearDown(sub.close);
      return container.read(spaceConversationsProvider(spaceId).future);
    }

    test('watches a space of the active workspace', () async {
      final repo = _RecordingConversationRepository();
      final container = containerWith(
        inA: AsyncData([space('ch-a', wsA)]),
        inB: const AsyncLoading(),
        repo: repo,
      );

      await readConversations(container, 'ch-a');

      expect(repo.watched, [(workspaceId: wsA, spaceId: 'ch-a')]);
    });

    test('never watches a space belonging to another workspace', () async {
      final repo = _RecordingConversationRepository();
      final container = containerWith(
        inA: AsyncData([space('ch-foreign', wsB)]),
        inB: const AsyncLoading(),
        repo: repo,
      );

      expect(await readConversations(container, 'ch-foreign'), isEmpty);
      expect(repo.watched, isEmpty);
    });

    test(
      'opens no watch for the previous workspace\'s spaces on a switch',
      () async {
        // The switch race this guard exists for. The sidebar renders a row per
        // space and survives a workspace switch, so when the ambient workspace
        // id flips, Riverpod recomputes this provider for every row — still
        // keyed on the OLD workspace's spaces — one frame before the rebuild
        // that drops those rows. Ungated, each recompute sent the server a
        // `(new workspace, old space)` pair it must reject
        // ("Space belongs to a different workspace"), one warning per visible
        // space per switch.
        final repo = _RecordingConversationRepository();
        final container = containerWith(
          inA: AsyncData([space('ch-a', wsA)]),
          // ws-2's space list is still loading at the instant of the flip —
          // exactly the window the recompute lands in.
          inB: const AsyncLoading(),
          repo: repo,
        );

        expect(
          (await readConversations(container, 'ch-a')).single.id, //
          'conv-of-ch-a',
        );
        expect(repo.watched, [(workspaceId: wsA, spaceId: 'ch-a')]);

        (container.read(activeWorkspaceIdProvider.notifier)
                as _MutableActiveWorkspaceId)
            .switchTo(wsB);

        // Empty rather than the recorded conversation proves the provider DID
        // re-run under the new workspace and the guard closed it down — and
        // `watched` is unchanged, so nothing new went on the wire.
        expect(await readConversations(container, 'ch-a'), isEmpty);
        expect(repo.watched, [(workspaceId: wsA, spaceId: 'ch-a')]);
      },
    );
  });

  group('space chat data listener ownership', () {
    const ws = 'ws-1';

    ProviderContainer containerWith(
      ConversationRepository repo, {
      Stream<List<Conversation>>? conversations,
      bool archivedSpace = false,
    }) {
      final container = ProviderContainer(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_MutableActiveWorkspaceId.new),
          workspaceSpacesProvider(ws).overrideWithValue(
            AsyncData([
              Space(
                id: 'ch-a',
                name: 'a',
                workspaceId: ws,
                createdAt: DateTime(2024),
                updatedAt: DateTime(2024),
                archivedAt: archivedSpace ? DateTime(2026) : null,
              ),
            ]),
          ),
          conversationRepositoryProvider.overrideWithValue(repo),
          if (conversations != null)
            spaceConversationsProvider(
              'ch-a',
            ).overrideWith((ref) => conversations),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    test(
      'opens the cached standing conversation without an ensure call',
      () async {
        final repo = _RecordingConversationRepository();
        final container = containerWith(repo);
        final subscription = container.listen(
          standingConversationIdProvider('ch-a'),
          (_, _) {},
        );
        addTearDown(subscription.close);

        expect(
          await container.read(standingConversationIdProvider('ch-a').future),
          'conv-of-ch-a',
        );
        // The repository deliberately throws for ensure: opening existing
        // history must not require a live mutation-capable connection.
      },
    );

    test(
      'cached standing selection is scoped and follows revalidation',
      () async {
        final rows = StreamController<List<Conversation>>();
        addTearDown(rows.close);
        final container = containerWith(
          _RecordingConversationRepository(),
          conversations: rows.stream,
        );
        Conversation conversation(
          String id,
          int year, {
          String workspaceId = ws,
          String? anchor,
        }) => Conversation(
          id: id,
          workspaceId: workspaceId,
          spaceId: 'ch-a',
          title: id,
          anchorMessageId: anchor,
          createdAt: DateTime(year),
          updatedAt: DateTime(year),
        );
        final resolved = <String>[];
        final subscription = container.listen(
          standingConversationIdProvider('ch-a'),
          (_, next) {
            if (next.asData case final value?) {
              resolved.add(value.value);
            }
          },
        );
        addTearDown(subscription.close);
        rows.add([
          conversation('thread', 2020, anchor: 'message'),
          conversation('foreign', 2021, workspaceId: 'other'),
          conversation('newer', 2025),
          conversation('standing', 2024),
        ]);
        expect(
          await container.read(standingConversationIdProvider('ch-a').future),
          'standing',
        );
        rows.add([conversation('newer', 2025)]);
        await container.pump();
        expect(
          await container.read(standingConversationIdProvider('ch-a').future),
          'newer',
        );
        expect(resolved, containsAllInOrder(['standing', 'newer']));
      },
    );

    group('when every root is archived', () {
      Conversation archived(String id, int year) => Conversation(
        id: id,
        workspaceId: ws,
        spaceId: 'ch-a',
        title: id,
        status: ConversationStatus.archived,
        archivedAt: DateTime(year),
        createdAt: DateTime(2020),
        updatedAt: DateTime(2020),
      );

      Future<(String, _RecordingConversationRepository)> resolve({
        required bool archivedSpace,
        bool hadConversations = true,
      }) async {
        final repo = _RecordingConversationRepository();
        final container = containerWith(
          repo,
          archivedSpace: archivedSpace,
          conversations: Stream.value([
            if (hadConversations) ...[
              archived('older', 2024),
              archived('newer', 2025),
            ],
          ]),
        );
        final subscription = container.listen(
          standingConversationIdProvider('ch-a'),
          (_, _) {},
        );
        addTearDown(subscription.close);
        final id = await container.read(
          standingConversationIdProvider('ch-a').future,
        );
        return (id, repo);
      }

      test('an archived space opens its newest archived root, with no '
          'ensure (a guest may not make one)', () async {
        final (id, repo) = await resolve(archivedSpace: true);
        expect(id, 'newer');
        expect(repo.ensures, 0);
      });

      test('an archived space that never had a conversation is refused '
          'space_archived, with no ensure', () async {
        await expectLater(
          resolve(archivedSpace: true, hadConversations: false),
          throwsA(isA<SpaceArchivedException>()),
        );
      });

      test('an open space asks the server for a new one', () async {
        final (id, repo) = await resolve(archivedSpace: false);
        expect(id, 'minted');
        // Twice as it stands before this change too: the first resolution
        // runs again once the lists load, and this fake list never carries
        // the minted row. The server answers the same root both times.
        expect(repo.ensures, isPositive);
      });
    });

    test('a cold open of an archived space never says "archived" from the '
        'list read before the space was known', () async {
      // The space list loads after the sidebar already watches the space's
      // conversations, which answer an empty list until ownership is known.
      final spaces = StreamController<List<Space>>();
      addTearDown(spaces.close);
      final rows = StreamController<List<Conversation>>.broadcast();
      addTearDown(rows.close);
      final container = ProviderContainer(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_MutableActiveWorkspaceId.new),
          workspaceSpacesProvider(ws).overrideWith((ref) => spaces.stream),
          conversationRepositoryProvider.overrideWithValue(
            _ListedConversations(rows.stream),
          ),
        ],
      );
      addTearDown(container.dispose);
      final sidebar = container.listen(
        spaceConversationsProvider('ch-a'),
        (_, _) {},
      );
      addTearDown(sidebar.close);
      await settle(container);
      expect(
        container.read(spaceConversationsProvider('ch-a')).value,
        isEmpty,
        reason: 'the placeholder while the space list loads',
      );
      final states = <AsyncValue<String>>[];
      final standing = container.listen(
        standingConversationIdProvider('ch-a'),
        (_, next) => states.add(next),
        fireImmediately: true,
      );
      addTearDown(standing.close);
      await settle(container);

      spaces.add([
        Space(
          id: 'ch-a',
          name: 'a',
          workspaceId: ws,
          createdAt: DateTime(2024),
          updatedAt: DateTime(2024),
          archivedAt: DateTime(2026),
        ),
      ]);
      await settle(container);
      rows.add([
        Conversation(
          id: 'root',
          workspaceId: ws,
          spaceId: 'ch-a',
          title: 'root',
          status: ConversationStatus.archived,
          archivedAt: DateTime(2026),
          createdAt: DateTime(2020),
          updatedAt: DateTime(2020),
        ),
      ]);
      await settle(container);
      await settle(container);

      expect(
        states.where((s) => s.error is SpaceArchivedException),
        isEmpty,
        reason: 'no "archived, Restore" before the real list is read',
      );
      expect(
        await container.read(standingConversationIdProvider('ch-a').future),
        'root',
      );
    });

    test('leaving releases only the last conversation-list listener', () async {
      final repo = _RecordingConversationRepository();
      final container = containerWith(repo);
      final first = container.listen(
        spaceConversationsProvider('ch-a'),
        (_, _) {},
      );
      final second = container.listen(
        spaceConversationsProvider('ch-a'),
        (_, _) {},
      );
      await container.read(spaceConversationsProvider('ch-a').future);
      expect(repo.watched, hasLength(1));

      first.close();
      await container.pump();
      expect(
        repo.cancellations,
        0,
        reason: 'the second viewer is still mounted',
      );
      second.close();
      await container.pump();
      expect(repo.cancellations, 1);

      final revisit = container.listen(
        spaceConversationsProvider('ch-a'),
        (_, _) {},
      );
      await container.read(spaceConversationsProvider('ch-a').future);
      expect(repo.watched, hasLength(2), reason: 'revisit revalidates');
      revisit.close();
    });

    test(
      'closing an unresolved standing id cancels its conversation watch',
      () async {
        var cancellations = 0;
        final rows = StreamController<List<Conversation>>(
          onCancel: () => cancellations++,
        );
        addTearDown(rows.close);
        final container = containerWith(
          _RecordingConversationRepository(),
          conversations: rows.stream,
        );
        final listener = container.listen(
          standingConversationIdProvider('ch-a'),
          (_, _) {},
        );
        await container.pump();
        listener.close();
        await container.pump();
        expect(cancellations, 1);
      },
    );
  });

  group('spaceBusyConversationIdsProvider', () {
    AgentRunLog run(String id, {String? conversationId}) => AgentRunLog(
      id: id,
      workspaceId: 'ws-1',
      spaceId: 'ch-1',
      conversationId: conversationId,
      startedAt: DateTime(2024),
      status: RunStatus.running,
    );

    ProviderContainer containerWith(List<AgentRunLog> runs) {
      final container = ProviderContainer(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_StubActiveWorkspaceId.new),
          // The provider only opens the space's run stream for a space the
          // active workspace owns, so the list has to carry it — see
          // `workspaceOwningSpace`.
          workspaceSpacesProvider('ws-1').overrideWithValue(
            AsyncData([
              Space(
                id: 'ch-1',
                name: 'ch-1',
                workspaceId: 'ws-1',
                createdAt: DateTime(2024),
                updatedAt: DateTime(2024),
              ),
            ]),
          ),
          spaceActiveRunsProvider((
            workspaceId: 'ws-1',
            spaceId: 'ch-1',
          )).overrideWith((ref) => Stream.value(runs)),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    /// Reads while holding a listener open: the provider is autoDispose, and a
    /// bare `read` would tear the stream down before it emitted.
    Future<Set<String>> busyIds(ProviderContainer container) async {
      final sub = container.listen(
        spaceBusyConversationIdsProvider('ch-1'),
        (_, _) {},
      );
      addTearDown(sub.close);
      await container.read(
        spaceActiveRunsProvider((workspaceId: 'ws-1', spaceId: 'ch-1')).future,
      );
      return container.read(spaceBusyConversationIdsProvider('ch-1'));
    }

    test('reports the conversations their runs name', () async {
      final ids = await busyIds(
        containerWith([
          run('r1', conversationId: 'conv-a'),
          run('r2', conversationId: 'conv-c'),
        ]),
      );

      expect(ids, {'conv-a', 'conv-c'});
    });

    test('is empty while nothing is running', () async {
      expect(await busyIds(containerWith(const [])), isEmpty);
    });

    test('drops a run that names no conversation', () async {
      // Unattributable to any row, so the sidebar leaves its signal on the
      // space — dropping it here is what keeps the space row spinning for it
      // rather than the whole space reading as idle.
      final ids = await busyIds(
        containerWith([run('r1'), run('r2', conversationId: 'conv-b')]),
      );

      expect(ids, {'conv-b'});
    });
  });

  group('conversationUnreadProvider', () {
    const ws = 'ws-1';
    const spaceId = 'ch-1';
    final cursor = FeedPosition(at: DateTime(2024, 6, 1, 12), seq: 10);
    final before = FeedPosition(at: DateTime(2024, 6, 1, 11), seq: 3);
    final after = FeedPosition(at: DateTime(2024, 6, 1, 13), seq: 20);
    // Written in the very second of the read, after it.
    final sameSecondLater = FeedPosition(at: DateTime(2024, 6, 1, 12), seq: 11);

    ProviderContainer containerWith({
      required Map<String, FeedPosition>? reads,
      required Map<String, FeedPosition> lastAgentByConversation,
      Set<String> conversationsNeedingInput = const {},
    }) {
      final container = ProviderContainer(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_StubActiveWorkspaceId.new),
          workspaceSpacesProvider(ws).overrideWithValue(
            AsyncData([
              Space(
                id: spaceId,
                name: spaceId,
                workspaceId: ws,
                createdAt: DateTime(2024),
                updatedAt: DateTime(2024),
              ),
            ]),
          ),
          // Null keeps the cursors loading.
          userConversationReadsProvider(ws).overrideWithValue(
            reads == null
                ? const AsyncLoading<Map<String, FeedPosition>>()
                : AsyncData(reads),
          ),
          workspaceSpaceActivityProvider(ws).overrideWithValue(
            AsyncData({
              spaceId: SpaceActivity(
                spaceId: spaceId,
                lastAgentMessageByConversation: lastAgentByConversation,
                openQuestionCount: conversationsNeedingInput.length,
                conversationsNeedingInput: conversationsNeedingInput,
              ),
            }),
          ),
        ],
      );
      addTearDown(container.dispose);
      return container;
    }

    bool conversationUnread(ProviderContainer container, String id) =>
        container.read(
          conversationUnreadProvider((spaceId: spaceId, conversationId: id)),
        );

    test('needs input is true only for the conversation that asked', () {
      final container = containerWith(
        reads: {'c-asked': cursor, 'c-other': cursor},
        lastAgentByConversation: {'c-asked': after, 'c-other': after},
        conversationsNeedingInput: {'c-asked'},
      );
      bool needsInput(String id) => container.read(
        conversationNeedsInputProvider((spaceId: spaceId, conversationId: id)),
      );
      expect(needsInput('c-asked'), isTrue);
      expect(needsInput('c-other'), isFalse);
    });

    test('a conversation is unread past its own cursor', () {
      final lastAgent = {
        'c-new': after,
        'c-same-second': sameSecondLater,
        'c-at-cursor': cursor,
        'c-old': before,
      };
      final container = containerWith(
        reads: {for (final id in lastAgent.keys) id: cursor},
        lastAgentByConversation: lastAgent,
      );

      for (final (id, unread) in [
        ('c-new', true),
        ('c-same-second', true),
        ('c-at-cursor', false),
        ('c-old', false),
      ]) {
        expect(conversationUnread(container, id), unread, reason: id);
      }
    });

    test('a conversation never read is unread once an agent wrote in it', () {
      final container = containerWith(
        reads: const {},
        lastAgentByConversation: {'c-new': after},
      );

      expect(conversationUnread(container, 'c-new'), isTrue);
      // No agent message there (an archived conversation reports none).
      expect(conversationUnread(container, 'c-quiet'), isFalse);
    });

    test('nothing is unread while the cursors load', () {
      final container = containerWith(
        reads: null,
        lastAgentByConversation: {'c-new': after},
      );

      expect(conversationUnread(container, 'c-new'), isFalse);
      expect(container.read(spaceUnreadProvider(spaceId)), isFalse);
    });

    test('a space is unread while any of its conversations is', () {
      final lastAgent = {'c-read': cursor, 'c-unread': after};
      final oneUnread = containerWith(
        reads: {'c-read': cursor, 'c-unread': cursor},
        lastAgentByConversation: lastAgent,
      );
      final allRead = containerWith(
        reads: {'c-read': cursor, 'c-unread': after},
        lastAgentByConversation: lastAgent,
      );

      expect(oneUnread.read(spaceUnreadProvider(spaceId)), isTrue);
      expect(allRead.read(spaceUnreadProvider(spaceId)), isFalse);
    });
  });

  group('sidebar value stability', () {
    const ws = 'ws-1';

    Space space(String id, {String? name, DateTime? updatedAt}) => Space(
      id: id,
      name: name ?? id,
      workspaceId: ws,
      createdAt: DateTime(2024),
      updatedAt: updatedAt ?? DateTime(2024),
    );

    test('visible spaces ignore an emission that only bumps updatedAt, but '
        'follow a rename and a reorder', () async {
      final spaces = StreamController<List<Space>>();
      addTearDown(spaces.close);
      final container = ProviderContainer(
        overrides: [
          workspaceSpacesProvider(ws).overrideWith((ref) => spaces.stream),
          workspaceSpaceActivityProvider(
            ws,
          ).overrideWithValue(const AsyncData({})),
        ],
      );
      addTearDown(container.dispose);
      var notifications = 0;
      final sub = container.listen(
        workspaceVisibleSpacesProvider(ws),
        (_, _) => notifications++,
      );
      addTearDown(sub.close);

      spaces.add([space('a'), space('b')]);
      await settle(container);
      final first = container.read(workspaceVisibleSpacesProvider(ws));
      expect(first.map((s) => s.id), ['a', 'b']);
      final afterLoad = notifications;

      // A message in `a`: same rows, newer timestamp.
      spaces.add([space('a', updatedAt: DateTime(2025)), space('b')]);
      await settle(container);
      expect(notifications, afterLoad);
      expect(container.read(workspaceVisibleSpacesProvider(ws)), same(first));

      // A message in `b` makes it the most recent: a real reorder.
      spaces.add([space('b', updatedAt: DateTime(2026)), space('a')]);
      await settle(container);
      expect(notifications, afterLoad + 1);
      expect(
        container.read(workspaceVisibleSpacesProvider(ws)).map((s) => s.id),
        ['b', 'a'],
      );

      spaces.add([space('b', name: 'renamed'), space('a')]);
      await settle(container);
      expect(notifications, afterLoad + 2);
      expect(
        container.read(workspaceVisibleSpacesProvider(ws)).first.name,
        'renamed',
      );
    });

    test('run starts and busy ids ignore output stamps', () async {
      final runs = StreamController<List<AgentRunLog>>();
      addTearDown(runs.close);
      final container = ProviderContainer(
        overrides: [
          activeWorkspaceIdProvider.overrideWith(_StubActiveWorkspaceId.new),
          workspaceSpacesProvider(
            ws,
          ).overrideWithValue(AsyncData([space('ch-1')])),
          spaceActiveRunsProvider((
            workspaceId: ws,
            spaceId: 'ch-1',
          )).overrideWith((ref) => runs.stream),
        ],
      );
      addTearDown(container.dispose);
      var starts = 0;
      var busy = 0;
      final startsSub = container.listen(
        spaceRunStartedAtProvider('ch-1'),
        (_, _) => starts++,
      );
      final busySub = container.listen(
        spaceBusyConversationIdsProvider('ch-1'),
        (_, _) => busy++,
      );
      addTearDown(startsSub.close);
      addTearDown(busySub.close);

      AgentRunLog run({String id = 'r1', DateTime? lastOutputAt}) =>
          AgentRunLog(
            id: id,
            workspaceId: ws,
            spaceId: 'ch-1',
            conversationId: 'conv-a',
            startedAt: DateTime(2024),
            lastOutputAt: lastOutputAt,
            status: RunStatus.running,
          );

      runs.add([run()]);
      await container.pump();
      expect(container.read(spaceBusyConversationIdsProvider('ch-1')), {
        'conv-a',
      });
      final startsAfterRun = starts;
      final busyAfterRun = busy;

      // The server rewrites the running agent's output stamp every second.
      for (var second = 1; second <= 3; second++) {
        runs.add([run(lastOutputAt: DateTime(2024, 1, 1, 0, 0, second))]);
        await container.pump();
      }
      expect(starts, startsAfterRun);
      expect(busy, busyAfterRun);

      runs.add(const []);
      await container.pump();
      expect(container.read(spaceRunStartedAtProvider('ch-1')), isEmpty);
      expect(container.read(spaceBusyConversationIdsProvider('ch-1')), isEmpty);
      expect(starts, startsAfterRun + 1);
      expect(busy, busyAfterRun + 1);
    });
  });
}

/// Pins the active workspace to `ws-1` without touching preferences/database.
class _StubActiveWorkspaceId extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => 'ws-1';
}

/// Starts at `ws-1` and can be flipped, so a test can reproduce a workspace
/// switch without the real notifier's preference write.
/// Answers every space's conversation watch from [rows]; nothing else of the
/// repository is reached.
class _ListedConversations implements ConversationRepository {
  _ListedConversations(this.rows);

  final Stream<List<Conversation>> rows;

  @override
  Stream<List<Conversation>> watchForSpace({
    required String workspaceId,
    required String spaceId,
  }) => rows;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _MutableActiveWorkspaceId extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => 'ws-1';

  void switchTo(String id) => state = id;
}

/// Lets a stream event reach its provider, then flushes the container: one
/// `pump` alone can run before the event is delivered, which would make a
/// "nothing notified" assertion pass for the wrong reason.
Future<void> settle(ProviderContainer container) async {
  await Future<void>.delayed(Duration.zero);
  await container.pump();
}
