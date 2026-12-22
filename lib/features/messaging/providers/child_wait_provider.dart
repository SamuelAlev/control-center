import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/conversation_wakes_repository.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:control_center/features/messaging/providers/conversation_work_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What a child conversation that is not running waits on, read from its
/// agent's pending and held wakes: a message to it, or its first run, is
/// delivered only when a run takes it.
final class ChildWait {
  /// Creates a wait.
  const ChildWait({required this.held, this.reason});

  /// A person's stop holds it until a person resumes it.
  final bool held;

  /// The wake's waiting kind (`budget_blocked`, `take_over`, a rate cap, …),
  /// when it says one.
  final String? reason;
}

/// The wait of the child conversation [WorkConversationKey], or null when
/// none of its agent's wakes waits: held first, then a pending wake that
/// names why it waits.
final childWaitProvider = Provider.autoDispose
    .family<ChildWait?, WorkConversationKey>((ref, key) {
      final wakes = <WakeView>[
        for (final wake
            in ref.watch(conversationWakesProvider(key)).value ??
                const <WakeView>[])
          if (wake.runRole == RunRole.agent) wake,
      ];
      for (final wake in wakes) {
        if (wake.state == WakeState.held) {
          return ChildWait(held: true, reason: wake.stateReason);
        }
      }
      for (final wake in wakes) {
        final reason = wake.stateReason;
        if (wake.state == WakeState.pending && reason != null) {
          return ChildWait(held: false, reason: reason);
        }
      }
      return null;
    });
