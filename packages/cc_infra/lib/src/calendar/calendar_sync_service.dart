import 'dart:async';

import 'package:cc_domain/features/calendar/domain/entities/calendar_event.dart';
import 'package:cc_domain/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/network/google_calendar_api_client.dart';
import 'package:cc_infra/src/network/models/google_calendar_event.dart';
import 'package:uuid/uuid.dart';

/// A date range fetched on demand.
typedef _Range = ({DateTime start, DateTime end, DateTime fetchedAt});

/// Periodically syncs the active workspace's connected Google Calendar into
/// the local store.
///
/// A [Timer.periodic] plus an immediate run on
/// start. A no-op when there is no active workspace or no connected account.
///
/// The rolling-window sweep is **incremental**: the first pass per calendar
/// does a full window fetch and captures Google's `nextSyncToken`; subsequent
/// passes present the token and receive only the changed/cancelled instances
/// since — which is what makes the short [_interval] affordable (an unchanged
/// calendar costs one near-empty response instead of a 150-day re-fetch).
/// Because the token freezes the original request's window, a full re-sync
/// re-anchors it every [_reAnchorAfter] (and whenever Google answers 410).
class CalendarSyncService {
  /// Creates a [CalendarSyncService].
  CalendarSyncService({
    required this._apiClient,
    required this._repository,
    required this._activeWorkspaceId,
    this._interval = const Duration(minutes: 2),
    this._lookBack = const Duration(days: 90),
    this._lookAhead = const Duration(days: 90),
    this._reAnchorAfter = const Duration(hours: 24),
    this._rangeFreshFor = const Duration(hours: 1),
    this._evictEvery = const Duration(hours: 24),
    DateTime Function() clock = DateTime.now,
    Uuid? uuid,
  }) : _clock = clock,
       _uuid = uuid ?? const Uuid();

  final GoogleCalendarApiClient _apiClient;
  final CalendarRepository _repository;
  final String? Function() _activeWorkspaceId;
  final Duration _interval;

  /// How long a calendar's sync token is trusted before the window is
  /// re-anchored with a fresh full sync.
  final Duration _reAnchorAfter;

  /// How far into the past to fetch events. Without this the Google API's
  /// `timeMin` would exclude every event whose end is before "now" — so
  /// already-finished meetings (including earlier-today ones) would never be
  /// stored and could not be shown in the week/month/day views.
  final Duration _lookBack;
  final Duration _lookAhead;

  /// How long a range fetched on demand stands in for a new fetch. The
  /// rolling sync never visits it, so this is also how stale a month outside
  /// the window can be while someone keeps looking at it.
  final Duration _rangeFreshFor;

  /// How often a workspace's events outside the window are evicted.
  final Duration _evictEvery;
  final DateTime Function() _clock;
  final Uuid _uuid;

  Timer? _timer;

  /// The ranges fetched on demand, by workspace and account, each with when
  /// its fetch started. A range is entered before its fetch, so a second
  /// request for it does not fetch again and an eviction pass running beside
  /// it keeps its rows; a failed fetch takes it out again. The service
  /// instance outlives a workspace switch, and one account's range says
  /// nothing about another's.
  final Map<String, Map<String, List<_Range>>> _covered = {};

  /// When each workspace's events outside the window were last evicted.
  final Map<String, DateTime> _evictedAt = {};

  /// Starts the periodic sync (runs an immediate sync too).
  void start() {
    if (_timer != null) {
      return;
    }
    _timer = Timer.periodic(_interval, (_) => unawaited(_sync()));
    unawaited(_sync());
  }

  /// Stops the periodic sync.
  void stop() {
    _timer?.cancel();
    _timer = null;
  }

  /// Whether the sync loop is running.
  bool get isRunning => _timer != null;

  /// Triggers an immediate sync (used after connecting + for manual refresh).
  Future<void> refreshNow() => _sync();

