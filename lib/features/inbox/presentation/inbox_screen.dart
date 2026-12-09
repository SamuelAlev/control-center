import 'package:cc_domain/features/pr_review/domain/usecases/classify_pr_inbox_use_case.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/forge/presentation/widgets/hidden_repos_notice.dart';
import 'package:control_center/features/forge/presentation/widgets/repo_access_banner.dart';
import 'package:control_center/features/inbox/presentation/models/inbox_attention_item.dart';
import 'package:control_center/features/inbox/presentation/widgets/inbox_attention_card.dart';
import 'package:control_center/features/inbox/presentation/widgets/inbox_empty_state.dart';
import 'package:control_center/features/inbox/presentation/widgets/inbox_hero_header.dart';
import 'package:control_center/features/inbox/presentation/widgets/inbox_pr_row.dart'
    show InboxRowMetrics;
import 'package:control_center/features/inbox/presentation/widgets/inbox_rail.dart';
import 'package:control_center/features/inbox/presentation/widgets/inbox_section_card.dart';
import 'package:control_center/features/inbox/providers/inbox_providers.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_filter/pr_filter_bar.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_filter/pr_filter_menu.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pull_request_list/pr_display_options_button.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pull_request_list/pr_list_shared.dart'
    show EmptyConfigState;
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_list_providers.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/service_status/presentation/widgets/github_degraded_banner.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/last_checked_provider.dart';
import 'package:control_center/shared/utils/repo_filters.dart';
import 'package:control_center/shared/widgets/page_wrapper.dart';
import 'package:control_center/shared/widgets/pinned_header_bleed_guard.dart';
import 'package:control_center/shared/widgets/refresh_control.dart';
import 'package:control_center/shared/widgets/scoped_shortcuts.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// The inbox: every pull request that involves
/// the operator, classified into fixed review-lifecycle sections — plus a
/// pinned attention strip for the non-PR items that block them (stuck agents,
/// failed syncs). A shader-backed hero heads the page (the inbox's earned
/// brand moment) with the filter, display
/// and refresh actions parked in its eyebrow row; below it a left rail
/// mirrors the sections with live counts and jumps
/// the list; the shared PR filter menu/bar (status, author, reviewers,
/// content, repo owner/name, dates, quick to review) and the shared display
/// options narrow the view.
class InboxScreen extends ConsumerStatefulWidget {
  /// Creates an [InboxScreen].
  const InboxScreen({super.key});

