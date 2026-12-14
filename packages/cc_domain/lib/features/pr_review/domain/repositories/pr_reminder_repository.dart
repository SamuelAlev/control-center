import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reminder.dart';

/// The signed-in person's reminders, as a client reaches them.
///
/// Every call acts for the caller: the server takes the person from the
/// session, never from an argument, so nobody reads, sets or cancels someone
/// else's reminder.
abstract interface class PrReminderRepository {
  /// The caller's pending reminder on the pull request, or null.
  Future<PrReminder?> get({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  });

  /// Sets the caller's reminder on the pull request for [remindAt], replacing
  /// one already set.
  Future<PrReminder> set({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
    required String prTitle,
    required DateTime remindAt,
  });

  /// Cancels the caller's reminder on the pull request. Cancelling none is not
  /// an error.
  Future<void> cancel({
    required String workspaceId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  });
}

/// Server-side storage of reminders, in each workspace's own database.
///
/// Only the server holds one: the client reaches reminders through
/// [PrReminderRepository], which scopes every call to its caller.
abstract interface class PrReminderStore {
  /// [userId]'s pending reminder on the pull request in [workspaceId], or null.
  Future<PrReminder?> find({
    required String workspaceId,
    required String userId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  });

  /// Writes [reminder], replacing the same person's reminder on the same pull
  /// request. Returns what was stored.
  Future<PrReminder> upsert(PrReminder reminder);

  /// Deletes [userId]'s reminder on the pull request. True when one existed.
  Future<bool> delete({
    required String workspaceId,
    required String userId,
    required ForgeHost forge,
    required String repoFullName,
    required int prNumber,
  });

  /// Every reminder in [workspaceId] due at or before [now], oldest first. No
  /// lower bound: a reminder that came due while the server was down is due.
  Future<List<PrReminder>> due(String workspaceId, DateTime now);

  /// Removes the reminder that fired: only while it is still [reminder] (same
  /// id and time), so one set again meanwhile survives. True when removed.
  Future<bool> remove(PrReminder reminder);
}