  /// Ensures the events of [accountIds] in `[from, to]` are stored for
  /// [workspaceId], fetching them on demand: only the rolling window is kept
  /// (see [_evictOutsideWindow]), so a month outside it is loaded when
  /// somebody opens it, for the accounts that person can see.
  ///
  /// No-op when the range is inside the rolling window (the periodic sync
  /// covers it). An account whose range was fetched within [_rangeFreshFor]
  /// is not fetched again. One account failing does not stop the others.
  Future<void> ensureRangeLoaded(
    String workspaceId, {
    required Set<String> accountIds,
    required DateTime from,
    required DateTime to,
  }) async {
    if (accountIds.isEmpty || _isWithinRollingWindow(from, to)) {
      return;
    }
    final accounts = await _repository.getAccounts(workspaceId);
    for (final account in accounts) {
      if (!accountIds.contains(account.id) ||
          _isCovered(workspaceId, account.id, from, to)) {
        continue;
      }
      final range = (start: from, end: to, fetchedAt: _clock());
      final ranges = _covered
          .putIfAbsent(workspaceId, () => {})
          .putIfAbsent(account.id, () => [])
        ..add(range);
      try {
        // On-demand range loads use the plain windowed fetch: the range lies
        // outside the rolling window, so it must not disturb the per-calendar
        // sync tokens (which encode the rolling window).
        await _fetchAndUpsert(
          workspaceId,
          account.id,
          from,
          to,
          incremental: false,
        );
      } on Object catch (e) {
        ranges.remove(range);
        CcInfraLog.warning(
          'calendar_sync: Range load failed for ${account.id}: $e',
        );
      }
    }
  }

  Future<void> _sync() async {
    final workspaceId = _activeWorkspaceId();
    if (workspaceId == null) {
      return;
    }
    final accounts = await _repository.getAccounts(workspaceId);
    if (accounts.isEmpty) {
      return; // not connected
    }
    final now = _clock();
    for (final account in accounts) {
      try {
        await _fetchAndUpsert(
          workspaceId,
          account.id,
          now.subtract(_lookBack),
          now.add(_lookAhead),
          incremental: true,
        );
        await _repository.setLastSyncedAt(workspaceId, account.id, now);
      } on Object catch (e) {
        // One account failing (e.g. revoked token) must not block the others.
        CcInfraLog.warning('calendar_sync: Sync failed for ${account.id}: $e');
      }
    }
    await _evictOutsideWindow(workspaceId, now);
  }

  /// Removes [workspaceId]'s stored events outside the rolling window, once
  /// per [_evictEvery]: the table holds the window plus whatever was opened
  /// on demand in the last [_rangeFreshFor], not every month anyone ever
  /// looked at. A range that lost its rows is forgotten with them, so the
  /// next visit fetches it again.
  Future<void> _evictOutsideWindow(String workspaceId, DateTime now) async {
    final last = _evictedAt[workspaceId];
    if (last != null && now.difference(last) < _evictEvery) {
      return;
    }
    final byAccount = _covered[workspaceId] ?? const {};
    for (final ranges in byAccount.values) {
      ranges.removeWhere((r) => now.difference(r.fetchedAt) >= _rangeFreshFor);
    }
    try {
      await _repository.deleteEventsOutside(
        workspaceId: workspaceId,
        from: now.subtract(_lookBack),
        to: now.add(_lookAhead),
        keep: [
          for (final MapEntry(key: accountId, value: ranges)
              in byAccount.entries)
            for (final r in ranges)
              (accountId: accountId, from: r.start, to: r.end),
        ],
      );
      _evictedAt[workspaceId] = now;
    } on Object catch (e) {
      CcInfraLog.warning(
        'calendar_sync: Eviction failed for $workspaceId: $e',
      );
    }
  }

