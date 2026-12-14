import 'dart:async';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/pr_reminder_events.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/catalog/pr_reminder_ops.dart';
import 'package:cc_server_core/src/notification_wire.dart';
import 'package:cc_server_core/src/pr_review/pr_reminder_sweep.dart';
import 'package:test/test.dart';

import '../helpers/test_database.dart';

Repo _repo(String id, String name) => Repo(
  id: id,
  name: name,
  path: '/tmp/$name',
  remoteOwner: 'acme',
  remoteName: name,
  createdAt: DateTime(2026),
  updatedAt: DateTime(2026),
);

/// A person's pull request reminder, end to end on the server: the ops set,
/// read and cancel only the caller's own reminder in the bound workspace's
/// database; the sweep fires a due reminder as a notification directed at
/// that person alone, removes it, and fires on its first pass whatever came
/// due while the server was down.
void main() {
  final shopUi = _repo('r-shop', 'shop-ui');
  late GlobalDatabase global;
  late WorkspaceDatabaseManager dbs;
  late DaoPrReminderStore store;
  late _Members members;
  late List<RepoOp> ops;
  late DateTime now;

  setUp(() async {
    global = createTestGlobalDatabase();
    dbs = createTestWorkspaceDatabases(global: global);
    for (final id in ['ws1', 'ws2']) {
      await seedTestWorkspace(global, dbs, id);
    }
    store = DaoPrReminderStore(dbs);
    members = _Members()
      ..add('ws1', 'ana', grants: {shopUi.id: RepoGrantLevel.read})
      ..add('ws1', 'ben', grants: {shopUi.id: RepoGrantLevel.read})
      ..add('ws1', 'cal')
      ..add('ws2', 'ana', grants: {shopUi.id: RepoGrantLevel.read});
    now = DateTime.utc(2026, 12, 14, 10);
    ops = buildPrReminderOps(
      store,
      linkedRepos: (workspaceId) async => [shopUi],
      members: members,
      forgeAccess: (workspaceId, userId, repo) async {},
      clock: () => now,
    );
  });

  tearDown(() async {
    await dbs.closeAll();
    await global.close();
  });

  Future<Map<String, dynamic>> call(
    String op,
    String user, {
    String workspaceId = 'ws1',
    Map<String, dynamic> extra = const {},
  }) async {
    final result = await ops
        .singleWhere((o) => o.name == op)
        .handler(
          RepoOpContext(
            args: {
              'workspace_id': workspaceId,
              'owner': 'acme',
              'repo': 'shop-ui',
              'pr_number': 7,
              ...extra,
            },
            workspaceId: workspaceId,
            deviceId: 'dev-$user',
            userId: user,
          ),
        );
    return (result as Map).cast<String, dynamic>();
  }

  Future<Map<String, dynamic>> set(
    String user,
    DateTime at, {
    String workspaceId = 'ws1',
  }) => call(
    'prReminders.set',
    user,
    workspaceId: workspaceId,
    extra: {'remind_at': at.toIso8601String(), 'pr_title': 'Add a cart'},
  );

  PrReminderSweep sweepAt(DomainEventBus bus, DateTime Function() clock) =>
      PrReminderSweep(
        store: store,
        workspaceRepository: _Workspaces(['ws1', 'ws2']),
        members: members,
        eventBus: bus,
        clock: clock,
      );

  group('ops', () {
    test('set, read and cancel act on the caller alone', () async {
      final at = now.add(const Duration(hours: 3));
      final stored = (await set('ana', at))['reminder'] as Map;
      expect(stored['user_id'], 'ana');
      expect(stored['repo_full_name'], 'acme/shop-ui');
      expect(stored['remind_at'], at.toIso8601String());

      expect((await call('prReminders.get', 'ana'))['reminder'], isNotNull);
      // Ben sees none of Ana's: a reminder is the setter's own.
      expect((await call('prReminders.get', 'ben'))['reminder'], isNull);
      expect(
        (await call('prReminders.cancel', 'ben'))['cancelled'],
        isFalse,
        reason: "cancelling as Ben leaves Ana's reminder",
      );
      expect((await call('prReminders.get', 'ana'))['reminder'], isNotNull);

      expect((await call('prReminders.cancel', 'ana'))['cancelled'], isTrue);
      expect((await call('prReminders.get', 'ana'))['reminder'], isNull);
    });

    test('setting again replaces the time, one row per person', () async {
      await set('ana', now.add(const Duration(hours: 1)));
      final later = now.add(const Duration(days: 2));
      await set('ana', later);
      final due = await store.due('ws1', now.add(const Duration(days: 3)));
      expect(due, hasLength(1));
      expect(due.single.remindAt, later);
    });

    test(
      'a time in the past, too far ahead or unparsable is refused',
      () async {
        for (final at in [
          now.subtract(const Duration(minutes: 1)).toIso8601String(),
          now.add(const Duration(days: 400)).toIso8601String(),
          'tomorrow',
        ]) {
          await expectLater(
            call(
              'prReminders.set',
              'ana',
              extra: {'remind_at': at, 'pr_title': 'x'},
            ),
            throwsA(isA<ValidationException>()),
            reason: at,
          );
        }
      },
    );

    test('no grant on the repo: refused before any write', () async {
      await expectLater(
        set('cal', now.add(const Duration(hours: 1))),
        throwsA(isA<AuthException>()),
      );
      expect(await store.due('ws1', now.add(const Duration(days: 2))), isEmpty);
    });

    test('a reminder lives in its own workspace only', () async {
      await set('ana', now.add(const Duration(hours: 1)));
      expect(
        (await call('prReminders.get', 'ana', workspaceId: 'ws2'))['reminder'],
        isNull,
      );
      expect(
        (await call(
          'prReminders.cancel',
          'ana',
          workspaceId: 'ws2',
        ))['cancelled'],
        isFalse,
      );
      expect(await store.due('ws2', now.add(const Duration(days: 2))), isEmpty);
      expect(
        await store.due('ws1', now.add(const Duration(days: 2))),
        hasLength(1),
      );
    });
  });

  group('sweep', () {
    test('a due reminder notifies the person who set it, once', () async {
      await set('ana', now.add(const Duration(minutes: 30)));
      await set('ben', now.add(const Duration(days: 1)));
      final bus = DomainEventBus();
      final fired = <PrReminderDue>[];
      final sub = bus.on<PrReminderDue>().listen(fired.add);
      var clock = now.add(const Duration(minutes: 31));
      final sweep = sweepAt(bus, () => clock);

      await sweep.sweep();
      await Future<void>.delayed(Duration.zero);
      expect(fired, hasLength(1));
      final event = fired.single;
      expect(event.forUserId, 'ana');
      expect(event.workspaceId, 'ws1');
      expect(event.repoOwner, 'acme');
      expect(event.repoName, 'shop-ui');
      expect(event.prNumber, 7);
      expect(event.forge, ForgeHost.github);

      final frame = prReminderFrame(event);
      expect(frame.method, 'notifications/pr_reminder');
      expect(
        notificationTargetsUser(frame.method, frame.params, 'ana'),
        isTrue,
      );
      expect(
        notificationTargetsUser(frame.method, frame.params, 'ben'),
        isFalse,
      );

      // Fired and removed: the next pass sends nothing more.
      await sweep.sweep();
      await Future<void>.delayed(Duration.zero);
      expect(fired, hasLength(1));
      expect((await call('prReminders.get', 'ana'))['reminder'], isNull);
      expect((await call('prReminders.get', 'ben'))['reminder'], isNotNull);

      clock = now.add(const Duration(days: 2));
      await sweep.sweep();
      await Future<void>.delayed(Duration.zero);
      expect(fired.map((e) => e.forUserId), ['ana', 'ben']);
      await sub.cancel();
    });

    test('the first pass after a restart fires what came due while down, in '
        'every workspace', () async {
      await set('ana', now.add(const Duration(minutes: 5)));
      await set('ana', now.add(const Duration(hours: 2)), workspaceId: 'ws2');
      // The server stops; a fresh sweep starts a day later.
      final bus = DomainEventBus();
      final fired = <PrReminderDue>[];
      final sub = bus.on<PrReminderDue>().listen(fired.add);
      final sweep = sweepAt(bus, () => now.add(const Duration(days: 1)))
        ..start();
      addTearDown(sweep.dispose);
      await _until(() => fired.length == 2);
      expect(fired.map((e) => e.workspaceId).toSet(), {'ws1', 'ws2'});
      await sub.cancel();
    });

    test(
      'a reminder whose person left the workspace is dropped silently',
      () async {
        await set('ben', now.add(const Duration(minutes: 5)));
        members.leave('ws1', 'ben');
        final bus = DomainEventBus();
        final fired = <PrReminderDue>[];
        final sub = bus.on<PrReminderDue>().listen(fired.add);
        await sweepAt(bus, () => now.add(const Duration(hours: 1))).sweep();
        await Future<void>.delayed(Duration.zero);
        expect(fired, isEmpty);
        expect(
          await store.due('ws1', now.add(const Duration(days: 9))),
          isEmpty,
        );
        await sub.cancel();
      },
    );

    test('a reminder set again after it was read keeps its new time', () async {
      await set('ana', now.add(const Duration(minutes: 5)));
      final read = (await store.due(
        'ws1',
        now.add(const Duration(hours: 1)),
      )).single;
      await set('ana', now.add(const Duration(days: 1)));
      expect(await store.remove(read), isFalse);
      expect(
        (await store.due(
          'ws1',
          now.add(const Duration(days: 2)),
        )).single.remindAt,
        now.add(const Duration(days: 1)),
      );
    });
  });
}

