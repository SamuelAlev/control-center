import 'package:cc_domain/core/domain/value_objects/account_pool.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/account_pool_editor.dart';
import 'package:control_center/features/settings/presentation/widgets/account_pool_row.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// The body of an [AccountPoolEditor]: the rotation strategy, its hint and
/// one row per credential, attached ones first in [effective]'s order.
///
/// It writes nothing itself; every change goes through [save].
class AccountPoolControls extends StatelessWidget {
  /// Creates an [AccountPoolControls].
  const AccountPoolControls({
    required this.candidates,
    required this.effective,
    required this.attached,
    required this.detached,
    required this.save,
    super.key,
  });

  /// Everything that could be attached.
  final List<AccountPoolCandidate> candidates;

  /// The pool as it runs: configured, inherited or every credential.
  final AccountPool effective;

  /// Ids on the pool, in order.
  final List<String> attached;

  /// Ids left off it.
  final List<String> detached;

  /// Writes the next pool.
  final Future<void> Function(AccountPool pool) save;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Text(
              l10n.accountPoolStrategy,
              style: TextStyle(fontSize: 12, color: t.fgSecondary),
            ),
            const SizedBox(width: AppSpacing.md),
            Flexible(
              child: CcSegmentedToggle<AccountRotationStrategy>(
                semanticLabel: l10n.accountPoolStrategy,
                value: effective.strategy,
                segments: [
                  CcSegment(
                    value: AccountRotationStrategy.pinned,
                    label: l10n.accountPoolPinned,
                  ),
                  CcSegment(
                    value: AccountRotationStrategy.roundRobin,
                    label: l10n.accountPoolRoundRobin,
                  ),
                  CcSegment(
                    value: AccountRotationStrategy.serial,
                    label: l10n.accountPoolSerial,
                  ),
                ],
                onChanged: (s) =>
                    save(AccountPool(accountIds: attached, strategy: s)),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(switch (effective.strategy) {
          AccountRotationStrategy.pinned => l10n.accountPoolPinnedHint,
          AccountRotationStrategy.roundRobin => l10n.accountPoolRoundRobinHint,
          AccountRotationStrategy.serial => l10n.accountPoolSerialHint,
        }, style: TextStyle(fontSize: 11, color: t.fgSecondary)),
        const SizedBox(height: AppSpacing.md),
        for (var i = 0; i < attached.length; i++)
          AccountPoolRow(
            candidate: candidates.firstWhere((c) => c.id == attached[i]),
            attached: true,
            // Order only means something once more than one is attached.
            canMoveUp: i > 0 && attached.length > 1,
            canMoveDown: i < attached.length - 1,
            position: i + 1,
            onToggle: () => save(
              AccountPool(
                accountIds: [
                  for (final id in attached)
                    if (id != attached[i]) id,
                ],
                strategy: effective.strategy,
              ),
            ),
            onMove: (delta) {
              final next = [...attached];
              final item = next.removeAt(i);
              next.insert(i + delta, item);
              return save(
                AccountPool(accountIds: next, strategy: effective.strategy),
              );
            },
          ),
        for (final id in detached)
          AccountPoolRow(
            candidate: candidates.firstWhere((c) => c.id == id),
            attached: false,
            canMoveUp: false,
            canMoveDown: false,
            position: null,
            onToggle: () => save(
              AccountPool(
                accountIds: [...attached, id],
                strategy: effective.strategy,
              ),
            ),
            onMove: (_) async {},
          ),
      ],
    );
  }
}