  @override
  ConsumerState<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends ConsumerState<InboxScreen> {
  /// Starts at the offset remembered for this workspace, so going back from
  /// a pull request lands where the operator left the list.
  late final ScrollController _scrollController;
  late final InboxScrollOffsets _scrollOffsets;

  /// The workspace whose offset the list is remembered under. The route keeps
  /// this State when the workspace changes, so it follows the active one.
  String? _workspaceId;

  /// The remembered offset this visit still owes the list. The controller's
  /// initial offset alone is not enough: the inbox is progressive, so the
  /// first laid-out list can be shorter than the one that was left (the open
  /// snapshot renders before the merged and reviewed overlays land) and the
  /// viewport clamps the offset to that shorter list for good. Held until the
  /// list is long enough to reach it, or the operator scrolls somewhere else.
  double? _pendingRestore;
  final Map<PrInboxSection, GlobalKey> _sectionKeys = {
    for (final s in PrInboxSection.values) s: GlobalKey(),
  };

  /// Attached to the pinned attention strip's box so its height can be
  /// measured: rail jumps and the scrollspy must reveal/measure section
  /// headers BELOW the strip, never hidden underneath it.
  final GlobalKey _attentionStripKey = GlobalKey();
  final CcOverlayController _filterMenuController = CcOverlayController();
  PrInboxSection? _railSelection;

  /// The distance below the viewport's top edge at which a section is
  /// considered "current". A small lead makes the rail switch to a section
  /// just as its card reaches the top, rather than a beat behind it.
  static const double _railActivationLead = 72;

  /// The section rail's fixed width.
  static const double _railWidth = 224;

  /// The body width below which the rail is dropped: with it, the list would
  /// fall under the rows' full column layout (the list's scrollbar inset and
  /// the card's two side borders come off its width first). The pinned
  /// section headers still name and collapse every section, so the list
  /// stands on its own.
  static const double _railBreakpoint =
      _railWidth +
      AppSpacing.xl +
      AppSpacing.md +
      2 +
      InboxRowMetrics.compactBelow;

  /// The fraction of the viewport occupied by the pinned attention strip
  /// (0 when it is absent), so a section "revealed at the top" lands just
  /// beneath the strip instead of behind it.
  double get _attentionStripFraction {
    if (!_scrollController.hasClients) {
      return 0;
    }
    final viewport = _scrollController.position.viewportDimension;
    final strip = _attentionStripKey.currentContext?.size?.height ?? 0;
    if (viewport <= 0 || strip <= 0) {
      return 0;
    }
    return strip / viewport;
  }

  /// Whether a manual refresh (server sweep + overlay refetch) is in flight,
  /// so the refresh icon spins for the whole fetch — the live open-list
  /// subscription itself never re-enters a loading state on a forced sweep.
  bool _refreshing = false;

  @override
  void initState() {
    super.initState();
    _workspaceId = ref.read(activeWorkspaceIdProvider);
    _scrollOffsets = ref.read(inboxScrollOffsetsProvider);
    final remembered = _scrollOffsets.of(_workspaceId);
    _pendingRestore = remembered > 0 ? remembered : null;
    _scrollController = ScrollController(initialScrollOffset: remembered);
    // The rail highlight tracks scroll position (scrollspy). A post-frame
    // sync sets the initial highlight once the list is laid out.
    _scrollController.addListener(_onScroll);
    _scheduleAfterLayout();
  }

  /// Remembers the offset as it changes rather than on the way out: by
  /// [dispose] the scroll view has already detached its position, and a
  /// teardown that drops the list first leaves nothing to read.
  void _onScroll() {
    final workspaceId = _workspaceId;
    // While a restore is still owed, the offset is the viewport's clamp to a
    // list that has not finished arriving, not where the operator was.
    if (workspaceId != null && _pendingRestore == null) {
      _scrollOffsets.remember(workspaceId, _scrollController.offset);
    }
    _syncRailToScroll();
  }

  /// Re-keys the remembered offset to [next] and owes the list that
  /// workspace's own offset, rather than carrying the previous one over.
  void _onWorkspaceChanged(String? next) {
    if (next == _workspaceId) {
      return;
    }
    _workspaceId = next;
    final remembered = _scrollOffsets.of(next);
    _pendingRestore = remembered > 0 ? remembered : null;
    if (remembered == 0) {
      // Jump after the frame: this runs from a provider notification, where
      // moving the list would notify its listeners mid-build.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _scrollController.hasClients) {
          _scrollController.jumpTo(0);
        }
      });
    }
    _scheduleAfterLayout();
  }

  /// Runs the layout-dependent syncs once the current frame has laid out.
  void _scheduleAfterLayout() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _applyPendingRestore();
      _syncRailToScroll();
    });
  }

  /// Moves to the offset this visit still owes, once the list can reach it.
  void _applyPendingRestore() {
    final target = _pendingRestore;
    if (target == null || !mounted || !_scrollController.hasClients) {
      return;
    }
    final position = _scrollController.position;
    if (position.maxScrollExtent < target) {
      return;
    }
    _pendingRestore = null;
    if (position.pixels != target) {
      position.jumpTo(target);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    _filterMenuController.dispose();
    super.dispose();
  }

  /// Recomputes which section the rail highlights from the current scroll
  /// geometry by measuring each present section card and delegating the
  /// decision to [resolveInboxRailSection].
  void _syncRailToScroll() {
    if (!mounted || !_scrollController.hasClients) {
      return;
    }
    final position = _scrollController.position;

    final revealOffsets = <PrInboxSection, double>{};
    for (final section in PrInboxSection.values) {
      final box = _sectionKeys[section]?.currentContext?.findRenderObject();
      if (box is! RenderBox || !box.attached) {
        continue;
      }
      revealOffsets[section] = RenderAbstractViewport.of(
        box,
      ).getOffsetToReveal(box, _attentionStripFraction).offset;
    }

    final active = resolveInboxRailSection(
      offset: position.pixels,
      maxScrollExtent: position.maxScrollExtent,
      revealOffsets: revealOffsets,
    );

    if (active != _railSelection) {
      setState(() => _railSelection = active);
    }
  }

  /// Forces an immediate server-side GitHub sweep and refetches the lazily
  /// loaded merged/reviewed overlays, spinning the refresh icon until every
  /// fetch settles.
  Future<void> _refresh() async {
    if (_refreshing) {
      return;
    }
    setState(() => _refreshing = true);
    try {
      await Future.wait([
        // The open list is live (server-pushed snapshots); this forces an
        // immediate server-side GitHub sweep instead of tearing down the
        // subscription.
        ref.read(prsByRepoProvider.notifier).forceRefresh(),
        ref.read(recentlyMergedPrsProvider.notifier).refreshNow(),
        ref.read(reviewedByMePrKeysProvider.notifier).refreshNow(),
      ]);
    } catch (_) {
      // Each surface keeps its last snapshot / shows its own error; the spin
      // just stops.
    } finally {
      if (mounted) {
        setState(() => _refreshing = false);
      }
    }
  }

  void _jumpTo(PrInboxSection section) {
    _pendingRestore = null;
    setState(() => _railSelection = section);
    final ctx = _sectionKeys[section]?.currentContext;
    if (ctx == null) {
      return;
    }
    Scrollable.ensureVisible(
      ctx,
      // Reveal below the pinned attention strip, not hidden underneath it.
      alignment: _attentionStripFraction,
      duration: CcMotion.resolve(context, CcMotion.moderate),
      curve: CcMotion.standard,
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final dataAsync = ref.watch(inboxDataProvider);
    final openState = ref.watch(prsByRepoProvider).value;
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    ref.listen(
      activeWorkspaceIdProvider,
      (_, next) => _onWorkspaceChanged(next),
    );
    final repos = forgeLinkedReposOf(
      workspaceId == null
          ? const AsyncData([])
          : ref.watch(reposForWorkspaceProvider(workspaceId)),
    );

    // Stamp freshness whenever the snapshot successfully (re)loads.
    ref.listen(prsByRepoProvider, (_, next) {
      if (next is AsyncData && !next.isLoading) {
        ref.read(lastCheckedProvider.notifier).stamp('inbox');
      }
    });

    // Re-sync the rail highlight once the list (re)builds with data — the
    // section cards it measures only exist after data resolves and their
    // geometry shifts as sections appear or disappear.
    ref.listen(inboxDataProvider, (_, next) {
      if (next.hasValue) {
        _scheduleAfterLayout();
      }
    });
    final lastChecked = ref.watch(
      lastCheckedProvider.select((m) => m['inbox']),
    );

    final isAuthed = openState?.authenticated ?? true;
    final attention = buildInboxAttentionItems(context, ref);

    return ScopedShortcuts(
      scope: '/inbox',
      bindings: {'inbox.open-filter': _filterMenuController.show},
      child: PageWrapper(
        // No header: the shader hero is the page header and carries the
        // actions (filter, display options, refresh) in its title row.
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            InboxHeroHeader(
              actions: [
                PrFilterButton(
                  scope: inboxFilterScope,
                  controller: _filterMenuController,
                ),
                const SizedBox(width: AppSpacing.xs),
                const PrDisplayOptionsButton(),
                const SizedBox(width: AppSpacing.xs),
                RefreshControl(
                  lastChecked: lastChecked,
                  // Every in-flight fetch spins the icon: `dataAsync.isLoading`
                  // is only the open list's INITIAL load — the server's
                  // pushed snapshot never re-enters it — so the live sweep
                  // flag and the merged/reviewed overlays' own loads are
                  // folded in explicitly.
                  isLoading:
                      dataAsync.isLoading ||
                      _refreshing ||
                      (openState?.sweeping ?? false) ||
                      ref.watch(recentlyMergedPrsProvider).isLoading ||
                      ref.watch(reviewedByMePrKeysProvider).isLoading,
                  onRefresh: _refresh,
                ),
              ],
            ),
            Expanded(
              child: _buildBody(
                l10n: l10n,
                dataAsync: dataAsync,
                isAuthed: isAuthed,
                hasRepos: repos.isNotEmpty,
                attention: attention,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBody({
    required AppLocalizations l10n,
    required AsyncValue<PrInboxData> dataAsync,
    required bool isAuthed,
    required bool hasRepos,
    required List<InboxAttentionItem> attention,
  }) {
    if (!isAuthed) {
      return EmptyConfigState(
        icon: AppIcons.gitPullRequest,
        message: l10n.connectForgeToLoadPrs,
        hint: l10n.connectForgeHint,
      );
    }
    if (dataAsync.hasError && dataAsync.value == null) {
      return Center(
        child: CcAlert(
          variant: CcAlertVariant.danger,
          title: l10n.failedToLoad,
          description: Text(dataAsync.error.toString()),
        ),
      );
    }
    final data = dataAsync.value;
    if (data == null) {
      return const Center(child: CcSpinner());
    }
    if (!hasRepos && data.isEmpty && attention.isEmpty) {
      return EmptyConfigState(
        icon: AppIcons.inbox,
        message: l10n.noRepositoriesConfigured,
        hint: l10n.addForgeRepoPrompt,
        action: CcButton(
          onPressed: () => GoRouter.of(
            context,
          ).go(settingsReposRoute(context.currentWorkspaceId!)),
          icon: AppIcons.settings,
          child: Text(l10n.repositoriesSettings),
        ),
      );
    }

    final counts = {
      for (final section in PrInboxSection.values)
        section: data.of(section).length,
    };

    // The sections with work, in enum order — the list renders only these.
    final presentSections = [
      for (final section in PrInboxSection.values)
        if (data.of(section).isNotEmpty) section,
    ];

    final filtersActive = ref.watch(
      inboxListFiltersProvider.select((f) => f.isActive),
    );
    final isEmpty = data.isEmpty && attention.isEmpty;
    final tokens = context.designSystem ?? DesignSystemTokens.light();

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // What the reader cannot see, on both branches: a short or empty
          // inbox is not "all caught up" while repositories are hidden.
          HiddenReposNotice(
            hidden: ref.watch(prsByRepoProvider).value?.hiddenRepos ?? const [],
          ),
          // Caveats over a list that HAS content ("this may be stale").
          // Suppressed on the empty branch, where the empty state already
          // makes the stronger claim ("this list may not be true") — one
          // screen never says it twice.
          if (!isEmpty) ...[
            const GitHubDegradedBanner(),
            RepoAccessBanner(
              issues:
                  ref.watch(prsByRepoProvider).value?.repoAccess ?? const [],
            ),
          ],
          // The active-filters bar (chips + "add filter"); renders nothing
          // while no filter is active, so the gap is gated too.
          if (filtersActive) ...[
            PrFilterBar(scope: inboxFilterScope),
            const SizedBox(height: AppSpacing.md),
          ],
          Expanded(
            child: isEmpty
                // Nothing to review: the rail has no counts to mirror, so the
                // empty state takes the full width alone. It only claims "all
                // caught up" when the emptiness is trustworthy — a GitHub
                // outage, a suspended App install, or an unresolved viewer
                // identity empties the inbox identically, and [InboxEmptyState]
                // says so instead.
                ? const InboxEmptyState()
                : LayoutBuilder(
                    builder: (context, constraints) => Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (constraints.maxWidth >= _railBreakpoint) ...[
                          SizedBox(
                            width: _railWidth,
                            child: InboxRail(
                              counts: counts,
                              selected: _railSelection,
                              onSelect: _jumpTo,
                            ),
                          ),
                          const SizedBox(width: AppSpacing.xl),
                        ],
                        Expanded(
                          // Keyed so the list keeps its element (scroll view,
                          // collapse animations) when the rail comes or goes
                          // and shifts it to another child index.
                          key: const ValueKey('inbox-list'),
                          // The bottom spacing sits OUTSIDE the scroll view
                          // (as margin, not padding): inside, it would stretch
                          // the scroll viewport — and with it the scrollbar
                          // track — past the last card to the window edge.
                          // Outside, the viewport ends at the last card.
                          child: Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.xl,
                            ),
                            // Trailing edge only: the attention strip and the
                            // section headers are PINNED, so a leading fade
                            // would dim chrome that is not scrolling — the same
                            // false "there is more above" signal the hint exists
                            // to avoid.
                            child: CcScrollArea(
                              fadeStart: false,
                              child: _RestoreWatch(
                                // The list changed size (rows arrived, a
                                // section opened): the owed offset may be
                                // reachable now.
                                onMetricsChanged: _scheduleAfterLayout,
                                // The operator moved the list themselves, so
                                // the old position is no longer owed.
                                onUserScroll: () => _pendingRestore = null,
                                child: CustomScrollView(
                                  // Exact scroll restoration (PRD 19 §8) comes
                                  // from the controller's initial offset (see
                                  // [inboxScrollOffsetsProvider]); this key only
                                  // covers rebuilds within one inbox route.
                                  key: const PageStorageKey('inbox-sections'),
                                  controller: _scrollController,
                                  // Every section is a pinned header plus an atomic
                                  // body sliver, so each sliver always reports its
                                  // real extent. The old single SliverList
                                  // estimated the total from the average height of
                                  // its VISIBLE children — with 12px spacers, 42px
                                  // headers and 1000px cards in one list, that
                                  // estimate swung as they scrolled through the
                                  // window and the desktop scrollbar's thumb
                                  // visibly grew and shrank.
                                  slivers: [
                                    SliverPadding(
                                      // The trailing inset keeps the cards (and
                                      // their age column) clear of the overlaying
                                      // scrollbar, which follows the ambient
                                      // directionality.
                                      padding: const EdgeInsetsDirectional.only(
                                        end: AppSpacing.md,
                                      ),
                                      sliver: SliverMainAxisGroup(
                                        slivers: [
                                          if (attention.isNotEmpty)
                                            // The attention strip is PINNED
                                            // (PRD 19 §7): it never scrolls away;
                                            // section headers pin beneath it. The
                                            // 12px gap under the card is part of
                                            // the pinned block and painted with
                                            // the page canvas, so rows sliding
                                            // underneath are covered instead of
                                            // peeking through above the next
                                            // pinned header.
                                            PinnedHeaderSliver(
                                              // Guarded like the section headers:
                                              // it too pins over scrolling rows, so
                                              // it too can leave a partial device
                                              // pixel uncovered at its top edge.
                                              child: PinnedHeaderBleedGuard(
                                                child: Container(
                                                  key: _attentionStripKey,
                                                  color: tokens.canvas,
                                                  padding:
                                                      const EdgeInsets.only(
                                                        bottom: AppSpacing.md,
                                                      ),
                                                  child: InboxAttentionCard(
                                                    items: attention,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          // Empty sections render no card at all —
                                          // the rail is the always-complete map;
                                          // the list shows only work. Spacers sit
                                          // BETWEEN cards only, so the viewport
                                          // ends at the last card's bottom edge.
                                          for (
                                            var i = 0;
                                            i < presentSections.length;
                                            i++
                                          ) ...[
                                            InboxSectionCard(
                                              section: presentSections[i],
                                              items: data.of(
                                                presentSections[i],
                                              ),
                                              headerKey:
                                                  _sectionKeys[presentSections[i]],
                                            ),
                                            if (i < presentSections.length - 1)
                                              const SliverToBoxAdapter(
                                                child: SizedBox(
                                                  height: AppSpacing.md,
                                                ),
                                              ),
                                          ],
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

/// Reports the two events that settle an owed scroll restore: the list
/// changing size, and the operator scrolling it themselves (drag, wheel or
/// trackpad). Neither notification is consumed, so the scroll area above
/// still sees them.
class _RestoreWatch extends StatelessWidget {
  const _RestoreWatch({
    required this.onMetricsChanged,
    required this.onUserScroll,
    required this.child,
  });

  final VoidCallback onMetricsChanged;
  final VoidCallback onUserScroll;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return NotificationListener<ScrollMetricsNotification>(
      onNotification: (notification) {
        if (notification.depth == 0) {
          onMetricsChanged();
        }
        return false;
      },
      child: NotificationListener<UserScrollNotification>(
        onNotification: (notification) {
          if (notification.depth == 0 &&
              notification.direction != ScrollDirection.idle) {
            onUserScroll();
          }
          return false;
        },
        child: child,
      ),
    );
  }
}

/// Scroll-spy decision for the inbox rail: the deepest section whose card has
/// crossed the activation line, pinned to the last section at the very bottom
/// and to the first section while scrolled above the topmost card.
///
/// [revealOffsets] maps each PRESENT section (in enum order) to the scroll
/// offset that would reveal its card's top edge. The bottom pin is gated on
/// [offset] > 0: when the whole list fits in the viewport
/// (`maxScrollExtent` == 0), top == bottom and an ungated pin would highlight
/// the LAST section while the operator is still at the top.
@visibleForTesting
PrInboxSection? resolveInboxRailSection({
  required double offset,
  required double maxScrollExtent,
  required Map<PrInboxSection, double> revealOffsets,
  double activationLead = _InboxScreenState._railActivationLead,
}) {
  PrInboxSection? firstPresent;
  PrInboxSection? lastPresent;
  PrInboxSection? active;

  for (final section in PrInboxSection.values) {
    final revealOffset = revealOffsets[section];
    if (revealOffset == null) {
      continue;
    }
    firstPresent ??= section;
    lastPresent = section;
    if (revealOffset <= offset + activationLead) {
      active = section;
    }
  }

  // At the end of the list the last section may be too short to ever reach
  // the top on its own; pin it so hitting the bottom always lands on it.
  if (lastPresent != null &&
      offset > 0 &&
      offset >= maxScrollExtent - activationLead) {
    active = lastPresent;
  }
  // Above the first card (e.g. viewing the attention strip) keep the first
  // section highlighted rather than clearing the rail.
  return active ?? firstPresent;
}
