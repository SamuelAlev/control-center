import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/conversation_wakes_repository.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/child_wait_visual.dart';
import 'package:control_center/features/messaging/providers/child_wait_provider.dart';
import 'package:control_center/features/messaging/providers/conversation_work_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _key = (workspaceId: 'ws-1', conversationId: 'child-1');

WakeView _wake(
  WakeState state, {
  String? reason,
  RunRole role = RunRole.agent,
}) => WakeView(
  id: 'w-${state.name}-$reason-${role.name}',
  workspaceId: 'ws-1',
  spaceId: 'sp-1',
  conversationId: 'child-1',
  runRole: role,
  reason: WakeReason.peerMessage,
  origin: 'agent-message',
  headline: 'From parent',
  state: state,
  stateReason: reason,
  lane: WakeLane.values.first,
  notBefore: DateTime.utc(2026, 12),
  createdAt: DateTime.utc(2026, 12),
  canRelease: true,
);

/// A child conversation whose agent's wake waits shows why rather than
/// "Idle": a message to it is delivered only when a run takes it.
void main() {
  late AppLocalizations l10n;
  final t = DesignSystemTokens.light();
  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  Future<ChildWait?> waitOf(List<WakeView> wakes) async {
    final container = ProviderContainer(
      overrides: [
        conversationWakesProvider(
          _key,
        ).overrideWith((ref) => Stream.value(wakes)),
      ],
    );
    addTearDown(container.dispose);
    final sub = container.listen(childWaitProvider(_key), (_, _) {});
    addTearDown(sub.close);
    await container.read(conversationWakesProvider(_key).future);
    return container.read(childWaitProvider(_key));
  }

  test('a held wake wins over a waiting one', () async {
    final wait = await waitOf([
      _wake(WakeState.pending, reason: 'budget_blocked'),
      _wake(WakeState.held, reason: 'stopped'),
    ]);
    expect(wait?.held, isTrue);
    expect(
      childStatusVisual(SubAgentState.idle, wait, t, l10n).label,
      l10n.childStateHeld,
    );
    expect(childWaitSentence(l10n, wait), l10n.wakeKindStopped);
  });

  test('a pending wake with a reason waits, and says why', () async {
    final wait = await waitOf([
      _wake(WakeState.pending, reason: 'budget_blocked'),
    ]);
    expect(wait?.held, isFalse);
    expect(
      childStatusVisual(SubAgentState.idle, wait, t, l10n).label,
      l10n.childStateWaiting,
    );
    expect(childWaitSentence(l10n, wait), l10n.wakeKindBudgetBlocked);
  });

  test('nothing waits without a reason, or for a checker', () async {
    expect(await waitOf([_wake(WakeState.pending)]), isNull);
    expect(
      await waitOf([
        _wake(WakeState.held, reason: 'stopped', role: RunRole.checker),
      ]),
      isNull,
    );
    expect(
      childStatusVisual(SubAgentState.idle, null, t, l10n).label,
      l10n.idle,
    );
  });

  test('a running child shows running, a queued one stays queued unless '
      'held', () {
    const waiting = ChildWait(held: false, reason: 'take_over');
    const held = ChildWait(held: true);
    expect(
      childStatusVisual(SubAgentState.running, held, t, l10n).label,
      l10n.running,
    );
    expect(
      childStatusVisual(SubAgentState.queued, waiting, t, l10n).label,
      l10n.queued,
    );
    expect(
      childStatusVisual(SubAgentState.queued, held, t, l10n).label,
      l10n.childStateHeld,
    );
  });
}