Future<void> _until(bool Function() done) async {
  for (var i = 0; i < 100 && !done(); i++) {
    await Future<void>.delayed(const Duration(milliseconds: 10));
  }
  expect(done(), isTrue);
}

class _Workspaces implements WorkspaceRepository {
  _Workspaces(this.ids);

  final List<String> ids;

  @override
  Stream<List<Workspace>> watchAll() => Stream.value([
    for (final id in ids)
      Workspace(
        id: id,
        name: id,
        createdAt: DateTime(2026),
        updatedAt: DateTime(2026),
      ),
  ]);

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

class _Members implements WorkspaceMembershipRepository {
  final _members = <String, WorkspaceMember>{};
  final _grants = <String, Map<String, RepoGrantLevel>>{};

  void add(
    String workspaceId,
    String userId, {
    Map<String, RepoGrantLevel> grants = const {},
  }) {
    _members['$workspaceId/$userId'] = WorkspaceMember(
      id: '$workspaceId-$userId',
      workspaceId: workspaceId,
      userId: userId,
      role: WorkspaceRole.member,
      joinedAt: DateTime(2026),
    );
    _grants['$workspaceId/$userId'] = grants;
  }

  void leave(String workspaceId, String userId) =>
      _members.remove('$workspaceId/$userId');

  @override
  Future<WorkspaceMember?> getMember(String workspaceId, String userId) async =>
      _members['$workspaceId/$userId'];

  @override
  Future<Map<String, RepoGrantLevel>> getRepoGrants(
    String workspaceId,
    String userId,
  ) async => Map.of(_grants['$workspaceId/$userId'] ?? const {});

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
