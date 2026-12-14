import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reminder.dart';
import 'package:control_center/di/providers.dart'
    show prReminderRepositoryProvider;
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The signed-in person's pending reminder on a pull request, or null.
///
/// The server owns the reminder: it stores it in the workspace, fires it as a
/// notification to this person when it comes due, and deletes it then. This
/// notifier only reads, sets and cancels it. Auto-disposed: it is read while
/// the pull request's menu is open, and every open asks the server again, so
/// a reminder that already fired is not shown as pending.
class PrReminderNotifier extends AsyncNotifier<PrReminder?> {
  /// Creates the notifier for [prRef].
  PrReminderNotifier(this.prRef);

  /// The pull request.
  final PrRef prRef;

  ForgeHost get _forge =>
      prRef.forge ??
      ref.read(prRepoRowProvider(prRef))?.forge ??
      ForgeHost.github;

  @override
  Future<PrReminder?> build() => ref
      .watch(prReminderRepositoryProvider)
      .get(
        workspaceId: prRef.workspaceId,
        forge: _forge,
        repoFullName: prRef.repoFullName,
        prNumber: prRef.number,
      );

  /// Sets the reminder for [remindAt], replacing the current one. Throws when
  /// the server refuses; the state keeps the previous reminder then.
  Future<PrReminder> remind(
    DateTime remindAt, {
    required String prTitle,
  }) async {
    final stored = await ref
        .read(prReminderRepositoryProvider)
        .set(
          workspaceId: prRef.workspaceId,
          forge: _forge,
          repoFullName: prRef.repoFullName,
          prNumber: prRef.number,
          prTitle: prTitle,
          remindAt: remindAt,
        );
    if (ref.mounted) {
      state = AsyncData(stored);
    }
    return stored;
  }

  /// Cancels the reminder.
  Future<void> cancel() async {
    await ref
        .read(prReminderRepositoryProvider)
        .cancel(
          workspaceId: prRef.workspaceId,
          forge: _forge,
          repoFullName: prRef.repoFullName,
          prNumber: prRef.number,
        );
    if (ref.mounted) {
      state = const AsyncData(null);
    }
  }
}

/// [PrReminderNotifier] per pull request.
final prReminderProvider = AsyncNotifierProvider.autoDispose
    .family<PrReminderNotifier, PrReminder?, PrRef>(PrReminderNotifier.new);
