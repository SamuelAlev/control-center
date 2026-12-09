import 'package:cc_domain/cc_domain.dart'
    show AuthException, NotFoundException, RepoOpKind;
import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/core/domain/authz/rebac_repository.dart';
import 'package:cc_domain/features/calendar/domain/repositories/calendar_repository.dart';
import 'package:cc_host/cc_host.dart' show RepoOp, RepoOpContext, WatchQuery;
import 'package:cc_server_core/src/catalog/calendar_account_visibility.dart';
import 'package:cc_server_core/src/catalog/catalog_wire.dart';
import 'package:cc_server_core/src/catalog/reemit_on.dart';

/// The calendar accounts [userId] sees in [ws]. An event is as private as its
/// account: every read in this file answers from these alone.
Future<Set<String>> _visibleAccounts(
  CalendarRepository calendarRepository,
  RebacEngine rebac,
  String ws,
  String userId,
) async => visibleCalendarAccountIds(
  engine: rebac,
  workspaceId: ws,
  userId: userId,
  accounts: await calendarRepository.getAccounts(ws),
);

/// Refuses unless [ctx]'s person holds [permission] on [meetingId].
Future<void> _requireMeeting(
  RebacEngine rebac,
  RepoOpContext ctx,
  String meetingId,
  String permission,
) async {
  if (!await rebac.check(
    ctx.workspaceId!,
    RebacSubject.user(ctx.userId),
    RebacObject.meeting(meetingId),
    permission,
  )) {
    throw AuthException(
      'Permission denied ($permission) on meeting $meetingId.',
    );
  }
}

