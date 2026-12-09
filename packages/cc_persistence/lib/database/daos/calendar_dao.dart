import 'package:cc_persistence/database/tables/calendar_accounts.dart';
import 'package:cc_persistence/database/tables/calendar_events.dart';
import 'package:cc_persistence/database/tables/calendar_sources.dart';
import 'package:cc_persistence/database/tables/meeting_calendar_links.dart';
import 'package:cc_persistence/database/tables/rebac_tuples_table.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

part 'calendar_dao.g.dart';

@DriftAccessor(
  tables: [
    CalendarAccountsTable,
    CalendarEventsTable,
    CalendarSourcesTable,
    MeetingCalendarLinksTable,
    RebacTuplesTable,
  ],
)
/// Data access for the calendar feature: connected accounts, synced events,
/// and meeting↔event links.
///
/// Every query is scoped to a `workspaceId`. The Google account is
/// per-workspace, so there is deliberately NO cross-workspace sweep here — the
/// workspace clause, not id uniqueness, is the isolation boundary.
class CalendarDao extends DatabaseAccessor<WorkspaceDatabase>
    with _$CalendarDaoMixin {
  /// Creates a [CalendarDao].
  CalendarDao(super.attachedDatabase);

  // ── Accounts ──

  /// The connected accounts for [workspaceId] (oldest first), empty when none.
  Future<List<CalendarAccountsTableData>> getAccounts(String workspaceId) =>
      (select(calendarAccountsTable)
            ..where((t) => t.workspaceId.equals(workspaceId))
            ..orderBy([(t) => OrderingTerm.asc(t.accountEmail)]))
          .get();

  /// Watches the connected accounts for [workspaceId].
  Stream<List<CalendarAccountsTableData>> watchAccounts(String workspaceId) =>
      (select(calendarAccountsTable)
            ..where((t) => t.workspaceId.equals(workspaceId))
            ..orderBy([(t) => OrderingTerm.asc(t.accountEmail)]))
          .watch();

  /// Inserts or updates an account, reusing the existing row id when one
  /// already exists for `(userId, accountEmail)` — so a member can hold
  /// several Google accounts and reconnecting one updates it in place.
  ///
  /// One `INSERT … ON CONFLICT` on that unique key: two concurrent connects
  /// of the same account cannot both insert.
  Future<void> upsertAccount(CalendarAccountsTableCompanion account) =>
      into(calendarAccountsTable).insert(
        account,
        onConflict: DoUpdate(
          (_) => account.copyWith(id: const Value.absent()),
          target: [
            calendarAccountsTable.userId,
            calendarAccountsTable.accountEmail,
          ],
        ),
      );

  /// Records the last-synced timestamp for an account and clears any
  /// [CalendarAccountsTable.authExpiredAt] flag — a successful sync proves the
  /// account's tokens are healthy again, so a stale "reconnect" banner is
  /// dismissed automatically.
  Future<void> setLastSyncedAt(
    String workspaceId,
    String accountId,
    DateTime at,
  ) =>
      (update(calendarAccountsTable)..where(
            (t) => t.id.equals(accountId) & t.workspaceId.equals(workspaceId),
          ))
          .write(
            CalendarAccountsTableCompanion(
              lastSyncedAt: Value(at),
              authExpiredAt: const Value(null),
            ),
          );

  /// Flags an account as needing the user to reconnect (its OAuth refresh token
  /// is dead). Workspace-scoped: a foreign-workspace id is simply not found.
  ///
  /// Returns `true` only on the genuine null→set transition, so the caller can
  /// notify the user exactly once per disconnection episode even though the
  /// failing refresh is retried every sync. Returns `false` when the account is
  /// absent or already flagged. The compare-and-set runs inside a transaction
  /// so concurrent refreshes can't both observe a null and both notify.
  Future<bool> markNeedsReauth(
    String workspaceId,
    String accountId,
    DateTime at,
  ) async {
    return transaction(() async {
      final row =
          await (select(calendarAccountsTable)..where(
                (t) =>
                    t.id.equals(accountId) & t.workspaceId.equals(workspaceId),
              ))
              .getSingleOrNull();
      if (row == null || row.authExpiredAt != null) {
        return false;
      }
      await (update(calendarAccountsTable)..where(
            (t) => t.id.equals(accountId) & t.workspaceId.equals(workspaceId),
          ))
          .write(CalendarAccountsTableCompanion(authExpiredAt: Value(at)));
      return true;
    });
  }

  /// Deletes an account (cascades to its events and ReBAC tuples), scoped to
  /// [workspaceId].
  Future<void> deleteAccount(String workspaceId, String id) =>
      transaction(() async {
        final deleted = await (delete(calendarAccountsTable)
              ..where((t) => t.id.equals(id) & t.workspaceId.equals(workspaceId)))
            .go();
        if (deleted > 0) {
          await (delete(rebacTuplesTable)..where(
                (t) =>
                    t.workspaceId.equals(workspaceId) &
                    t.objectType.equals('calendar_account') &
                    t.objectId.equals(id),
              ))
              .go();
        }
      });

  // ── Sources ──

  /// Watches the synced calendar sources for `(workspaceId, accountId)`
  /// (primary first, then alphabetical by summary). Scoped to both the
  /// workspace and the account so a foreign-workspace or foreign-account id
  /// simply yields nothing.
  Stream<List<CalendarSourcesTableData>> watchSources(
    String workspaceId,
    String accountId,
  ) =>
      (select(calendarSourcesTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.accountId.equals(accountId),
            )
            ..orderBy([
              (t) => OrderingTerm.desc(t.primary),
              (t) => OrderingTerm.asc(t.summary),
            ]))
          .watch();

  /// Replaces the synced calendar sources for `(workspaceId, accountId)` with
  /// [sources] (deleting any the provider no longer lists, with their events),
  /// atomically. The
  /// provider returns the full current calendar list on every sync, so a
  /// delete-then-insert replace-all is correct and idempotent.
  ///
  /// The per-calendar incremental-sync token columns are **carried over** from
  /// the deleted rows (matched by `calendarId`) — the sync sweep replaces the
  /// source list on every pass and losing the token there would silently
  /// downgrade every pass back to a full re-fetch.
  Future<void> replaceSources(
    String workspaceId,
    String accountId,
    List<CalendarSourcesTableCompanion> sources,
  ) async {
    await transaction(() async {
      final existing =
          await (select(calendarSourcesTable)..where(
                (t) =>
                    t.workspaceId.equals(workspaceId) &
                    t.accountId.equals(accountId),
              ))
              .get();
      final tokensByCalendarId = {
        for (final row in existing)
          if (row.syncToken != null)
            row.calendarId: (
              token: row.syncToken!,
              mintedAt: row.syncTokenMintedAt,
            ),
      };
      await (delete(calendarSourcesTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.accountId.equals(accountId),
          ))
          .go();
      // A calendar the provider no longer lists takes its events with it: no
      // later pass syncs that calendar id, so nothing else would ever reconcile
      // or delete them (an unsubscribed calendar, or rows a pass once stored
      // under an alias such as `primary`).
      final listed = {for (final s in sources) s.calendarId.value};
      await (delete(calendarEventsTable)..where(
            (t) =>
                t.workspaceId.equals(workspaceId) &
                t.accountId.equals(accountId) &
                t.calendarId.isNotIn(listed),
          ))
          .go();
      for (final source in sources) {
        final carried = tokensByCalendarId[source.calendarId.value];
        await into(calendarSourcesTable).insert(
          carried == null
              ? source
              : source.copyWith(
                  syncToken: Value(carried.token),
                  syncTokenMintedAt: Value(carried.mintedAt),
                ),
        );
      }
    });
  }

  /// The incremental-sync token state for one calendar, or null when absent.
  Future<({String token, DateTime? mintedAt})?> getSyncState(
    String workspaceId,
    String accountId,
    String calendarId,
  ) async {
    final row =
        await (select(calendarSourcesTable)..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.accountId.equals(accountId) &
                  t.calendarId.equals(calendarId),
            ))
            .getSingleOrNull();
    final token = row?.syncToken;
    if (row == null || token == null || token.isEmpty) {
      return null;
    }
    return (token: token, mintedAt: row.syncTokenMintedAt);
  }

  /// Stores (or, with a null [token], clears) one calendar's sync token.
  Future<void> setSyncState(
    String workspaceId,
    String accountId,
    String calendarId, {
    required String? token,
    required DateTime? mintedAt,
  }) async {
    await (update(calendarSourcesTable)..where(
          (t) =>
              t.workspaceId.equals(workspaceId) &
              t.accountId.equals(accountId) &
              t.calendarId.equals(calendarId),
        ))
        .write(
          CalendarSourcesTableCompanion(
            syncToken: Value(token),
            syncTokenMintedAt: Value(mintedAt),
          ),
        );
  }

  // ── Events ──

  /// Inserts or updates events, idempotent on `(accountId, externalEventId)`.
  ///
  /// Re-syncs update the existing row in place (reusing its id) and **preserve
  /// `alertedAt`** so a fired "starting soon" alert is never replayed. The
  /// incoming companions must therefore NOT set `id`-overriding or `alertedAt`.
  Future<void> upsertEvents(List<CalendarEventsTableCompanion> events) async {
    // One batched `INSERT … ON CONFLICT DO UPDATE` per event, not a SELECT
    // followed by an INSERT or UPDATE: a 500-event sync was 1,000 statements.
    // The conflict target is the existing
    // `uq_calendar_events_account_external` unique index, so SQLite resolves
    // "does this row exist?" from the index it would have used for the probe.
    //
    // `id` and `alertedAt` are excluded from the update set, which is what
    // preserves the original row id and stops a fired "starting soon" alert
    // from being replayed — the same guarantee the read-then-write gave.
    await batch((b) {
      for (final event in events) {
        b.insert(
          calendarEventsTable,
          event,
          onConflict: DoUpdate(
            (_) => event.copyWith(
              id: const Value.absent(),
              alertedAt: const Value.absent(),
            ),
            target: [
              calendarEventsTable.accountId,
              calendarEventsTable.externalEventId,
            ],
          ),
        );
      }
    });
  }

  /// Watches events overlapping `[from, to)` in [workspaceId], earliest first.
  Stream<List<CalendarEventsTableData>> watchEventsInRange(
    String workspaceId,
    DateTime from,
    DateTime to,
  ) =>
      (select(calendarEventsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.startTime.isSmallerThanValue(to) &
                  t.endTime.isBiggerThanValue(from),
            )
            ..orderBy([(t) => OrderingTerm.asc(t.startTime)]))
          .watch();

  /// Deletes the events whose provider ids are in [externalIds], scoped to one
  /// calendar. The incremental-sync path's deletion primitive: Google reports
  /// removals as `cancelled` instances, so there is no window to reconcile —
  /// just the explicitly named events.
  Future<int> deleteEventsByExternalIds({
    required String workspaceId,
    required String accountId,
    required String calendarId,
    required Set<String> externalIds,
  }) {
    if (externalIds.isEmpty) {
      return Future.value(0);
    }
    return (delete(calendarEventsTable)..where(
          (t) =>
              t.workspaceId.equals(workspaceId) &
              t.accountId.equals(accountId) &
              t.calendarId.equals(calendarId) &
              t.externalEventId.isIn(externalIds),
        ))
        .go();
  }

  /// Reconciles deletions for one calendar+window: deletes events in
  /// [calendarId] (on [accountId] in [workspaceId]) that overlap `[from, to)`
  /// but whose provider id is **not** in [keepExternalIds] — i.e. events the
  /// provider no longer returns for that window (deleted on the server, or moved
  /// out of range). Returns the number of rows removed.
  ///
  /// The overlap predicate mirrors [watchEventsInRange] (and Google's
  /// `timeMin`/`timeMax` semantics) and the calendar scope ensures an event one
  /// calendar owns is never removed because a *different* calendar's fetch
  /// omitted it. An empty [keepExternalIds] clears the whole calendar+window.
  Future<int> deleteEventsMissingFrom({
    required String workspaceId,
    required String accountId,
    required String calendarId,
    required DateTime from,
    required DateTime to,
    required Set<String> keepExternalIds,
  }) {
    return (delete(calendarEventsTable)..where((t) {
          var predicate =
              t.workspaceId.equals(workspaceId) &
              t.accountId.equals(accountId) &
              t.calendarId.equals(calendarId) &
              t.startTime.isSmallerThanValue(to) &
              t.endTime.isBiggerThanValue(from);
          if (keepExternalIds.isNotEmpty) {
            predicate =
                predicate & t.externalEventId.isNotIn(keepExternalIds.toList());
          }
          return predicate;
        }))
        .go();
  }

  /// Deletes [workspaceId]'s events that lie wholly outside `[from, to)`, the
  /// complement of [watchEventsInRange]'s overlap. An event inside a [keep]
  /// range of its account stays, and so does one a meeting is linked to: the
  /// link cascades with its event, and the meeting would lose it. Returns the
  /// number of rows removed.
  Future<int> deleteEventsOutside({
    required String workspaceId,
    required DateTime from,
    required DateTime to,
    required List<({String accountId, DateTime from, DateTime to})> keep,
  }) {
    final linked = selectOnly(meetingCalendarLinksTable)
      ..addColumns([meetingCalendarLinksTable.calendarEventId]);
    return (delete(calendarEventsTable)..where((t) {
          var predicate =
              t.workspaceId.equals(workspaceId) &
              (t.endTime.isSmallerOrEqualValue(from) |
                  t.startTime.isBiggerOrEqualValue(to)) &
              t.id.isNotInQuery(linked);
          for (final range in keep) {
            predicate =
                predicate &
                (t.accountId.equals(range.accountId) &
                        t.startTime.isSmallerThanValue(range.to) &
                        t.endTime.isBiggerThanValue(range.from))
                    .not();
          }
          return predicate;
        }))
        .go();
  }

  /// Watches a single event by id, scoped to [workspaceId] (null when absent).
  /// Unlike [watchEventsInRange] there is no time window, so the detail panel
  /// can resolve an event no matter how far in the past it lies.
  Stream<CalendarEventsTableData?> watchEventById(
    String workspaceId,
    String eventId,
  ) =>
      (select(calendarEventsTable)..where(
            (t) => t.id.equals(eventId) & t.workspaceId.equals(workspaceId),
          ))
          .watchSingleOrNull();

  /// Timed events in [workspaceId] whose start falls in
  /// `[windowStart, windowEnd]` and which have not yet been alerted.
  Future<List<CalendarEventsTableData>> getUpcomingEventsNeedingAlert(
    String workspaceId,
    DateTime windowStart,
    DateTime windowEnd,
  ) =>
      (select(calendarEventsTable)
            ..where(
              (t) =>
                  t.workspaceId.equals(workspaceId) &
                  t.isAllDay.equals(false) &
                  t.alertedAt.isNull() &
                  t.startTime.isBiggerOrEqualValue(windowStart) &
                  t.startTime.isSmallerOrEqualValue(windowEnd),
            )
            ..orderBy([(t) => OrderingTerm.asc(t.startTime)]))
          .get();

  /// Marks an event's "starting soon" alert as fired.
  Future<void> markAlerted(String workspaceId, String eventId, DateTime at) =>
      (update(calendarEventsTable)..where(
            (t) => t.id.equals(eventId) & t.workspaceId.equals(workspaceId),
          ))
          .write(CalendarEventsTableCompanion(alertedAt: Value(at)));

  // ── Meeting ↔ event links ──

  /// Links a meeting to its source event (1:1 per meeting; relink updates),
  /// with one `INSERT … ON CONFLICT (meeting_id)`.
  Future<void> linkMeetingToEvent(MeetingCalendarLinksTableCompanion link) =>
      into(meetingCalendarLinksTable).insert(
        link,
        onConflict: DoUpdate(
          (_) => link.copyWith(id: const Value.absent()),
          target: [meetingCalendarLinksTable.meetingId],
        ),
      );

  /// Removes a meeting's calendar link, scoped to [workspaceId] (no-op when the
  /// meeting isn't linked). The meeting and event are untouched.
  Future<void> unlinkMeeting(String workspaceId, String meetingId) =>
      (delete(meetingCalendarLinksTable)..where(
            (t) =>
                t.meetingId.equals(meetingId) &
                t.workspaceId.equals(workspaceId),
          ))
          .go();

  /// Propagates linked events' titles onto their meetings within [workspaceId],
  /// for every meeting whose title is NOT user-customized (`title_is_custom =
  /// 0`) and whose linked event has a non-empty, differing title. This is the
  /// "keep in sync" half of calendar↔meeting linking: a meeting seeded from an
  /// event tracks the event's title across renames, until the user edits the
  /// title themselves (which flips `title_is_custom`). Runs after each calendar
  /// sync.
  ///
  /// A single cross-table UPDATE (the links + events tables are this DAO's; the
  /// meetings table is reached via raw SQL on the shared connection). Scoped to
  /// [workspaceId] on every clause so a foreign workspace is never touched.
  Future<void> syncLinkedMeetingTitles(String workspaceId) => customStatement(
    '''
        UPDATE meetings
        SET title = (
          SELECT e.title
          FROM meeting_calendar_links l
          JOIN calendar_events e ON e.id = l.calendar_event_id
          WHERE l.meeting_id = meetings.id AND l.workspace_id = ?
        )
        WHERE workspace_id = ?
          AND title_is_custom = 0
          AND EXISTS (
            SELECT 1
            FROM meeting_calendar_links l
            JOIN calendar_events e ON e.id = l.calendar_event_id
            WHERE l.meeting_id = meetings.id
              AND l.workspace_id = ?
              AND e.title IS NOT NULL
              AND e.title <> ''
              AND e.title <> meetings.title
          )
        ''',
    [workspaceId, workspaceId, workspaceId],
  );

  /// The link for a meeting, scoped to [workspaceId].
  Future<MeetingCalendarLinksTableData?> getLinkForMeeting(
    String workspaceId,
    String meetingId,
  ) =>
      (select(meetingCalendarLinksTable)..where(
            (t) =>
                t.meetingId.equals(meetingId) &
                t.workspaceId.equals(workspaceId),
          ))
          .getSingleOrNull();

  /// The id of the meeting recorded for [calendarEventId], if any, scoped to
  /// [workspaceId].
  Future<String?> getMeetingIdForEvent(
    String workspaceId,
    String calendarEventId,
  ) async {
    final row =
        await (select(meetingCalendarLinksTable)..where(
              (t) =>
                  t.calendarEventId.equals(calendarEventId) &
                  t.workspaceId.equals(workspaceId),
            ))
            .getSingleOrNull();
    return row?.meetingId;
  }

  /// The event a meeting was recorded for, scoped to [workspaceId].
  Future<CalendarEventsTableData?> getEventForMeeting(
    String workspaceId,
    String meetingId,
  ) async {
    final link = await getLinkForMeeting(workspaceId, meetingId);
    if (link == null) {
      return null;
    }
    return (select(calendarEventsTable)..where(
          (t) =>
              t.id.equals(link.calendarEventId) &
              t.workspaceId.equals(workspaceId),
        ))
        .getSingleOrNull();
  }
}
