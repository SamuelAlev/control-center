import 'package:cc_domain/features/calendar/domain/entities/calendar_event.dart';
import 'package:cc_domain/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:cc_infra/cc_infra.dart';
import 'package:rhttp/rhttp.dart';
import 'package:test/test.dart';

class _NullHttpClient implements RhttpClient {
  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

// Fake Google Calendar API client
class FakeGoogleCalendarApiClient extends GoogleCalendarApiClient {
  FakeGoogleCalendarApiClient() : super(_NullHttpClient());

  /// Scripted full-sync result (used when `syncToken` is null).
  GoogleCalendarEventsSyncResult fullResult =
      const GoogleCalendarEventsSyncResult(events: [], nextSyncToken: 'tok-1');

  /// Scripted incremental result (used when a `syncToken` is presented).
  GoogleCalendarEventsSyncResult incrementalResult =
      const GoogleCalendarEventsSyncResult(events: [], nextSyncToken: 'tok-2');

  /// When set, an incremental request throws 410 (token expired).
  bool expireToken = false;

  final List<String?> syncTokenCalls = [];

  /// When set, listing the account's calendars fails.
  bool failCalendarList = false;

  @override
  Future<List<GoogleCalendarListEntry>> listCalendars({
    required String accountId,
    CancelToken? cancelToken,
  }) async => failCalendarList
      ? throw StateError('calendar list unavailable')
      : const [
          GoogleCalendarListEntry(
            id: 'cal-1',
            summary: 'Primary',
            primary: true,
            accessRole: 'owner',
          ),
        ];

  /// The on-demand range path: a plain windowed fetch of the scripted events.
  @override
  Future<List<GoogleCalendarEvent>> listEvents({
    required String accountId,
    String calendarId = 'primary',
    required DateTime timeMin,
    required DateTime timeMax,
    bool singleEvents = true,
    String orderBy = 'startTime',
    CancelToken? cancelToken,
  }) async => fullResult.events;

  @override
  Future<GoogleCalendarEventsSyncResult> listEventsSync({
    required String accountId,
    String calendarId = 'primary',
    DateTime? timeMin,
    DateTime? timeMax,
    String? syncToken,
    CancelToken? cancelToken,
  }) async {
    syncTokenCalls.add(syncToken);
    if (syncToken != null) {
      if (expireToken) {
        throw const CalendarSyncTokenExpired();
      }
      return incrementalResult;
    }
    return fullResult;
  }
}

// Fake CalendarRepository — in-memory, only the sync-relevant surface
class FakeCalendarRepository implements CalendarRepository {
  final List<CalendarAccount> accounts = [];

  /// Upserted events keyed by externalEventId.
  final Map<String, CalendarEvent> events = {};

  /// Sync state keyed by `accountId|calendarId`.
  final Map<String, ({String token, DateTime? mintedAt})> syncStates = {};

  final List<Set<String>> deletedByExternalIds = [];
  int lastSyncedCalls = 0;
  int deleteMissingCalls = 0;
  int upsertSourcesCalls = 0;

  @override
  Future<List<CalendarAccount>> getAccounts(String workspaceId) async =>
      accounts;

  @override
  Future<void> upsertSources({
    required String workspaceId,
    required String accountId,
    required List<CalendarSource> sources,
  }) async {
    upsertSourcesCalls++;
  }

  @override
  Future<void> upsertEvents(List<CalendarEvent> incoming) async {
    for (final e in incoming) {
      events[e.externalEventId] = e;
    }
  }

  @override
  Future<void> deleteEventsMissingFrom({
    required String workspaceId,
    required String accountId,
    required String calendarId,
    required DateTime from,
    required DateTime to,
    required Set<String> keepExternalIds,
  }) async {
    deleteMissingCalls++;
    events.removeWhere((id, _) => !keepExternalIds.contains(id));
  }

  @override
  Future<void> deleteEventsByExternalIds({
    required String workspaceId,
    required String accountId,
    required String calendarId,
    required Set<String> externalIds,
  }) async {
    deletedByExternalIds.add(externalIds);
    events.removeWhere((id, _) => externalIds.contains(id));
  }

  /// `deleteEventsOutside` calls, in order.
  final List<
    ({
      DateTime from,
      DateTime to,
      List<({String accountId, DateTime from, DateTime to})> keep,
    })
  >
  evictions = [];

  @override
  Future<int> deleteEventsOutside({
    required String workspaceId,
    required DateTime from,
    required DateTime to,
    required List<({String accountId, DateTime from, DateTime to})> keep,
  }) async {
    evictions.add((from: from, to: to, keep: keep));
    return 0;
  }

  @override
  Future<({String token, DateTime? mintedAt})?> getSyncState(
    String workspaceId,
    String accountId,
    String calendarId,
  ) async => syncStates['$accountId|$calendarId'];

