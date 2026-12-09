import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_tuple.dart';
import 'package:cc_domain/core/domain/entities/workspace_member.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/calendar/domain/entities/calendar_event.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_persistence/cc_persistence.dart';
import 'package:cc_server_core/src/catalog/calendar_read_ops.dart';
import 'package:cc_server_core/src/rpc_exception_mapper.dart';
import 'package:test/test.dart';

import '../helpers/rebac_fixture.dart';

/// A calendar is one member's. Two members of one workspace, each with their
/// own connected account: neither is sent the other's events, by any read,
/// and a meeting's link to an event follows the meeting's grants.
void main() {
  const ws = 'ws-1';
  final start = DateTime.utc(2026, 6, 11, 10);

  late RebacFixture rebac;
  late DaoCalendarRepository calendars;
  late RepoOpDispatcher dispatcher;
  late Map<String, WatchQuery> watches;

  CalendarEvent event(String id, String accountId) => CalendarEvent(
    id: id,
    workspaceId: ws,
    accountId: accountId,
    externalEventId: 'x-$id',
    calendarId: 'primary',
    title: 'Event $id',
    startTime: start,
    endTime: start.add(const Duration(minutes: 30)),
    updatedAt: start,
  );

  Future<void> grantMeeting(String meetingId, String userId, String relation) =>
      rebac.tuples.writeTuple(
        RebacTuple(
          workspaceId: ws,
          object: RebacObject.meeting(meetingId),
          relation: relation,
          subject: RebacSubject.user(userId),
          createdAt: DateTime.utc(2026),
        ),
      );

  setUp(() async {
    rebac = await RebacFixture.open(members: _Members(), agents: _Agents());
    addTearDown(rebac.close);
    calendars = DaoCalendarRepository(rebac.dbs);
    for (final (id, userId) in [('acc-ada', 'ada'), ('acc-bob', 'bob')]) {
      await calendars.upsertAccount(
        CalendarAccount(
          id: id,
          workspaceId: ws,
          userId: userId,
          providerId: 'google',
          accountEmail: '$id@example.com',
        ),
      );
    }
    await calendars.upsertEvents([
      event('e-ada', 'acc-ada'),
      event('e-bob', 'acc-bob'),
    ]);
    await rebac.dbs.of(ws).customStatement(
      'INSERT INTO meetings (id, workspace_id, title) VALUES (?, ?, ?)',
      ['m-ada', ws, 'Ada\'s meeting'],
    );
    await grantMeeting('m-ada', 'ada', 'owner');

    dispatcher = RepoOpDispatcher(
      registry: RepoOpRegistry(
        buildCalendarReadOps(
          calendarRepository: calendars,
          rebac: rebac.engine,
        ),
      ),
      resolveRole: (_, _) async => WorkspaceRole.member,
      mapException: mapAppExceptionToRpc,
    );
    watches = {
      for (final w in buildCalendarWatches(
        calendarRepository: calendars,
        rebac: rebac.engine,
        rebacRepository: rebac.tuples,
      ))
        w.name: w,
    };
  });

  Future<Map<String, dynamic>> call(
    String userId,
    String op, [
    Map<String, dynamic> args = const {},
  ]) => dispatcher.call(
    id: 1,
    params: {
      'op': op,
      'args': {'workspace_id': ws, ...args},
    },
    deviceId: 'device-$userId',
    userId: userId,
    sessionCapability: SessionCapability.fullClient,
  );

  Map<String, dynamic> result(Map<String, dynamic> response) {
    expect(response['error'], isNull);
    return ((response['result'] as Map)['data'] as Map).cast<String, dynamic>();
  }

  Future<Map<String, dynamic>> first(
    String userId,
    String watch, [
    Map<String, dynamic> args = const {},
  ]) => watches[watch]!
      .handler(
        WatchQueryContext(
          args: args,
          workspaceId: ws,
          deviceId: 'device-$userId',
          userId: userId,
        ),
      )
      .first;

  List<String> ids(Object? rows) => [
    for (final row in rows! as List) (row as Map)['id'] as String,
  ];

  final range = {
    'from': start.subtract(const Duration(days: 1)).toIso8601String(),
    'to': start.add(const Duration(days: 1)).toIso8601String(),
  };

  group('events', () {
    test('the range watch sends each member their own events only', () async {
      expect(
        ids(
          (await first('ada', 'calendar.watchEventsInRange', range))['events'],
        ),
        ['e-ada'],
      );
      expect(
        ids(
          (await first('bob', 'calendar.watchEventsInRange', range))['events'],
        ),
        ['e-bob'],
      );
      expect(
        (await first('cy', 'calendar.watchEventsInRange', range))['events'],
        isEmpty,
      );
    });

    test('a colleague\'s event reads as absent by id', () async {
      final mine = await first('ada', 'calendar.watchEventById', {
        'event_id': 'e-ada',
      });
      expect((mine['event'] as Map)['id'], 'e-ada');

      final theirs = await first('ada', 'calendar.watchEventById', {
        'event_id': 'e-bob',
      });
      expect(theirs['event'], isNull);
    });

    test('an account nobody owns shows its events to every member', () async {
      await calendars.upsertAccount(
        const CalendarAccount(
          id: 'acc-shared',
          workspaceId: ws,
          providerId: 'google',
          accountEmail: 'shared@example.com',
        ),
      );
      await calendars.upsertEvents([event('e-shared', 'acc-shared')]);

      expect(
        ids(
          (await first('bob', 'calendar.watchEventsInRange', range))['events'],
        ),
        unorderedEquals(['e-bob', 'e-shared']),
      );
    });

    test('the range watch follows a grant as it moves', () async {
      final frames = watches['calendar.watchEventsInRange']!
          .handler(
            const WatchQueryContext(
              args: {},
              workspaceId: ws,
              deviceId: 'device-bob',
              userId: 'bob',
            ).withArgs(range),
          )
          .map((frame) => ids(frame['events']).toSet());
      final seen = <Set<String>>[];
      final sub = frames.listen(seen.add);
      addTearDown(sub.cancel);
      await pumpEventQueue();
      expect(seen.last, {'e-bob'});

      await rebac.tuples.writeTuple(
        RebacTuple(
          workspaceId: ws,
          object: RebacObject.calendarAccount('acc-ada'),
          relation: 'viewer',
          subject: RebacSubject.user('bob'),
          createdAt: DateTime.utc(2026),
        ),
      );
      await pumpEventQueue(times: 50);
      expect(seen.last, {'e-ada', 'e-bob'});
    });
  });

  group('accounts and sources', () {
    test('each member is listed their own account only', () async {
      expect(
        ids(result(await call('ada', 'calendar.getAccounts'))['accounts']),
        ['acc-ada'],
      );
      expect(ids((await first('bob', 'calendar.watchAccounts'))['accounts']), [
        'acc-bob',
      ]);
    });

    test('a colleague\'s calendars are not listed', () async {
      final sources = await first('ada', 'calendar.watchSources', {
        'account_id': 'acc-bob',
      });
      expect(sources['sources'], isEmpty);
    });
  });

  group('a meeting\'s event', () {
    test('its owner links their own event, and reads it back', () async {
      result(
        await call('ada', 'calendar.linkMeetingToEvent', {
          'meeting_id': 'm-ada',
          'calendar_event_id': 'e-ada',
        }),
      );

      final event = result(
        await call('ada', 'calendar.getEventForMeeting', {
          'meeting_id': 'm-ada',
        }),
      )['event'];
      expect((event as Map)['id'], 'e-ada');
      expect(
        result(
          await call('ada', 'calendar.getMeetingIdForEvent', {
            'calendar_event_id': 'e-ada',
          }),
        )['meeting_id'],
        'm-ada',
      );
    });

    test('nobody links a meeting to a colleague\'s event', () async {
      final response = await call('ada', 'calendar.linkMeetingToEvent', {
        'meeting_id': 'm-ada',
        'calendar_event_id': 'e-bob',
      });
      expect(response['error'], isNotNull);
      expect(await calendars.getMeetingIdForEvent(ws, 'e-bob'), isNull);
    });

    test('someone who cannot edit the meeting neither links nor unlinks '
        'it', () async {
      await calendars.linkMeetingToEvent(
        workspaceId: ws,
        meetingId: 'm-ada',
        calendarEventId: 'e-ada',
      );
      await grantMeeting('m-ada', 'bob', 'viewer');

      final link = await call('bob', 'calendar.linkMeetingToEvent', {
        'meeting_id': 'm-ada',
        'calendar_event_id': 'e-bob',
      });
      final unlink = await call('bob', 'calendar.unlinkMeeting', {
        'meeting_id': 'm-ada',
      });

      expect(link['error'], isNotNull);
      expect(unlink['error'], isNotNull);
      expect(await calendars.getMeetingIdForEvent(ws, 'e-ada'), 'm-ada');
    });

    test('the event is read by whoever may open the meeting, and by nobody '
        'else', () async {
      await calendars.linkMeetingToEvent(
        workspaceId: ws,
        meetingId: 'm-ada',
        calendarEventId: 'e-ada',
      );

      final refused = await call('bob', 'calendar.getEventForMeeting', {
        'meeting_id': 'm-ada',
      });
      expect(refused['error'], isNotNull);

      await grantMeeting('m-ada', 'bob', 'viewer');
      final shared = result(
        await call('bob', 'calendar.getEventForMeeting', {
          'meeting_id': 'm-ada',
        }),
      )['event'];
      expect((shared as Map)['id'], 'e-ada');
    });

    test('which meeting an event belongs to is not told to someone who '
        'does not see the event', () async {
      await calendars.linkMeetingToEvent(
        workspaceId: ws,
        meetingId: 'm-ada',
        calendarEventId: 'e-ada',
      );
      await grantMeeting('m-ada', 'bob', 'viewer');

      expect(
        result(
          await call('bob', 'calendar.getMeetingIdForEvent', {
            'calendar_event_id': 'e-ada',
          }),
        )['meeting_id'],
        isNull,
      );
    });
  });
}

extension on WatchQueryContext {
  WatchQueryContext withArgs(Map<String, dynamic> args) => WatchQueryContext(
    args: args,
    workspaceId: workspaceId,
    deviceId: deviceId,
    userId: userId,
  );
}

class _Members implements WorkspaceMembershipRepository {
  @override
  Future<WorkspaceMember?> getMember(String workspaceId, String userId) async =>
      WorkspaceMember(
        id: 'm-$userId',
        workspaceId: workspaceId,
        userId: userId,
        role: WorkspaceRole.member,
        joinedAt: DateTime.utc(2026),
      );

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Agents implements AgentRepository {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
