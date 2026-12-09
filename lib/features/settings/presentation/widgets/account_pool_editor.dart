import 'package:cc_domain/core/domain/value_objects/account_pool.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/account_pool_controls.dart';
import 'package:control_center/features/settings/presentation/widgets/account_pool_removed_notice.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_unavailable.dart';
import 'package:control_center/features/settings/providers/account_pool_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One selectable credential in an [AccountPoolEditor].
class AccountPoolCandidate {
  /// Creates an [AccountPoolCandidate].
  const AccountPoolCandidate({
    required this.id,
    required this.label,
    this.detail,
    this.unavailable = false,
    this.unavailableReason,
  });

  /// Stable id — a Claude Code account id, or a harness credential id.
  final String id;

  /// What to call it in the list.
  final String label;

  /// A quieter second line: the plan, the org, remaining headroom.
  final String? detail;

  /// Whether it cannot serve a run right now (signed out, or cooling off).
  ///
  /// It stays selectable on purpose. Being unavailable is a passing state, and
  /// removing a row from the pool because its window happens to be closed
  /// would quietly rewrite the operator's configuration.
  final bool unavailable;

  /// Why, in one already-localized phrase.
  final String? unavailableReason;
}

/// Edits which credentials a scope may spend, in what order, and how to choose between
/// them.
/// The Claude Code adapter's account directories and a harness provider's stored keys are
/// configured identically — an ordered list plus a strategy — so they share this widget
/// rather than each growing a bespoke surface that drifts.
class AccountPoolEditor extends ConsumerWidget {
  /// Creates an [AccountPoolEditor].
  const AccountPoolEditor({
    required this.scope,
    required this.candidates,
    this.title,
    super.key,
  });

  /// Which pool is being edited.
  final AccountPoolScope scope;

  /// Everything that could be attached, in their natural order.
  final List<AccountPoolCandidate> candidates;

  /// A heading drawn above the editor, and only when the editor itself draws
  /// something — so a surface listing several lanes never shows a heading
  /// over an empty slot.
  final String? title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final heading = title;
    if (heading == null || candidates.isEmpty) {
      return _body(context, ref);
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
          child: Text(
            heading,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: t.fgPrimary,
            ),
          ),
        ),
        _body(context, ref),
      ],
    );
  }

  Widget _body(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();

    final view = ref.watch(accountPoolProvider(scope));
    final resolved = view.value;
    // A configured pool whose every account was removed. Dispatch refuses on
    // it rather than falling back, on every lane, so it has to stay fixable
    // even when too few accounts are left to show the full editor.
    final allRemoved =
        resolved?.pool.namesOnlyRemoved({for (final c in candidates) c.id}) ??
        false;
    final removedNotice = allRemoved
        ? AccountPoolRemovedNotice(
            onClear: () => saveAccountPool(ref, scope, null),
          )
        : null;

    if (candidates.isEmpty) {
      return removedNotice ?? const SizedBox.shrink();
    }
    // One credential leaves nothing to choose between. A pool naming only
    // removed accounts still needs its fix first; otherwise the editor shows,
    // inert, as it would run, and says what would make it useful.
    if (candidates.length < 2) {
      if (removedNotice != null) {
        return removedNotice;
      }
      final only = [candidates.single.id];
      return SettingsUnavailable(
        reason: l10n.accountPoolNeedsSecondAccount,
        placement: SettingsReasonPlacement.below,
        child: AccountPoolControls(
          candidates: candidates,
          effective: AccountPool(accountIds: only),
          attached: only,
          detached: const [],
          save: (_) async {},
        ),
      );
    }

    if (resolved == null) {
      // A failed read is a failed read, never a spinner. Riverpod retries a
      // failing provider by itself and each retry re-enters the loading state,
      // so treating "no value yet" as "still loading" spun forever and never
      // once said why — the operator sees an editor that is permanently about
      // to appear.
      if (view.hasError) {
        return Text(
          l10n.accountPoolLoadFailed('${view.error}'),
          style: TextStyle(fontSize: 12, color: t.textErrorPrimary),
        );
      }
      // Centered for the same reason as the accounts card: a stretched
      // spinner renders as a full-width arc rather than a spinner.
      return const Padding(
        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Center(child: CcSpinner()),
      );
    }

    final configured = resolved.pool;
    final inheriting = configured.isEmpty;
    // With nothing configured the editor shows what WOULD run — the inherited
    // pool, or every credential in its natural order — so the operator edits
    // from the real starting point instead of an empty list that implies
    // nothing is attached.
    final effective = inheriting
        ? (resolved.inherited?.isEmpty ?? true
              ? AccountPool(accountIds: [for (final c in candidates) c.id])
              : resolved.inherited!)
        : configured;

    final attached = [
      for (final id in effective.accountIds)
        if (candidates.any((c) => c.id == id)) id,
    ];
    final detached = [
      for (final c in candidates)
        if (!attached.contains(c.id)) c.id,
    ];

    Future<void> save(AccountPool pool) =>
        saveAccountPool(ref, scope, pool.isEmpty ? null : pool);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (removedNotice != null) ...[
          removedNotice,
          const SizedBox(height: AppSpacing.md),
        ],
        AccountPoolControls(
          candidates: candidates,
          effective: effective,
          attached: attached,
          detached: detached,
          save: save,
        ),
        if (inheriting) ...[
          const SizedBox(height: 6),
          Text(
            scope.agentId == null
                ? l10n.accountPoolUsingAll
                : l10n.accountPoolInheriting,
            style: TextStyle(fontSize: 11, color: t.fgSecondary),
          ),
        ] else if (scope.agentId != null) ...[
          const SizedBox(height: 6),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: CcButton(
              variant: CcButtonVariant.ghost,
              size: CcButtonSize.sm,
              onPressed: () => saveAccountPool(ref, scope, null),
              child: Text(l10n.accountPoolResetToWorkspace),
            ),
          ),
        ],
      ],
    );
  }
}