  /// Fetches `[from, to]` from the provider and upserts the result. Throws
  /// on API/store failure (callers
  /// decide how to log). With [incremental] the per-calendar sync tokens drive
  /// a changes-only fetch (full fetch only to mint/re-anchor a token); without
  /// it every calendar re-fetches the window (the on-demand range path).
  Future<void> _fetchAndUpsert(
    String workspaceId,
    String accountId,
    DateTime from,
    DateTime to, {
    required bool incremental,
  }) async {
    final now = _clock();

    // Sync every calendar the user has (not just `primary`) so secondary
    // calendars — Family, Sports, holidays… — show up and can be toggled.
    // `freeBusyReader` calendars expose no event details, so skip them.
    //
    // A failed calendar list fails the pass. Falling back to the `primary`
    // alias stored every event under a calendar id no later pass visits, so
    // neither a cancellation nor the window reconcile could ever remove them.
    final calendars = await _apiClient.listCalendars(accountId: accountId);
    // Persist the full per-account calendar list (the sidebar's source list).
    // The host owns the OAuth tokens, so thin clients read this via
    // `calendar.watchSources` instead of calling the provider directly.
    await _repository.upsertSources(
      workspaceId: workspaceId,
      accountId: accountId,
      sources: calendars
          .map(
            (c) => CalendarSource(
              workspaceId: workspaceId,
              accountId: accountId,
              id: c.id,
              summary: c.summary,
              backgroundColor: c.backgroundColor,
              primary: c.primary,
              writable: c.accessRole == 'owner' || c.accessRole == 'writer',
            ),
          )
          .toList(growable: false),
    );
    final calendarIds = [
      for (final c in calendars)
        if (c.accessRole != 'freeBusyReader') c.id,
    ];

    for (final calendarId in calendarIds) {
      if (incremental) {
        await _syncCalendarIncremental(
          workspaceId,
          accountId,
          calendarId,
          from,
          to,
          now,
        );
      } else {
        await _fetchWindow(workspaceId, accountId, calendarId, from, to, now);
      }
    }
    // Keep linked meetings' titles in sync with their event (unless the user
    // renamed the meeting). Cheap, idempotent and scoped to this workspace.
    await _repository.syncLinkedMeetingTitles(workspaceId);
  }

  /// The plain windowed fetch + deletion reconcile (the pre-incremental
  /// behavior): used by on-demand range loads, which target windows outside
  /// the rolling one.
  Future<void> _fetchWindow(
    String workspaceId,
    String accountId,
    String calendarId,
    DateTime from,
    DateTime to,
    DateTime now,
  ) async {
    final dtos = await _apiClient.listEvents(
      accountId: accountId,
      calendarId: calendarId,
      timeMin: from,
      timeMax: to,
    );
    final events = dtos
        .where((dto) => !_isCancelled(dto))
        .map((dto) => _toDomain(dto, workspaceId, accountId, now, calendarId))
        .toList(growable: false);
    await _repository.upsertEvents(events);
    // Reconcile deletions: the provider returns only live events for the
    // window, so anything we still hold for this calendar+window that the
    // fetch didn't return was deleted (or moved out of range) on the server.
    // Scoped to this calendar + window so we never drop events another
    // calendar owns or events outside the fetched range.
    await _repository.deleteEventsMissingFrom(
      workspaceId: workspaceId,
      accountId: accountId,
      calendarId: calendarId,
      from: from,
      to: to,
      keepExternalIds: {for (final e in events) e.externalEventId},
    );
  }

  /// Token-driven sweep of one calendar: incremental (changes-only) when a
  /// fresh-enough token is held; a token-minting full window sync otherwise
  /// (first pass, [_reAnchorAfter] expiry, or a 410 from Google).
  Future<void> _syncCalendarIncremental(
    String workspaceId,
    String accountId,
    String calendarId,
    DateTime from,
    DateTime to,
    DateTime now,
  ) async {
    final state = await _repository.getSyncState(
      workspaceId,
      accountId,
      calendarId,
    );
    final mintedAt = state?.mintedAt;
    final tokenFresh =
        state != null &&
        mintedAt != null &&
        now.difference(mintedAt) < _reAnchorAfter;

    if (tokenFresh) {
      try {
        final result = await _apiClient.listEventsSync(
          accountId: accountId,
          calendarId: calendarId,
          syncToken: state.token,
        );
        final cancelled = <String>{
          for (final dto in result.events)
            if (_isCancelled(dto)) dto.id,
        };
        final live = result.events
            .where((dto) => !_isCancelled(dto))
            .map(
              (dto) => _toDomain(dto, workspaceId, accountId, now, calendarId),
            )
            .toList(growable: false);
        if (live.isNotEmpty) {
          await _repository.upsertEvents(live);
        }
        if (cancelled.isNotEmpty) {
          await _repository.deleteEventsByExternalIds(
            workspaceId: workspaceId,
            accountId: accountId,
            calendarId: calendarId,
            externalIds: cancelled,
          );
        }
        final nextToken = result.nextSyncToken;
        if (nextToken != null && nextToken != state.token) {
          // Keep the original mintedAt: the re-anchor clock runs from the
          // last FULL sync (the token still encodes that window).
          await _repository.setSyncState(
            workspaceId,
            accountId,
            calendarId,
            token: nextToken,
            mintedAt: mintedAt,
          );
        }
        return;
      } on CalendarSyncTokenExpired {
        CcInfraLog.info(
          'calendar_sync: sync token expired for $calendarId — full re-sync',
        );
        // Fall through to the token-minting full sync below.
      }
    }

    // Full window sync that mints a fresh token (no `orderBy`, so Google
    // returns `nextSyncToken` on the last page).
    final result = await _apiClient.listEventsSync(
      accountId: accountId,
      calendarId: calendarId,
      timeMin: from,
      timeMax: to,
    );
    final events = result.events
        .where((dto) => !_isCancelled(dto))
        .map((dto) => _toDomain(dto, workspaceId, accountId, now, calendarId))
        .toList(growable: false);
    await _repository.upsertEvents(events);
    await _repository.deleteEventsMissingFrom(
      workspaceId: workspaceId,
      accountId: accountId,
      calendarId: calendarId,
      from: from,
      to: to,
      keepExternalIds: {for (final e in events) e.externalEventId},
    );
    await _repository.setSyncState(
      workspaceId,
      accountId,
      calendarId,
      token: result.nextSyncToken,
      mintedAt: result.nextSyncToken == null ? null : now,
    );
  }

