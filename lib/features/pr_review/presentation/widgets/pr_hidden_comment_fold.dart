import 'package:cc_domain/features/pr_review/domain/entities/pr_comment_hidden_reason.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The hidden comments of one PR the reader has opened, by fold key.
///
/// Held here, not in the fold, because the feeds are virtualized: a fold that
/// scrolls out of view is disposed, and a comment the reader opened must still
/// be open when they scroll back. For the same reason it is not auto-disposed:
/// the folds are its only watchers, and a PR's one hidden comment scrolling
/// away would otherwise fold it again. What stays is a few short keys per PR
/// looked at, for the life of the app.
class PrRevealedHiddenCommentsNotifier extends Notifier<Set<String>> {
  /// Creates the notifier for [pr].
  PrRevealedHiddenCommentsNotifier(this.pr);

  /// The PR whose folds this tracks.
  final PrRef pr;

  @override
  Set<String> build() => const {};

  /// Opens the comment under [key] when it is folded, folds it when open.
  void toggle(String key) =>
      state = state.contains(key) ? ({...state}..remove(key)) : {...state, key};
}

/// The opened hidden comments of a PR.
final prRevealedHiddenCommentsProvider =
    NotifierProvider.family<
      PrRevealedHiddenCommentsNotifier,
      Set<String>,
      PrRef
    >(PrRevealedHiddenCommentsNotifier.new);

/// Folds a comment the forge hides (GitHub's "Hide comment") to one line that
/// says why, with a control to open it and fold it again.
///
/// Renders [child] alone when [reason] is null. The comment is not built while
/// it is folded.
class PrHiddenCommentFold extends ConsumerWidget {
  /// Creates a [PrHiddenCommentFold].
  const PrHiddenCommentFold({
    required this.prRef,
    required this.foldKey,
    required this.reason,
    required this.child,
    this.framed = true,
    super.key,
  });

  /// The PR the comment belongs to.
  final PrRef prRef;

  /// Names the comment among the PR's folds; kind and id (`review-12`).
  final String foldKey;

  /// Why the comment is hidden, or null when it is not.
  final PrCommentHiddenReason? reason;

  /// The comment as it renders when shown.
  final Widget child;

  /// Whether the line draws its own border, as a row of the activity feed
  /// does. False inside a conversation card, which already frames it.
  final bool framed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reason = this.reason;
    if (reason == null) {
      return child;
    }
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final revealed = ref.watch(
      prRevealedHiddenCommentsProvider(
        prRef,
      ).select((s) => s.contains(foldKey)),
    );
    final label = Row(
      children: [
        ExcludeSemantics(
          child: Icon(AppIcons.eyeOff, size: 14, color: t.textTertiary),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            _reasonLabel(l10n, reason),
            style: CcTypography.bodySm.copyWith(color: t.textSecondary),
          ),
        ),
      ],
    );
    final toggle = CcButton(
      variant: CcButtonVariant.ghost,
      size: CcButtonSize.xs,
      onPressed: () => ref
          .read(prRevealedHiddenCommentsProvider(prRef).notifier)
          .toggle(foldKey),
      child: Text(
        revealed ? l10n.prHiddenCommentHide : l10n.prHiddenCommentShow,
      ),
    );
    // On a phone-width card the control goes under the sentence: beside it, a
    // long language's label leaves the sentence a column three words wide.
    final line = LayoutBuilder(
      builder: (context, constraints) => constraints.maxWidth < _kStackBelow
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsetsDirectional.only(top: 4, end: 8),
                  child: label,
                ),
                Align(alignment: AlignmentDirectional.centerEnd, child: toggle),
              ],
            )
          : Row(
              children: [
                Expanded(child: label),
                const SizedBox(width: 8),
                toggle,
              ],
            ),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (framed)
          Container(
            padding: const EdgeInsetsDirectional.fromSTEB(12, 4, 4, 4),
            decoration: BoxDecoration(
              color: t.bgSecondary,
              border: Border.all(color: t.borderSecondary),
            ),
            child: line,
          )
        else
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(14, 4, 6, 4),
            child: line,
          ),
        if (revealed) ...[if (framed) const SizedBox(height: 4), child],
      ],
    );
  }
}

/// The line's width under which the control sits below the sentence.
const double _kStackBelow = 400;

String _reasonLabel(AppLocalizations l10n, PrCommentHiddenReason reason) =>
    switch (reason) {
      PrCommentHiddenReason.abuse => l10n.prHiddenCommentAbuse,
      PrCommentHiddenReason.offTopic => l10n.prHiddenCommentOffTopic,
      PrCommentHiddenReason.outdated => l10n.prHiddenCommentOutdated,
      PrCommentHiddenReason.resolved => l10n.prHiddenCommentResolved,
      PrCommentHiddenReason.duplicate => l10n.prHiddenCommentDuplicate,
      PrCommentHiddenReason.spam => l10n.prHiddenCommentSpam,
      PrCommentHiddenReason.lowQuality => l10n.prHiddenCommentLowQuality,
      PrCommentHiddenReason.other => l10n.prHiddenCommentOther,
    };
