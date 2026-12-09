import 'package:cc_domain/features/calendar/domain/entities/calendar_event.dart';
import 'package:cc_domain/features/calendar/domain/repositories/calendar_repository.dart';

/// In-memory fake [CalendarRepository] that records calls, for service tests.
class FakeCalendarRepository implements CalendarRepository {
  /// The connected accounts (empty = not connected).
  List<CalendarAccount> accounts = [];

  /// Convenience setter for tests with a single account.
  set account(CalendarAccount? value) =>
      accounts = value == null ? [] : [value];

  /// Events captured by [upsertEvents].
  final List<CalendarEvent> upsertedEvents = [];

  /// `setLastSyncedAt` calls.
  final List<({String workspaceId, String accountId, DateTime at})> lastSynced =
      [];

  /// Events returned by [getUpcomingEventsNeedingAlert].
  List<CalendarEvent> upcoming = [];

  /// `markAlerted` calls.
  final List<({String workspaceId, String eventId, DateTime at})> alerted = [];

  /// `linkMeetingToEvent` calls.
  final List<({String workspaceId, String meetingId, String calendarEventId})>
  links = [];

  /// Event returned by [getEventForMeeting].
  CalendarEvent? eventForMeeting;

  @override
  Future<List<CalendarAccount>> getAccounts(String workspaceId) async =>
      accounts;

  @override
  Stream<List<CalendarAccount>> watchAccounts(String workspaceId) =>
      Stream.value(accounts);

  /// Sources persisted by [upsertSources] (keyed by `accountId`), mirrored so
  /// [watchSources] returns the latest set.
  final Map<String, List<CalendarSource>> _sourcesByAccount = {};

  /// `upsertSources` calls, in order.
  final List<
    ({String workspaceId, String accountId, List<CalendarSource> sources})
  >
  upsertedSources = [];

  @override
  Stream<List<CalendarSource>> watchSources(
    String workspaceId,
    String accountId,
  ) => Stream.value(_sourcesByAccount[accountId] ?? const <CalendarSource>[]);

  @override
  Future<void> upsertSources({
    required String workspaceId,
    required String accountId,
    required List<CalendarSource> sources,
  }) async {
    _sourcesByAccount[accountId] = sources;
    upsertedSources.add((
      workspaceId: workspaceId,
      accountId: accountId,
      sources: sources,
    ));
  }

  @override
  Future<void> upsertAccount(CalendarAccount account) async {
    accounts = [
      for (final a in accounts)
        if (a.accountEmail != account.accountEmail) a,
      account,
    ];
  }

  @override
  Future<void> setLastSyncedAt(
    String workspaceId,
    String accountId,
    DateTime at,
  ) async {
    lastSynced.add((workspaceId: workspaceId, accountId: accountId, at: at));
    // Mirror the DAO: a successful sync stamps lastSyncedAt and clears any
    // "needs reauth" flag. (copyWith can't null a field, so rebuild it.)
    accounts = [
      for (final a in accounts)
        if (a.id == accountId && a.workspaceId == workspaceId)
          CalendarAccount(
            id: a.id,
            workspaceId: a.workspaceId,
            providerId: a.providerId,
            accountEmail: a.accountEmail,
            displayName: a.displayName,
            lastSyncedAt: at,
          )
        else
          a,
    ];
  }

  /// `markNeedsReauth` calls, in order.
  final List<({String workspaceId, String accountId, DateTime at})>
  markedNeedsReauth = [];

  @override
  Future<bool> markNeedsReauth(
    String workspaceId,
    String accountId,
    DateTime at,
  ) async {
    markedNeedsReauth.add((
      workspaceId: workspaceId,
      accountId: accountId,
      at: at,
    ));
    final idx = accounts.indexWhere(
      (a) => a.id == accountId && a.workspaceId == workspaceId,
    );
    if (idx < 0 || accounts[idx].authExpiredAt != null) {
      return false; // absent or already flagged → no transition
    }
    accounts = [
      for (final a in accounts)
        if (a.id == accountId && a.workspaceId == workspaceId)
          a.copyWith(authExpiredAt: at)
        else
          a,
    ];
    return true;
  }

  @override
  Future<void> deleteAccount(String workspaceId, String id) async {
    accounts = [
      for (final a in accounts)
        if (a.id != id) a,
    ];
  }

