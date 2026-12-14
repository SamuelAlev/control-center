import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_rail_tree.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_reviewer_badges.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Whether [r] is a bot/app reviewer — the one predicate the rail groups by,
/// read from the forge's own account type (see [PrUserReviewer.isBot]).
bool isAgentReviewer(PrReviewer r) => r is PrUserReviewer && r.isBot;

/// A group's verdict in one glyph: a change request outweighs everything, an
/// outstanding request keeps the group waiting (never "approved" while anyone
/// still has to look), then an approval, then comments.
PrReviewSubmissionState rollUpReviewStates(
  Iterable<PrReviewSubmissionState> states,
) {
  var pending = false;
  var approved = false;
  for (final state in states) {
    switch (state) {
      case PrReviewSubmissionState.changesRequested:
        return PrReviewSubmissionState.changesRequested;
      case PrReviewSubmissionState.pending:
        pending = true;
      case PrReviewSubmissionState.approved:
        approved = true;
      case PrReviewSubmissionState.commented:
        break;
    }
  }
  if (pending) {
    return PrReviewSubmissionState.pending;
  }
  return approved
      ? PrReviewSubmissionState.approved
      : PrReviewSubmissionState.commented;
}

/// The rail's reviewers split into "People" (people and teams) and "Agents"
/// (bots and apps), each a tree group whose circle carries the group's
/// rolled-up verdict. A group with no members is left out. [reviewers] arrive
/// already ordered; each group keeps that order.
class PrReviewersTree extends StatelessWidget {
  /// Creates a [PrReviewersTree].
  const PrReviewersTree({
    super.key,
    required this.reviewers,
    required this.rowBuilder,
  });

  /// The reviewers, in display order.
  final List<PrReviewer> reviewers;

  /// Builds one reviewer's row.
  final Widget Function(PrReviewer reviewer) rowBuilder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final people = [
      for (final r in reviewers)
        if (!isAgentReviewer(r)) r,
    ];
    final agents = [
      for (final r in reviewers)
        if (isAgentReviewer(r)) r,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        if (people.isNotEmpty)
          _ReviewerGroup(
            key: const ValueKey('reviewers-people'),
            label: l10n.usersSectionLabel,
            members: people,
            rowBuilder: rowBuilder,
          ),
        if (agents.isNotEmpty)
          _ReviewerGroup(
            key: const ValueKey('reviewers-agents'),
            label: l10n.agents,
            members: agents,
            rowBuilder: rowBuilder,
          ),
      ],
    );
  }
}

class _ReviewerGroup extends StatelessWidget {
  const _ReviewerGroup({
    super.key,
    required this.label,
    required this.members,
    required this.rowBuilder,
  });

  final String label;
  final List<PrReviewer> members;
  final Widget Function(PrReviewer reviewer) rowBuilder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = rollUpReviewStates(members.map((r) => r.state));
    final stateLabel = PrReviewerStateDot.labelFor(state, l10n);
    return PrRailTreeGroup(
      tooltip: stateLabel,
      leading: ExcludeSemantics(
        child: PrReviewerStateDot(state: state, showTooltip: false),
      ),
      label: Semantics(
        container: true,
        header: true,
        label: '$label, $stateLabel',
        child: ExcludeSemantics(child: Text(label)),
      ),
      children: [for (final r in members) rowBuilder(r)],
    );
  }
}