  static bool _isCancelled(GoogleCalendarEvent dto) =>
      dto.status == 'cancelled';

  bool _isWithinRollingWindow(DateTime from, DateTime to) {
    final now = _clock();
    return !from.isBefore(now.subtract(_lookBack)) &&
        !to.isAfter(now.add(_lookAhead));
  }

  bool _isCovered(
    String workspaceId,
    String accountId,
    DateTime from,
    DateTime to,
  ) {
    final now = _clock();
    for (final r in _covered[workspaceId]?[accountId] ?? const <_Range>[]) {
      if (now.difference(r.fetchedAt) < _rangeFreshFor &&
          !from.isBefore(r.start) &&
          !to.isAfter(r.end)) {
        return true;
      }
    }
    return false;
  }

  CalendarEvent _toDomain(
    GoogleCalendarEvent dto,
    String workspaceId,
    String accountId,
    DateTime now,
    String calendarId,
  ) => calendarEventFromGoogle(
    dto,
    id: _uuid.v4(),
    workspaceId: workspaceId,
    accountId: accountId,
    calendarId: calendarId,
    now: now,
  );

  /// Disposes the timer.
  void dispose() => stop();
}

/// Maps one Google event resource to a stored [CalendarEvent] with local id
/// [id]. Shared by the sync and by writes that store what Google returned
/// (a freshly created event shows before the next sync).
CalendarEvent calendarEventFromGoogle(
  GoogleCalendarEvent dto, {
  required String id,
  required String workspaceId,
  required String accountId,
  required String calendarId,
  required DateTime now,
}) {
  final start = dto.start.resolved;
  var end = dto.end.resolved;
  if (end.isBefore(start)) {
    end = start;
  }
  return CalendarEvent(
    id: id,
    workspaceId: workspaceId,
    accountId: accountId,
    externalEventId: dto.id,
    calendarId: calendarId,
    title: dto.summary,
    description: dto.description,
    location: dto.location,
    startTime: start,
    endTime: end,
    isAllDay: dto.isAllDay,
    attendees: _resolveAttendees(dto),
    meetingUrl: dto.meetUrl,
    status: CalendarEventStatus.fromStorage(dto.status),
    recurringEventId: dto.recurringEventId,
    updatedAt: dto.updated ?? now,
  );
}

/// Maps the DTO's attendees to domain attendees, backfilling any missing
/// per-attendee display name from the top-level organizer/creator objects —
/// Google often provides the real name only there, while invitee entries
/// carry just an email.
List<CalendarAttendee> _resolveAttendees(GoogleCalendarEvent dto) {
  final nameByEmail = <String, String>{};
  for (final p in [dto.organizer, dto.creator]) {
    final name = p?.displayName?.trim();
    if (p != null && p.email.isNotEmpty && name != null && name.isNotEmpty) {
      nameByEmail.putIfAbsent(p.email.toLowerCase(), () => name);
    }
  }
  return dto.attendees
      .map((a) {
        final existing = a.displayName?.trim();
        final resolved = (existing != null && existing.isNotEmpty)
            ? existing
            : nameByEmail[a.email.toLowerCase()];
        return CalendarAttendee(
          email: a.email,
          displayName: resolved,
          responseStatus: a.responseStatus,
          self: a.self,
          organizer: a.organizer,
        );
      })
      .toList(growable: false);
}