  @override
  Future<void> setSyncState(
    String workspaceId,
    String accountId,
    String calendarId, {
    required String? token,
    required DateTime? mintedAt,
  }) async {
    final key = '$accountId|$calendarId';
    if (token == null) {
      syncStates.remove(key);
    } else {
      syncStates[key] = (token: token, mintedAt: mintedAt);
    }
  }

  @override
  Future<void> setLastSyncedAt(
    String workspaceId,
    String accountId,
    DateTime at,
  ) async {
    lastSyncedCalls++;
  }

  @override
  Future<void> syncLinkedMeetingTitles(String workspaceId) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

// Helpers
GoogleCalendarEvent _gEvent(
  String id, {
  String status = 'confirmed',
  String summary = 'Standup',
}) => GoogleCalendarEvent.fromJson({
  'id': id,
  'status': status,
  'summary': summary,
  'start': {'dateTime': '2026-01-05T10:00:00Z'},
  'end': {'dateTime': '2026-01-05T10:30:00Z'},
});

CalendarAccount _account() => const CalendarAccount(
  id: 'acc-1',
  workspaceId: 'ws1',
  providerId: 'google',
  accountEmail: 'a@b.c',
);

void main() {
  late FakeGoogleCalendarApiClient api;
  late FakeCalendarRepository repository;
  late CalendarSyncService service;

  setUp(() {
    api = FakeGoogleCalendarApiClient();
    repository = FakeCalendarRepository();
    repository.accounts.add(_account());
    service = CalendarSyncService(
      apiClient: api,
      repository: repository,
      activeWorkspaceId: () => 'ws1',
    );
  });

  tearDown(() {
    service.dispose();
  });

  test('first sweep is a token-minting full sync', () async {
    api.fullResult = GoogleCalendarEventsSyncResult(
      events: [_gEvent('e1'), _gEvent('e2')],
      nextSyncToken: 'tok-1',
    );

    await service.refreshNow();

    expect(api.syncTokenCalls, [null], reason: 'no token yet → full sync');
    expect(repository.events.keys, containsAll(['e1', 'e2']));
    expect(repository.syncStates['acc-1|cal-1']?.token, 'tok-1');
    expect(repository.deleteMissingCalls, 1);
  });

  test('a held token drives an incremental (changes-only) sweep', () async {
    api.fullResult = GoogleCalendarEventsSyncResult(
      events: [_gEvent('e1')],
      nextSyncToken: 'tok-1',
    );
    await service.refreshNow();

    api.incrementalResult = GoogleCalendarEventsSyncResult(
      events: [
        _gEvent('e2', summary: 'New meeting'),
        _gEvent('e1', status: 'cancelled'),
      ],
      nextSyncToken: 'tok-2',
    );
    await service.refreshNow();

    expect(api.syncTokenCalls, [null, 'tok-1']);
    expect(repository.events.keys, [
      'e2',
    ], reason: 'e1 was cancelled → deleted; e2 upserted');
    expect(repository.deletedByExternalIds.single, {'e1'});
    expect(repository.syncStates['acc-1|cal-1']?.token, 'tok-2');
    expect(
      repository.deleteMissingCalls,
      1,
      reason: 'incremental sweeps never window-reconcile',
    );
  });

  test(
    'a failed calendar list fails the pass instead of syncing an alias',
    () async {
      api
        ..failCalendarList = true
        ..fullResult = GoogleCalendarEventsSyncResult(
          events: [_gEvent('e1')],
          nextSyncToken: 'tok-1',
        );

      await service.refreshNow();

      expect(api.syncTokenCalls, isEmpty, reason: 'no calendar was fetched');
      expect(repository.events, isEmpty);
      expect(repository.syncStates, isEmpty);
      expect(repository.lastSyncedCalls, 0);
    },
  );

  test('a 410 falls back to a token-minting full re-sync', () async {
    api.fullResult = GoogleCalendarEventsSyncResult(
      events: [_gEvent('e1')],
      nextSyncToken: 'tok-1',
    );
    await service.refreshNow();

    api.expireToken = true;
    api.fullResult = GoogleCalendarEventsSyncResult(
      events: [_gEvent('e3')],
      nextSyncToken: 'tok-3',
    );
    await service.refreshNow();

    expect(api.syncTokenCalls, [null, 'tok-1', null]);
    expect(repository.syncStates['acc-1|cal-1']?.token, 'tok-3');
    expect(repository.events.keys, ['e3']);
  });

  test(
    'a stale token (past the re-anchor threshold) forces a full sync',
    () async {
      repository.syncStates['acc-1|cal-1'] = (
        token: 'old-token',
        mintedAt: DateTime.now().subtract(const Duration(hours: 30)),
      );
      api.fullResult = GoogleCalendarEventsSyncResult(
        events: [_gEvent('e1')],
        nextSyncToken: 'tok-fresh',
      );

      await service.refreshNow();

      expect(api.syncTokenCalls, [
        null,
      ], reason: 'stale token → full re-anchor');
      expect(repository.syncStates['acc-1|cal-1']?.token, 'tok-fresh');
    },
  );

  group('on-demand ranges', () {
    // Outside the rolling window, so they take the on-demand path.
    final january = (from: DateTime.utc(2020), to: DateTime.utc(2020, 2));
    final march = (from: DateTime.utc(2020, 3), to: DateTime.utc(2020, 4));
    const mine = {'acc-1'};

    Future<void> load(
      String workspaceId,
      ({DateTime from, DateTime to}) range, {
      Set<String> accountIds = mine,
    }) => service.ensureRangeLoaded(
      workspaceId,
      accountIds: accountIds,
      from: range.from,
      to: range.to,
    );

    test(
      'a range in flight for one workspace still loads for another',
      () async {
        await Future.wait([load('ws1', january), load('ws2', january)]);

        expect(repository.upsertSourcesCalls, 2);
      },
    );

    test('a range one workspace loaded is not covered for another', () async {
      await Future.wait([load('ws1', january), load('ws2', march)]);
      final loaded = repository.upsertSourcesCalls;

      await load('ws2', january);

      expect(repository.upsertSourcesCalls, loaded + 1);
    });

    test('a range a workspace loaded is not fetched again', () async {
      await load('ws1', january);
      await load('ws2', march);
      final loaded = repository.upsertSourcesCalls;

      await load('ws1', january);

      expect(repository.upsertSourcesCalls, loaded);
    });

    test('only the accounts asked for are loaded', () async {
      repository.accounts.add(
        const CalendarAccount(
          id: 'acc-2',
          workspaceId: 'ws1',
          providerId: 'google',
          accountEmail: 'other@b.c',
        ),
      );

      await load('ws1', january);
      expect(repository.upsertSourcesCalls, 1);

      // The other member's account was not covered by the first load.
      await load('ws1', january, accountIds: const {'acc-2'});
      expect(repository.upsertSourcesCalls, 2);

      await load('ws1', january, accountIds: const {});
      await load('ws1', january, accountIds: const {'acc-unknown'});
      expect(repository.upsertSourcesCalls, 2);
    });

    test('a range that failed to load is fetched on the next visit', () async {
      api.failCalendarList = true;
      await load('ws1', january);
      expect(repository.upsertSourcesCalls, 0);

      api.failCalendarList = false;
      await load('ws1', january);
      expect(repository.upsertSourcesCalls, 1);
    });
  });

  group('eviction outside the window', () {
    final january = (from: DateTime.utc(2020), to: DateTime.utc(2020, 2));
    late DateTime now;

    setUp(() {
      now = DateTime.utc(2026, 6);
      service = CalendarSyncService(
        apiClient: api,
        repository: repository,
        activeWorkspaceId: () => 'ws1',
        clock: () => now,
      );
    });

    Future<void> loadJanuary() => service.ensureRangeLoaded(
      'ws1',
      accountIds: const {'acc-1'},
      from: january.from,
      to: january.to,
    );

    test('a sync drops what lies more than 90 days either side of now, once '
        'a day', () async {
      await service.refreshNow();
      expect(repository.evictions, hasLength(1));
      expect(
        repository.evictions.single.from,
        now.subtract(const Duration(days: 90)),
      );
      expect(
        repository.evictions.single.to,
        now.add(const Duration(days: 90)),
      );
      expect(repository.evictions.single.keep, isEmpty);

      now = now.add(const Duration(hours: 23));
      await service.refreshNow();
      expect(repository.evictions, hasLength(1));

      now = now.add(const Duration(hours: 1));
      await service.refreshNow();
      expect(repository.evictions, hasLength(2));
    });

    test('a month opened a moment ago survives the pass', () async {
      await loadJanuary();
      await service.refreshNow();

      expect(repository.evictions.single.keep, [
        (accountId: 'acc-1', from: january.from, to: january.to),
      ]);
    });

    test('a month opened long ago is evicted and fetched again on the next '
        'visit', () async {
      await loadJanuary();
      now = now.add(const Duration(hours: 2));
      await service.refreshNow();
      expect(repository.evictions.single.keep, isEmpty);

      final loaded = repository.upsertSourcesCalls;
      await loadJanuary();
      expect(repository.upsertSourcesCalls, loaded + 1);
    });

    test('a month is fetched again once it is no longer fresh, eviction or '
        'not', () async {
      await loadJanuary();
      final loaded = repository.upsertSourcesCalls;

      now = now.add(const Duration(minutes: 59));
      await loadJanuary();
      expect(repository.upsertSourcesCalls, loaded);

      now = now.add(const Duration(minutes: 1));
      await loadJanuary();
      expect(repository.upsertSourcesCalls, loaded + 1);
    });

    test('a workspace with no connected account is left alone', () async {
      repository.accounts.clear();
      await service.refreshNow();
      expect(repository.evictions, isEmpty);
    });
  });
}
