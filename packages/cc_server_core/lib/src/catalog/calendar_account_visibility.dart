import 'package:cc_domain/core/domain/authz/rebac_engine.dart';
import 'package:cc_domain/core/domain/authz/rebac_ref.dart';
import 'package:cc_domain/features/calendar/domain/entities/calendar_event.dart';

/// The ids of [accounts] that [userId] sees in [workspaceId]: the accounts
/// they hold `view` on (their own, through the owner tuple a connect writes)
/// and the accounts nobody owns.
///
/// One rule for the account list, for the events a member is sent and for
/// what their calendar loads on demand: an event is as private as the account
/// it was synced from, so nobody is sent a colleague's calendar and opening a
/// month never fetches one.
Future<Set<String>> visibleCalendarAccountIds({
  required RebacEngine engine,
  required String workspaceId,
  required String userId,
  required List<CalendarAccount> accounts,
}) async {
  final allowed = await engine.listAccessibleIds(
    workspaceId,
    RebacSubject.user(userId),
    'calendar_account',
    'view',
    candidateIds: [for (final a in accounts) a.id],
  );
  return {
    for (final a in accounts)
      if (allowed.contains(a.id) || a.userId.isEmpty) a.id,
  };
}
