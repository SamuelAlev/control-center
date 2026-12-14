import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/providers/review_filter_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Collapsible kind and status filters that head the review's findings.
///
/// Starts collapsed so the findings sit directly under one quiet bar; surfaces
/// the active filter count and a one-tap clear when any filter is applied.
/// Reads and writes the space's filter providers itself, so the bar and the
/// list it heads can never disagree about what is showing.
class ReviewFindingsFilters extends ConsumerStatefulWidget {
  /// Creates a [ReviewFindingsFilters].
  const ReviewFindingsFilters({super.key, required this.spaceId});

  /// Review space id whose filter state this section updates.
  final String spaceId;

  @override
  ConsumerState<ReviewFindingsFilters> createState() =>
      _ReviewFindingsFiltersState();
}

class _ReviewFindingsFiltersState extends ConsumerState<ReviewFindingsFilters> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final kinds = ref.watch(reviewKindFilterProvider(widget.spaceId));
    final statuses = ref.watch(reviewStatusFilterProvider(widget.spaceId));
    final activeCount = kinds.length + statuses.length;

    return ColoredBox(
      color: tokens.bgSecondary,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: CcTappable(
                  onPressed: () => setState(() => _expanded = !_expanded),
                  semanticLabel: l10n.reviewFilters,
                  builder: (context, states) => ColoredBox(
                    color: states.contains(WidgetState.hovered)
                        ? Color.alphaBlend(tokens.hover, tokens.bgSecondary)
                        : tokens.bgSecondary,
                    child: Padding(
                      padding: const EdgeInsetsDirectional.fromSTEB(
                        AppSpacing.md,
                        AppSpacing.sm,
                        AppSpacing.xs,
                        AppSpacing.sm,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            AppIcons.listFilter,
                            size: 13,
                            color: activeCount > 0
                                ? tokens.fgBrandPrimary
                                : tokens.textTertiary,
                          ),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            l10n.reviewFilters,
                            style: CcTypography.label.copyWith(
                              color: tokens.textSecondary,
                            ),
                          ),
                          if (activeCount > 0) ...[
                            const SizedBox(width: AppSpacing.xs),
                            CcBadge(
                              label: '$activeCount',
                              variant: CcBadgeVariant.brand,
                            ),
                          ],
                          const Spacer(),
                          Icon(
                            _expanded
                                ? AppIcons.chevronUp
                                : AppIcons.chevronDown,
                            size: 13,
                            color: tokens.textTertiary,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              if (activeCount > 0)
                Padding(
                  padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
                  child: CcButton(
                    size: CcButtonSize.sm,
                    variant: CcButtonVariant.ghost,
                    onPressed: () {
                      ref
                              .read(
                                reviewKindFilterProvider(
                                  widget.spaceId,
                                ).notifier,
                              )
                              .state =
                          const {};
                      ref
                              .read(
                                reviewStatusFilterProvider(
                                  widget.spaceId,
                                ).notifier,
                              )
                              .state =
                          const {};
                    },
                    child: Text(l10n.reviewClearFilters),
                  ),
                ),
            ],
          ),
          CcCollapsible(
            expanded: _expanded,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(
                AppSpacing.md,
                AppSpacing.xs,
                AppSpacing.md,
                AppSpacing.md,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.reviewFilterKind,
                    style: CcTypography.label.copyWith(
                      color: tokens.textTertiary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final kind in ReviewNodeKind.values)
                        if (kind != ReviewNodeKind.ticket)
                          _FilterToggle(
                            label: _kindLabel(l10n, kind),
                            active: kinds.contains(kind),
                            onTap: () => ref
                                .read(
                                  reviewKindFilterProvider(
                                    widget.spaceId,
                                  ).notifier,
                                )
                                .update((s) => _toggled(s, kind)),
                          ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.reviewFilterStatus,
                    style: CcTypography.label.copyWith(
                      color: tokens.textTertiary,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      for (final status in [
                        ReviewNodeStatus.open,
                        ReviewNodeStatus.consensusReady,
                        ReviewNodeStatus.resolved,
                      ])
                        _FilterToggle(
                          label: _statusLabel(l10n, status),
                          active: statuses.contains(status),
                          onTap: () => ref
                              .read(
                                reviewStatusFilterProvider(
                                  widget.spaceId,
                                ).notifier,
                              )
                              .update((s) => _toggled(s, status)),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Set<T> _toggled<T>(Set<T> current, T value) => current.contains(value)
      ? ({...current}..remove(value))
      : {...current, value};

  String _kindLabel(AppLocalizations l10n, ReviewNodeKind kind) =>
      switch (kind) {
        ReviewNodeKind.bug => l10n.reviewKindBug,
        ReviewNodeKind.suggestion => l10n.reviewKindSuggestion,
        ReviewNodeKind.recommendation => l10n.reviewKindRecommendation,
        ReviewNodeKind.question => l10n.reviewKindQuestion,
        ReviewNodeKind.ticket => l10n.reviewKindTicket,
      };

  String _statusLabel(AppLocalizations l10n, ReviewNodeStatus status) =>
      switch (status) {
        ReviewNodeStatus.open => l10n.openStatus,
        ReviewNodeStatus.consensusReady => l10n.consensus,
        ReviewNodeStatus.resolved => l10n.resolved,
        ReviewNodeStatus.dismissed => l10n.dismissed,
      };
}

class _FilterToggle extends StatelessWidget {
  const _FilterToggle({
    required this.label,
    required this.active,
    required this.onTap,
  });

  final String label;
  final bool active;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Semantics(
      selected: active,
      child: CcTappable(
        onPressed: onTap,
        semanticLabel: label,
        builder: (context, states) => DecoratedBox(
          decoration: BoxDecoration(
            color: active
                ? Color.alphaBlend(tokens.hoverStrong, tokens.bgSecondary)
                : (states.contains(WidgetState.hovered)
                      ? Color.alphaBlend(tokens.hover, tokens.bgSecondary)
                      : tokens.bgPrimary),
            border: Border.all(
              color: active ? tokens.fgBrandPrimary : tokens.borderSecondary,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.sm,
              vertical: 3,
            ),
            child: Text(
              label,
              style: CcTypography.caption.copyWith(
                color: active ? tokens.fgBrandPrimary : tokens.textSecondary,
                height: 1.2,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
