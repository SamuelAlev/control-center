import 'package:cc_domain/features/calendar/domain/entities/calendar_event.dart';

/// Persistence port for the calendar feature. Every method is workspace-scoped
/// (the workspace clause, not id uniqueness, is the isolation boundary).
abstract class CalendarRepository {
  /// The connected accounts for [workspaceId] (empty when none).
  Future<List<CalendarAccount>> getAccounts(String workspaceId);

  /// Watches the connected accounts for [workspaceId].
  Stream<List<CalendarAccount>> watchAccounts(String workspaceId);

  /// Watches the synced calendar sources for one account in [workspaceId]
  /// (the calendars the user owns/subscribed-to on [accountId] — primary
  /// first). Persisted host-side by the sync sweep; thin clients read this
  /// watch instead of calling the provider directly (they hold no OAuth
  /// tokens). Scoped to `(workspaceId, accountId)`.
  Stream<List<CalendarSource>> watchSources(
    String workspaceId,
    String accountId,
  );

  /// Replaces the synced calendar sources for `(workspaceId, accountId)` with
  /// [sources] (deleting any the provider no longer lists). Host-side only —
  /// runs during the sync sweep, never reached from a thin client.
  Future<void> upsertSources({
    required String workspaceId,
    required String accountId,
    required List<CalendarSource> sources,
  });

  /// Inserts or updates a connected account (idempotent per
  /// `(workspaceId, accountEmail)`).
  Future<void> upsertAccount(CalendarAccount account);

  /// Records the last-synced timestamp for an account (and clears any
  /// "needs reauth" flag — a successful sync proves the tokens are healthy).
  Future<void> setLastSyncedAt(
    String workspaceId,
    String accountId,
    DateTime at,
  );

  /// Flags an account as needing the user to reconnect (its OAuth refresh token
  /// is dead). Returns `true` only on the null→set transition so the caller can
  /// notify exactly once per disconnection episode; `false` if absent or
  /// already flagged. Cleared by [setLastSyncedAt] / [upsertAccount].
  Future<bool> markNeedsReauth(
    String workspaceId,
    String accountId,
    DateTime at,
  );

  /// Deletes the workspace's account (cascades to its events).
  Future<void> deleteAccount(String workspaceId, String id);

  /// Inserts or updates events (idempotent on the provider event id).
  Future<void> upsertEvents(List<CalendarEvent> events);

  /// Watches events overlapping `[from, to)` in [workspaceId].
  Stream<List<CalendarEvent>> watchEventsInRange(
    String workspaceId,
    DateTime from,
    DateTime to,
  );

  /// Watches a single event by id, scoped to [workspaceId] (null when absent),
  /// with no time window — so the detail panel can resolve a past event that
  /// falls outside the currently-synced range.
  Stream<CalendarEvent?> watchEventById(String workspaceId, String eventId);

  /// Reconciles deletions for one calendar+window: removes locally-stored
  /// events in [calendarId] (on [accountId] in [workspaceId]) overlapping
  /// `[from, to)` whose provider id is not in [keepExternalIds]. Lets a sync
  /// drop events the provider no longer returns (deleted/moved on the server).
  Future<void> deleteEventsMissingFrom({
    required String workspaceId,
    required String accountId,
    required String calendarId,
    required DateTime from,
    required DateTime to,
    required Set<String> keepExternalIds,
  });

  /// Removes [workspaceId]'s events that lie wholly outside `[from, to)`:
  /// only the window the sync keeps current is stored, and anything else is
  /// fetched again when somebody opens it. Two kinds of event stay: one
  /// inside a [keep] range of its account (a month opened on demand a moment
  /// ago), and one a recorded meeting is linked to, whose link would go with
  /// it. Returns the number removed. Host-side only.
  Future<int> deleteEventsOutside({
    required String workspaceId,
    required DateTime from,
    required DateTime to,
    required List<({String accountId, DateTime from, DateTime to})> keep,
  });

  /// Removes the events whose provider ids are in [externalIds] from one
  /// calendar — the incremental-sync deletion path (the provider reports
  /// removals as cancelled instances, so there is no window to reconcile).
  /// Host-side only.
  Future<void> deleteEventsByExternalIds({
    required String workspaceId,
    required String accountId,
    required String calendarId,
    required Set<String> externalIds,
  });

  /// The stored incremental-sync token for one calendar, or null when no
  /// token is held (the next sync must be a full one). Host-side only.
  Future<({String token, DateTime? mintedAt})?> getSyncState(
    String workspaceId,
    String accountId,
    String calendarId,
  );

  /// Stores (non-null [token]) or clears (null [token]) one calendar's
  /// incremental-sync token, with the full-sync stamp that minted it.
  /// Host-side only.
  Future<void> setSyncState(
    String workspaceId,
    String accountId,
    String calendarId, {
    required String? token,
    required DateTime? mintedAt,
  });

  /// Timed, not-yet-alerted events whose start falls in
  /// `[windowStart, windowEnd]`.
  Future<List<CalendarEvent>> getUpcomingEventsNeedingAlert(
    String workspaceId,
    DateTime windowStart,
    DateTime windowEnd,
  );

  /// Marks an event's "starting soon" alert as fired.
  Future<void> markAlerted(String workspaceId, String eventId, DateTime at);

  /// Links a recorded meeting to its source event (1:1 per meeting).
  Future<void> linkMeetingToEvent({
    required String workspaceId,
    required String meetingId,
    required String calendarEventId,
  });

  /// Removes a meeting's calendar link, scoped to [workspaceId] (no-op when the
  /// meeting isn't linked). The meeting and event themselves are untouched.
  Future<void> unlinkMeeting(String workspaceId, String meetingId);

  /// Propagates linked events' titles onto their meetings within [workspaceId],
  /// for every meeting whose title is NOT user-customized. The "keep in sync"
  /// half of calendar↔meeting linking; runs after each calendar sync.
  Future<void> syncLinkedMeetingTitles(String workspaceId);

  /// The event a meeting was recorded for, scoped to [workspaceId].
  Future<CalendarEvent?> getEventForMeeting(
    String workspaceId,
    String meetingId,
  );

  /// The id of the meeting recorded for an event, if any, scoped to
  /// [workspaceId].
  Future<String?> getMeetingIdForEvent(
    String workspaceId,
    String calendarEventId,
  );
}