/// The calendar's request/response reads and the meeting↔event link
/// (`calendar.getAccounts`, `calendar.getEventForMeeting`,
/// `calendar.getMeetingIdForEvent`, `calendar.linkMeetingToEvent`,
/// `calendar.unlinkMeeting`).
///
/// The dispatcher binds the workspace and checks membership. Within the
/// workspace a calendar is one member's: accounts and events answer only for
/// the accounts the caller sees ([visibleCalendarAccountIds]), and a meeting's
/// link follows the meeting's own grants.
List<RepoOp> buildCalendarReadOps({
  required CalendarRepository calendarRepository,
  required RebacEngine rebac,
}) => [
  // READ surface only. Every read sources `ctx.workspaceId!` (the bound
  // session, never a client arg) as the leading `workspaceId` — the impl
  // scopes every query by it, so a foreign-workspace row simply yields
  // nothing. The person's Google writes (RSVP, create, delete) ship in
  // `catalog/calendar_write_ops.dart`; the sync reconciler and the alert
  // sweep stay host-side.
  RepoOp(
    name: 'calendar.getAccounts',
    kind: RepoOpKind.read,
    handler: (ctx) async {
      final accounts = await calendarRepository.getAccounts(ctx.workspaceId!);
      if (accounts.isEmpty) {
        return const {'accounts': <Map<String, dynamic>>[]};
      }
      final visible = await visibleCalendarAccountIds(
        engine: rebac,
        workspaceId: ctx.workspaceId!,
        userId: ctx.userId,
        accounts: accounts,
      );
      return {
        'accounts': [
          for (final a in accounts)
            if (visible.contains(a.id)) calendarAccountToWire(a),
        ],
      };
    },
  ),
  RepoOp(
    name: 'calendar.getEventForMeeting',
    kind: RepoOpKind.read,
    requiredArgs: ['meeting_id'],
    // The meeting decides: whoever may open it sees the event it was
    // recorded for, as they see its title and transcript.
    handler: (ctx) async {
      final meetingId = ctx.args['meeting_id'] as String;
      await _requireMeeting(rebac, ctx, meetingId, 'view');
      final event = await calendarRepository.getEventForMeeting(
        ctx.workspaceId!,
        meetingId,
      );
      return {'event': event == null ? null : calendarEventToWire(event)};
    },
  ),
  RepoOp(
    name: 'calendar.getMeetingIdForEvent',
    kind: RepoOpKind.read,
    requiredArgs: ['calendar_event_id'],
    // Answers only for an event the caller sees and a meeting they may
    // open; anything else reads as "no meeting", like an unlinked event.
    handler: (ctx) async {
      final ws = ctx.workspaceId!;
      final eventId = ctx.args['calendar_event_id'] as String;
      final event = await calendarRepository.watchEventById(ws, eventId).first;
      if (event == null ||
          !(await _visibleAccounts(
            calendarRepository,
            rebac,
            ws,
            ctx.userId,
          )).contains(event.accountId)) {
        return const {'meeting_id': null};
      }
      final meetingId = await calendarRepository.getMeetingIdForEvent(
        ws,
        eventId,
      );
      if (meetingId == null ||
          !await rebac.check(
            ws,
            RebacSubject.user(ctx.userId),
            RebacObject.meeting(meetingId),
            'view',
          )) {
        return const {'meeting_id': null};
      }
      return {'meeting_id': meetingId};
    },
  ),
  // Meeting↔event linking is a pure junction-table write (no OAuth / Google
  // API), so unlike the rest of the calendar WRITE surface it IS served. Both
  // the meeting and the event are workspace-scoped host-side, so binding
  // `ctx.workspaceId!` is the workspace boundary (a foreign row is a no-op).
  // Within the workspace the caller must be able to edit the meeting and
  // see the event: a link shows the event to everyone the meeting is shared
  // with, and keeps it from being evicted.
  RepoOp(
    name: 'calendar.linkMeetingToEvent',
    kind: RepoOpKind.mutate,
    requiredArgs: ['meeting_id', 'calendar_event_id'],
    handler: (ctx) async {
      final ws = ctx.workspaceId!;
      final meetingId = ctx.args['meeting_id'] as String;
      final eventId = ctx.args['calendar_event_id'] as String;
      await _requireMeeting(rebac, ctx, meetingId, 'edit');
      final event = await calendarRepository.watchEventById(ws, eventId).first;
      if (event == null ||
          !(await _visibleAccounts(
            calendarRepository,
            rebac,
            ws,
            ctx.userId,
          )).contains(event.accountId)) {
        throw const NotFoundException('Calendar event not found');
      }
      await calendarRepository.linkMeetingToEvent(
        workspaceId: ws,
        meetingId: meetingId,
        calendarEventId: eventId,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'calendar.unlinkMeeting',
    kind: RepoOpKind.mutate,
    requiredArgs: ['meeting_id'],
    handler: (ctx) async {
      final meetingId = ctx.args['meeting_id'] as String;
      await _requireMeeting(rebac, ctx, meetingId, 'edit');
      await calendarRepository.unlinkMeeting(ctx.workspaceId!, meetingId);
      return {'ok': true};
    },
  ),
];

/// The calendar's live reads (`calendar.watchAccounts`,
/// `calendar.watchSources`, `calendar.watchEventsInRange`,
/// `calendar.watchEventById`), under the same rule as [buildCalendarReadOps]
/// and decided again whenever a grant moves.
List<WatchQuery> buildCalendarWatches({
  required CalendarRepository calendarRepository,
  required RebacEngine rebac,
  required RebacRepository rebacRepository,
}) => [
  // Every watch sources `ctx.workspaceId!` (the bound session, never a client
  // arg) as the leading `workspaceId`; the impl scopes every query by it, so a
  // foreign-workspace row never streams through. The range watch reads ISO-8601
  // `from`/`to`; the single-event watch reads the `event_id` from the args.
  WatchQuery(
    name: 'calendar.watchAccounts',
    handler: (ctx) {
      final ws = ctx.workspaceId!;
      final source = reemitOn(
        calendarRepository.watchAccounts(ws),
        rebacRepository.watchChanges(ws),
      );
      return source.asyncMap((list) async {
        final visible = await visibleCalendarAccountIds(
          engine: rebac,
          workspaceId: ws,
          userId: ctx.userId,
          accounts: list,
        );
        return {
          'accounts': [
            for (final a in list)
              if (visible.contains(a.id)) calendarAccountToWire(a),
          ],
        };
      });
    },
  ),
  WatchQuery(
    name: 'calendar.watchSources',
    handler: (ctx) {
      final accountId = ctx.args['account_id'] as String?;
      if (accountId == null) {
        throw const NotFoundException('Missing account_id');
      }
      final ws = ctx.workspaceId!;
      final source = reemitOn(
        calendarRepository.watchSources(ws, accountId),
        rebacRepository.watchChanges(ws),
      );
      return source.asyncMap((list) async {
        if (!await rebac.check(
          ws,
          RebacSubject.user(ctx.userId),
          RebacObject.calendarAccount(accountId),
          'view',
        )) {
          return const {'sources': <Object>[]};
        }
        return {'sources': list.map(calendarSourceToWire).toList()};
      });
    },
  ),
  WatchQuery(
    name: 'calendar.watchEventsInRange',
    // Only the events of accounts the caller sees, decided again whenever
    // a grant or the account list moves.
    handler: (ctx) {
      final ws = ctx.workspaceId!;
      final source = reemitOn(
        reemitOn(
          calendarRepository.watchEventsInRange(
            ws,
            requireDateArg(ctx.args, 'from'),
            requireDateArg(ctx.args, 'to'),
          ),
          rebacRepository.watchChanges(ws),
        ),
        calendarRepository.watchAccounts(ws),
      );
      return source.asyncMap((list) async {
        final visible = await _visibleAccounts(
          calendarRepository,
          rebac,
          ws,
          ctx.userId,
        );
        return {
          'events': [
            for (final e in list)
              if (visible.contains(e.accountId)) calendarEventToWire(e),
          ],
        };
      });
    },
  ),
  WatchQuery(
    name: 'calendar.watchEventById',
    handler: (ctx) {
      final eventId = ctx.args['event_id'] as String?;
      if (eventId == null) {
        throw const NotFoundException('Missing event_id');
      }
      // An event of an account the caller does not see reads as absent.
      final ws = ctx.workspaceId!;
      return reemitOn(
        calendarRepository.watchEventById(ws, eventId),
        rebacRepository.watchChanges(ws),
      ).asyncMap((event) async {
        if (event == null ||
            !(await _visibleAccounts(
              calendarRepository,
              rebac,
              ws,
              ctx.userId,
            )).contains(event.accountId)) {
          return const {'event': null};
        }
        return {'event': calendarEventToWire(event)};
      });
    },
  ),
];
