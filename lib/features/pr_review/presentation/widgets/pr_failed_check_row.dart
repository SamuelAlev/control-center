import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/notifiers/pr_checks_ui_notifier.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_status_palette.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_checks_rail_parts.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_rail_tree.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// A failed check under the checks group: a red dot and the job's name, the
/// full `workflow / job` in its tooltip, and a re-run action revealed on hover
/// or keyboard focus.
///
/// A client with no hover (touch) shows the action at rest instead, and an
/// in-flight re-run stays visible wherever the pointer goes.
class PrFailedCheckRow extends StatelessWidget {
  /// Creates a [PrFailedCheckRow].
  const PrFailedCheckRow({
    super.key,
    required this.check,
    required this.onPressed,
    this.onRetry,
    this.retrying = false,
  });

  /// The failed check.
  final CheckRun check;

  /// Opens the check in the Actions tab.
  final VoidCallback onPressed;

  /// Re-runs the check, or null when it cannot be re-run from here.
  final VoidCallback? onRetry;

  /// Whether a re-run request is in flight.
  final bool retrying;

  static bool _mouseSeen = false;

  /// Forgets any mouse seen so far, so tests don't leak into each other.
  @visibleForTesting
  static void debugForgetMouse() => _mouseSeen = false;

  /// "No mouse" can't be read off `mouseIsConnected` alone: a desktop engine
  /// drops the pointer whenever the app loses focus. A mouse once seen counts
  /// for the session, and a desktop counts from the start (as in the settings
  /// kit's hover reveal).
  static bool get _canHover {
    if (RendererBinding.instance.mouseTracker.mouseIsConnected) {
      _mouseSeen = true;
    }
    return _mouseSeen ||
        switch (defaultTargetPlatform) {
          TargetPlatform.macOS ||
          TargetPlatform.linux ||
          TargetPlatform.windows => true,
          TargetPlatform.android ||
          TargetPlatform.fuchsia ||
          TargetPlatform.iOS => false,
        };
  }

  /// The conclusion in words when it says more than "failed".
  static String? conclusionLabel(CheckRun check, AppLocalizations l10n) =>
      switch (check.conclusion) {
        CheckRunConclusion.timedOut => l10n.prCheckConclusionTimedOut,
        CheckRunConclusion.actionRequired =>
          l10n.prCheckConclusionActionRequired,
        _ => null,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final fullName = checkFullName(check);
    final conclusion = conclusionLabel(check, l10n);
    final retry = onRetry == null && !retrying
        ? null
        : CcIconButton(
            icon: AppIcons.refreshCw,
            size: CcButtonSize.xs,
            color: t.fgTertiary,
            loading: retrying,
            tooltip: l10n.prCheckRerun,
            semanticLabel: l10n.prCheckRerunNamed(fullName),
            onPressed: onRetry,
          );
    // Without hover the re-run is always shown. With hover it is the revealed
    // action, and an in-flight re-run leaves a spinner at rest in its place, so
    // the progress outlives the pointer. The slot keeps one shape either way:
    // swapping it as the press lands would drop keyboard focus off the button.
    final pinned = retry != null && !_canHover;
    final hoverRetry = retry != null && !pinned;
    return PrRailTreeRow(
      onPressed: onPressed,
      semanticLabel: [fullName, conclusion ?? l10n.failed].join(', '),
      accessory: pinned ? retry : null,
      action: hoverRetry ? retry : null,
      trailing: !hoverRetry
          ? null
          : ExcludeSemantics(
              child: SizedBox.square(
                dimension: 24,
                child: retrying
                    ? Center(child: CcSpinner(size: 12, color: t.fgTertiary))
                    : null,
              ),
            ),
      child: ExcludeSemantics(
        child: CcTooltip(
          message: conclusion == null ? fullName : '$fullName\n$conclusion',
          child: Row(
            children: [
              Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: ReviewStatusColors.failure,
                ),
              ),
              const SizedBox(width: PrRailTree.leadingGap),
              Expanded(
                child: Text(
                  jobNameFor(check),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: CcTypography.caption.copyWith(color: t.textPrimary),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
