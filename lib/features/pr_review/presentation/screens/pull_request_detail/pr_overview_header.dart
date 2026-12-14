part of 'pr_overview_tab.dart';

/// The Overview's top block: the sign-in notice, the title row, the
/// review/merge [actions] when the rail is not beside the conversation, then
/// the description, closed by a divider.
class _OverviewTop extends StatelessWidget {
  const _OverviewTop({
    super.key,
    required this.pr,
    required this.prRef,
    required this.canEdit,
    required this.actions,
  });

  final PullRequest pr;
  final PrRef prRef;
  final bool canEdit;
  final Widget? actions;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        PrSignInNotice(prRef: prRef),
        _OverviewHeader(pr: pr, prRef: prRef, canEdit: canEdit),
        ?actions,
        const SizedBox(height: 16),
        PrHeaderSection(pr: pr, prRef: prRef),
        const SizedBox(height: 24),
        const CcDivider(),
        const SizedBox(height: 20),
      ],
    );
  }
}

/// The Overview tab's top row: the (editable) PR title on the left and the
/// PR-level actions on the right. Wraps to two lines on narrow widths.
class _OverviewHeader extends StatelessWidget {
  const _OverviewHeader({
    required this.pr,
    required this.prRef,
    required this.canEdit,
  });

  final PullRequest pr;
  final PrRef prRef;
  final bool canEdit;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final title = EditablePrTitle(pr: pr, prRef: prRef, canEdit: canEdit);
        final actions = PrDetailActions(prRef: prRef);
        // Below ~560px the title + action cluster can't share a row without
        // squeezing; stack them instead.
        if (constraints.maxWidth < 560) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              title,
              const SizedBox(height: 12),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: actions,
              ),
            ],
          );
        }
        return Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: title),
            const SizedBox(width: 16),
            actions,
          ],
        );
      },
    );
  }
}
