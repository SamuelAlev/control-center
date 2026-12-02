import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/repositories/conversation_wakes_repository.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/wake_values.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/work/work_kind_text.dart';
import 'package:control_center/features/messaging/presentation/widgets/work/work_text.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// One waiting wake in the queue strip: what raised it, its state or due time,
/// its headline, why it waits, and its actions.
///
/// The headline is the server's short line about the wake; the payload never
/// reaches a client. Both are data and render as plain text.
class WakeCard extends StatelessWidget {
  /// Creates the card.
  const WakeCard({
    super.key,
    required this.wake,
    required this.sourceAgentName,
    required this.onCancel,
    required this.onDeliverNow,
    required this.onResume,
  });

  /// The wake.
  final WakeView wake;

  /// The name of the agent a reply, message or finished work came from.
  final String? sourceAgentName;

  /// Cancels (or, for a recovery wake, dismisses) the wake.
  final VoidCallback onCancel;

  /// Delivers a pending wake now.
  final VoidCallback onDeliverNow;

  /// Resumes a held wake.
  final VoidCallback onResume;

  bool get _held => wake.state == WakeState.held;

  @override
  Widget build(BuildContext context) {
    final ds = context.ds;
    final l10n = AppLocalizations.of(context);
    final now = DateTime.now();
    final reason = wakeKindSentence(l10n, wake.stateReason);
    final expiresAt = wake.expiresAt;
    final originLabel = wakeOriginLabel(
      l10n,
      wake.reason,
      agentName: sourceAgentName,
    );
    final captionStyle = CcTypography.caption.copyWith(color: ds.textTertiary);
    final numericCaptionStyle = captionStyle.copyWith(
      fontFeatures: CcTypography.numeralFeatures,
    );
    final hasReason = _held
        ? wake.stateReason != null
        : wake.stateReason != null && reason != null;
    final hasExtraMeta = expiresAt != null || wake.attempt > 0;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: ds.panel,
        borderRadius: AppRadii.brSm,
        border: Border.all(
          color: _held ? ds.warn.withValues(alpha: 0.45) : ds.borderSecondary,
        ),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(
          AppSpacing.md,
          AppSpacing.sm,
          AppSpacing.md,
          AppSpacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        wakeOriginIcon(wake.reason),
                        size: 13,
                        color: ds.textTertiary,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Flexible(
                        child: CcTruncatedText(
                          originLabel,
                          style: CcTypography.label.copyWith(
                            color: ds.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: AppSpacing.sm),
                if (_held)
                  CcTooltip(
                    message: wake.canRelease
                        ? l10n.wakeStripHeld
                        : l10n.wakeStripResumeOnlyTheirs,
                    child: CcBadge(
                      label: l10n.wakeStripHeld,
                      variant: CcBadgeVariant.warning,
                      icon: AppIcons.pause,
                    ),
                  )
                else
                  Flexible(
                    flex: 0,
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 140),
                      child: WorkTime(
                        at: wake.notBefore,
                        text: wake.notBefore.isAfter(now)
                            ? l10n.wakeStripDue(
                                workTimeLabel(context, wake.notBefore),
                              )
                            : l10n.wakeStripDueNow,
                        style: numericCaptionStyle,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              inertText(wake.headline, singleLine: true),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: CcTypography.bodySm.copyWith(color: ds.textPrimary),
            ),
            if (hasReason) ...[
              const SizedBox(height: AppSpacing.xs),
              if (_held)
                KindSentence(
                  sentence: reason,
                  lead: l10n.wakeKindUnknown,
                  kind: wake.stateReason!,
                  style: captionStyle,
                )
              else
                Text(
                  reason!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: captionStyle,
                ),
            ],
            if (hasExtraMeta) ...[
              const SizedBox(height: AppSpacing.xs),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.xxs,
                children: [
                  if (expiresAt != null)
                    WorkTime(
                      at: expiresAt,
                      text: l10n.wakeStripExpires(
                        workTimeLabel(context, expiresAt),
                      ),
                      style: numericCaptionStyle,
                    ),
                  if (wake.attempt > 0)
                    Text(
                      l10n.wakeStripAttempt(wake.attempt + 1),
                      style: numericCaptionStyle,
                    ),
                ],
              ),
            ],
            const SizedBox(height: AppSpacing.sm),
            Wrap(
              spacing: AppSpacing.xs,
              runSpacing: AppSpacing.xs,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: _actions(l10n),
            ),
          ],
        ),
      ),
    );
  }

  List<Widget> _actions(AppLocalizations l10n) {
    final recovery = wake.reason == WakeReason.recovery;
    return [
      if (_held && wake.canRelease)
        CcButton(
          icon: AppIcons.play,
          variant: CcButtonVariant.secondary,
          size: CcButtonSize.sm,
          onPressed: onResume,
          child: Text(l10n.wakeStripResume),
        ),
      if (!_held && wake.canRelease)
        CcButton(
          icon: AppIcons.send,
          variant: CcButtonVariant.ghost,
          size: CcButtonSize.sm,
          onPressed: onDeliverNow,
          child: Text(l10n.wakeStripDeliverNow),
        ),
      CcButton(
        variant: CcButtonVariant.ghost,
        size: CcButtonSize.sm,
        onPressed: onCancel,
        child: Text(recovery ? l10n.wakeStripDismiss : l10n.wakeStripCancel),
      ),
    ];
  }
}