  @override
  Future<void> upsertEvents(List<CalendarEvent> events) async {
    upsertedEvents.addAll(events);
  }

  @override
  Stream<List<CalendarEvent>> watchEventsInRange(
    String workspaceId,
    DateTime from,
    DateTime to,
  ) => Stream.value(upsertedEvents);

  @override
  Stream<CalendarEvent?> watchEventById(String workspaceId, String eventId) =>
      Stream.value(upsertedEvents.where((e) => e.id == eventId).firstOrNull);

  @override
  Future<int> deleteEventsOutside({
    required String workspaceId,
    required DateTime from,
    required DateTime to,
    required List<({String accountId, DateTime from, DateTime to})> keep,
  }) async => 0;

  /// `deleteEventsMissingFrom` reconciliation calls, in order.
  final List<
    ({
      String workspaceId,
      String accountId,
      String calendarId,
      DateTime from,
      DateTime to,
      Set<String> keepExternalIds,
    })
  >
  reconciled = [];

  @override
  Future<void> deleteEventsMissingFrom({
    required String workspaceId,
    required String accountId,
    required String calendarId,
    required DateTime from,
    required DateTime to,
    required Set<String> keepExternalIds,
  }) async {
    reconciled.add((
      workspaceId: workspaceId,
      accountId: accountId,
      calendarId: calendarId,
      from: from,
      to: to,
      keepExternalIds: keepExternalIds,
    ));
  }

  /// `deleteEventsByExternalIds` calls (the incremental-sync deletion path).
  final List<
    ({
      String workspaceId,
      String accountId,
      String calendarId,
      Set<String> externalIds,
    })
  >
  deletedByExternalIds = [];

  @override
  Future<void> deleteEventsByExternalIds({
    required String workspaceId,
    required String accountId,
    required String calendarId,
    required Set<String> externalIds,
  }) async {
    deletedByExternalIds.add((
      workspaceId: workspaceId,
      accountId: accountId,
      calendarId: calendarId,
      externalIds: externalIds,
    ));
    upsertedEvents.removeWhere(
      (e) =>
          e.accountId == accountId &&
          e.calendarId == calendarId &&
          externalIds.contains(e.externalEventId),
    );
  }

  /// Sync-token state keyed by `accountId|calendarId`.
  final Map<String, ({String token, DateTime? mintedAt})> syncStates = {};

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
  Future<List<CalendarEvent>> getUpcomingEventsNeedingAlert(
    String workspaceId,
    DateTime windowStart,
    DateTime windowEnd,
  ) async => upcoming;

  @override
  Future<void> markAlerted(
    String workspaceId,
    String eventId,
    DateTime at,
  ) async {
    alerted.add((workspaceId: workspaceId, eventId: eventId, at: at));
    upcoming = upcoming.where((e) => e.id != eventId).toList();
  }

  @override
  Future<void> linkMeetingToEvent({
    required String workspaceId,
    required String meetingId,
    required String calendarEventId,
  }) async {
    links.add((
      workspaceId: workspaceId,
      meetingId: meetingId,
      calendarEventId: calendarEventId,
    ));
  }

  /// `unlinkMeeting` calls, in order.
  final List<({String workspaceId, String meetingId})> unlinks = [];

  @override
  Future<void> unlinkMeeting(String workspaceId, String meetingId) async {
    unlinks.add((workspaceId: workspaceId, meetingId: meetingId));
    links.removeWhere(
      (l) => l.workspaceId == workspaceId && l.meetingId == meetingId,
    );
  }

  /// Workspaces passed to [syncLinkedMeetingTitles], in order.
  final List<String> titleSyncs = [];

  @override
  Future<void> syncLinkedMeetingTitles(String workspaceId) async {
    titleSyncs.add(workspaceId);
  }

  @override
  Future<CalendarEvent?> getEventForMeeting(
    String workspaceId,
    String meetingId,
  ) async => eventForMeeting;

  /// Meeting id returned by [getMeetingIdForEvent].
  String? meetingIdForEvent;

  @override
  Future<String?> getMeetingIdForEvent(
    String workspaceId,
    String calendarEventId,
  ) async => meetingIdForEvent;
}
