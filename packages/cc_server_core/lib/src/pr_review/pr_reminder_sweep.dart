import 'dart:async';

import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/pr_reminder_events.dart';
import 'package:cc_domain/core/domain/repositories/workspace_membership_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reminder.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_reminder_repository.dart';
import 'package:cc_host/cc_host.dart';

/// Raises [PrReminderDue] for every pull request reminder whose time came.
///
/// Server-owned and durable: reminders are rows in each workspace's database,
/// and each pass reads every row due at or before now with no lower bound, so
/// a reminder that came due while the server was down fires on the first pass
/// after it starts. It is not agent work: nothing is dispatched, the event only
/// becomes a notification to the person who set the reminder.
///
/// A reminder fires at least once: its row is removed after the event is
/// published, and only while it still holds the time that fired, so one set
/// again in between keeps its new time. A reminder whose person has left the
/// workspace is dropped without a notification.
class PrReminderSweep {
  /// Creates a [PrReminderSweep].
  PrReminderSweep({
    required this._store,
    required this._workspaceRepository,
    required this._members,
    required this._eventBus,
    this._interval = const Duration(seconds: 30),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now;

  final PrReminderStore _store;
  final WorkspaceRepository _workspaceRepository;
  final WorkspaceMembershipRepository _members;
  final DomainEventBus _eventBus;
  final Duration _interval;
  final DateTime Function() _clock;

  Timer? _timer;
  bool _ticking = false;

  /// Starts the sweep and runs one pass at once (the catch-up).
  void start() {
    if (_timer != null) {
      return;
    }
    _timer = Timer.periodic(_interval, (_) => unawaited(sweep()));
    unawaited(sweep());
  }

  /// One pass over every workspace. Overlapping calls are skipped.
  Future<void> sweep() async {
    if (_ticking) {
      return;
    }
    _ticking = true;
    try {
      // CROSS-WORKSPACE BY DESIGN: a due reminder may sit in any workspace,
      // and each workspace's rows are read from its own database.
      final workspaces = await _workspaceRepository.watchAll().first;
      for (final w in workspaces) {
        try {
          await _sweepWorkspace(w.id);
        } on Object catch (e) {
          CcHostLog.warning('pr reminders: sweep failed for ${w.id}: $e');
        }
      }
    } on Object catch (e) {
      CcHostLog.warning('pr reminders: sweep failed: $e');
    } finally {
      _ticking = false;
    }
  }

  Future<void> _sweepWorkspace(String workspaceId) async {
    final now = _clock();
    final due = await _store.due(workspaceId, now);
    for (final reminder in due) {
      if (await _members.getMember(workspaceId, reminder.userId) == null) {
        await _store.remove(reminder);
        continue;
      }
      _eventBus.publish(_eventFor(reminder, now));
      await _store.remove(reminder);
    }
  }

  static PrReminderDue _eventFor(PrReminder reminder, DateTime now) {
    final slash = reminder.repoFullName.lastIndexOf('/');
    return PrReminderDue(
      workspaceId: reminder.workspaceId,
      forUserId: reminder.userId,
      reminderId: reminder.id,
      forge: reminder.forge,
      repoOwner: reminder.repoFullName.substring(0, slash),
      repoName: reminder.repoFullName.substring(slash + 1),
      prNumber: reminder.prNumber,
      prTitle: reminder.prTitle,
      remindAt: reminder.remindAt,
      occurredAt: now,
    );
  }

  /// Stops the sweep.
  void dispose() {
    _timer?.cancel();
    _timer = null;
  }
}
