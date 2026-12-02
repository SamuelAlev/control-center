import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folders_list.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_route_selection.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_sidebar_group.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_sidebar_item.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/space_folder_providers.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/relative_time.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

part 'conversations_sidebar_archived.dart';
part 'conversations_sidebar_create_dialog.dart';

/// The space list rendered inline in the global app sidebar: the empty hint,
/// the folders and space rows, and the collapsed agent-peer section. Its
/// heading is [SpacesSidebarHeader], which the sidebar holds above the
/// scrolling list so the actions never scroll away. A separate consumer so
/// space watches rebuild only this group, not the Work/Team/Knowledge groups.
///
/// Tapping a row navigates to that space ([spaceRoute]); the URL is the
/// source of truth for the open space, so the row's active highlight follows
/// the route's `:spaceId` and clears the moment the user navigates away. Each
/// row reads that highlight itself ([watchRouteSpaceSelected]): this section
/// does not depend on the route at all, so a navigation never rebuilds it.
class ConversationsSidebarSection extends ConsumerStatefulWidget {
  /// Creates a [ConversationsSidebarSection].
  const ConversationsSidebarSection({super.key});

  @override
  ConsumerState<ConversationsSidebarSection> createState() =>
      _ConversationsSidebarSectionState();
}

class _ConversationsSidebarSectionState
    extends ConsumerState<ConversationsSidebarSection> {
  /// The row last built for each space. A list change (a reorder when another
  /// space gets a message, a rename) hands the framework the SAME widget for
  /// every space whose rendered fields did not change, so those cards are
  /// skipped instead of rebuilt.
  final Map<String, SpaceSidebarGroup> _rows = {};

  SpaceSidebarGroup _row(Space space) {
    final cached = _rows[space.id];
    if (cached != null && sameSidebarSpace(cached.space, space)) {
      return cached;
    }
    return _rows[space.id] = SpaceSidebarGroup(
      key: ValueKey(space.id),
      space: space,
    );
  }

  @override
  Widget build(BuildContext context) {
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    // Value-stable: re-emits only when a rendered field or the order of the
    // visible spaces changes, not on every message that bumps `updatedAt`.
    final spaces = workspaceId != null
        ? ref.watch(workspaceVisibleSpacesProvider(workspaceId))
        : ref.watch(visibleSpacesProvider);
    final l10n = AppLocalizations.of(context);

    // Partition by kind: human/system conversations stay in the main section
    // with their unread signals; agent↔agent DMs move to a separate, collapsed,
    // muted section so agent chatter never touches the human unread counts.
    final humanSpaces = spaces.where((c) => !c.kind.isAgentPeer).toList();
    final agentSpaces = spaces.where((c) => c.kind.isAgentPeer).toList();
    final humanIds = {for (final space in humanSpaces) space.id};
    _rows.removeWhere((id, _) => !humanIds.contains(id));

    // A plain column, not a shrink-wrapped ListView: inside the sidebar's own
    // scrolling list a nested viewport only adds a layout pass over each row.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        // No heading here: [SpacesSidebarHeader] sits above the scroll area.
        CcSidebarGroup(
          children: [
            if (humanSpaces.isEmpty) _EmptyHint(text: l10n.noSpacesYet),
            if (workspaceId != null)
              SpaceFoldersList(
                workspaceId: workspaceId,
                spaces: humanSpaces,
                spaceBuilder: _row,
              )
            else
              for (final space in humanSpaces) _row(space),
          ],
        ),
        // The sections carry no edge padding (so the list meets the sidebar's
        // hairlines flush), so the air between them is added here.
        if (agentSpaces.isNotEmpty) ...[
          AppSpacing.vGapSm,
          _SidebarSection(
            label: l10n.agentsSectionLabel,
            initiallyExpanded: false,
            children: [
              for (final space in agentSpaces)
                RouteSpaceSidebarItem(
                  key: ValueKey(space.id),
                  space: space,
                  muted: true,
                ),
            ],
          ),
        ],
      ],
    );
  }
}

/// The heading of the sidebar's space list: the "Spaces" label with the
/// archive, new folder and new space actions. The sidebar holds it above the
/// scrolling [ConversationsSidebarSection], so it stays put while the list
/// scrolls under it.
class SpacesSidebarHeader extends ConsumerWidget {
  /// Creates a [SpacesSidebarHeader].
  const SpacesSidebarHeader({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    final l10n = AppLocalizations.of(context);
    return _SectionHeader(
      label: l10n.spaces,
      action: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          // The archive sits LEFT of the `+`: shelving a space is the
          // quieter, less frequent act, so it takes the outer slot and
          // never pushes the creation affordance around.
          CcIconButton(
            icon: AppIcons.archive,
            size: CcButtonSize.sm,
            variant: CcButtonVariant.ghost,
            tooltip: l10n.archivedSpaces,
            onPressed: () => showArchivedSpacesDialog(context),
          ),
          CcIconButton(
            icon: AppIcons.folder,
            size: CcButtonSize.sm,
            variant: CcButtonVariant.ghost,
            tooltip: l10n.newSpaceFolder,
            onPressed: workspaceId == null
                ? null
                : () => showNewSpaceFolderDialog(context, ref, workspaceId),
          ),
          CcIconButton(
            icon: AppIcons.plus,
            size: CcButtonSize.sm,
            variant: CcButtonVariant.ghost,
            tooltip: l10n.newSpace,
            onPressed: () => showNewSpaceDialog(context, ref),
          ),
        ],
      ),
    );
  }
}

/// A collapsible sidebar section: a [_SectionHeader] whose label and rotating
/// chevron toggle its [children] (the agent-peer list starts collapsed).
///
/// [CcSidebarGroup] renders the same eyebrow + chevron treatment when
/// `collapsible`, but has no slot for a trailing action, so the header is
/// composed here (matching the group's eyebrow styling) and a [CcCollapsible]
/// gates a label-less [CcSidebarGroup] holding the items.
class _SidebarSection extends StatefulWidget {
  const _SidebarSection({
    required this.label,
    required this.children,
    this.initiallyExpanded = true,
  });

  final String label;
  final List<Widget> children;
  final bool initiallyExpanded;

  @override
  State<_SidebarSection> createState() => _SidebarSectionState();
}

class _SidebarSectionState extends State<_SidebarSection> {
  late bool _expanded = widget.initiallyExpanded;

  void _toggle() => setState(() => _expanded = !_expanded);

  @override
  Widget build(BuildContext context) {
    // No vertical padding of its own: its edges meet the hairlines above and
    // below, each of which already carries [AppSpacing.xs]. Air BETWEEN
    // stacked sections is the caller's to add.
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        _SectionHeader(
          label: widget.label,
          expanded: _expanded,
          onToggle: _toggle,
        ),
        // Once open, CcCollapsible follows the group's height directly, so a
        // card changing height inside never re-animates.
        CcCollapsible(
          expanded: _expanded,
          child: CcSidebarGroup(children: widget.children),
        ),
      ],
    );
  }
}

/// The eyebrow header of a sidebar section: a label with an optional trailing
/// [action].
///
/// With [onToggle], the label and a rotating chevron toggle the section.
/// Without it (Spaces, which stays open) the label is plain text and there is
/// no caret.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.label,
    this.action,
    this.expanded = true,
    this.onToggle,
  });

  final String label;
  final Widget? action;

  /// Whether the section this heads is open. Only read with [onToggle].
  final bool expanded;

  /// Toggles the section; null when it does not collapse.
  final VoidCallback? onToggle;

  @override
  Widget build(BuildContext context) {
    final color = context.designSystem?.textTertiary;
    final onToggle = this.onToggle;
    final labelText = Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: CcTypography.label.copyWith(color: color),
    );
    // While the sidebar's width animates the header (label + `+` + chevron)
    // fades out — kept in the layout so the section height never jumps — and
    // stops taking taps. The item bodies below fade their own labels.
    final transitioning = CcSidebarScope.transitioningOf(context) ?? false;
    return AnimatedOpacity(
      opacity: transitioning ? 0 : 1,
      duration: CcMotion.fast,
      curve: CcMotion.standard,
      child: IgnorePointer(
        ignoring: transitioning,
        child: Padding(
          padding: const EdgeInsetsDirectional.only(start: 10),
          child: Row(
            children: [
              // A collapsible section's label is a wide hit target for the
              // toggle. Spaces is not: the label is text, and the trailing
              // action sits beside it with no caret.
              Expanded(
                child: onToggle != null
                    ? CcTappable(
                        onPressed: onToggle,
                        borderRadius: AppRadii.brSm,
                        semanticLabel: label,
                        semanticExpanded: expanded,
                        // Already the button's name.
                        builder: (context, states) =>
                            ExcludeSemantics(child: labelText),
                      )
                    : labelText,
              ),
              // While transitioning the trailing widgets leave the layout too
              // (the faded header keeps only its ellipsizing label): the `+`
              // action and chevron are fixed-width and would overflow the
              // narrowing row.
              if (action != null && !transitioning) action!,
              if (onToggle != null && !transitioning)
                _SectionChevron(
                  expanded: expanded,
                  onToggle: onToggle,
                  color: color,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// The rotating disclosure chevron trailing a collapsible [_SectionHeader]. Tapping
/// it toggles the section — a sibling affordance to the tappable label — and it
/// rotates to point right when collapsed, matching the Tickets accordion and
/// [CcSidebarGroup]'s collapsible header.
///
/// The hit box is [kCcSidebarItemExtent] so the chevron shares the same 32px
/// slot as the archive/`+` [CcIconButton]s beside it — otherwise the 14px
/// glyph with a 4px pad sits tighter against the plus than the plus sits
/// against the archive.
class _SectionChevron extends StatelessWidget {
  const _SectionChevron({
    required this.expanded,
    required this.onToggle,
    required this.color,
  });

  final bool expanded;
  final VoidCallback onToggle;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    // A second pointer target for the toggle the label already offers to the
    // keyboard and to assistive technology.
    return ExcludeSemantics(
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onToggle,
          child: SizedBox(
            width: kCcSidebarItemExtent,
            height: kCcSidebarItemExtent,
            child: Center(
              child: AnimatedRotation(
                duration: CcMotion.resolveToggle(context, CcMotion.moderate),
                curve: CcMotion.standard,
                turns: expanded ? 0 : -0.25,
                child: Icon(AppIcons.chevronDown, size: 14, color: color),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Opens the "New space" dialog, creates the space (with zero or more
/// agents) and navigates to it.
Future<void> showNewSpaceDialog(BuildContext context, WidgetRef ref) async {
  // The route's `:workspaceId` is the source of truth — read it directly so the
  // new space always lands in the workspace the user is viewing, never a
  // stale/lagging `activeWorkspaceIdProvider` value. (We're inside the workspace
  // shell here, so the param is always present.) Read through the router, not
  // `GoRouterState`: that lookup would subscribe the sidebar to every later
  // navigation.
  final workspaceId = routeWorkspaceIdOf(context)!;
  // A bare `ref.read(...future)` adds no listener, and Riverpod pauses an
  // unlistened provider — so on a screen that doesn't already watch these
  // streams the future never resolved and the `+` did nothing until some
  // other screen subscribed. Hold a listener across the awaits.
  final agentsSub = ref.listenManual(
    workspaceAgentsProvider(workspaceId),
    (_, _) {},
  );
  final reposSub = ref.listenManual(
    reposForWorkspaceProvider(workspaceId),
    (_, _) {},
  );
  final List<Agent> agents;
  final List<Repo> repos;
  try {
    agents = await ref.read(workspaceAgentsProvider(workspaceId).future);
    repos = await ref.read(reposForWorkspaceProvider(workspaceId).future);
  } finally {
    agentsSub.close();
    reposSub.close();
  }
  if (!context.mounted) {
    return;
  }
  // Read before the dialog: creating the space can rebuild the sidebar under
  // this ref.
  final folders = ref.read(spaceFoldersProvider(workspaceId));
  final lastFolderId = ref.read(lastSpaceFolderProvider(workspaceId));
  final folderActions = ref.read(spaceFolderActionsProvider(workspaceId));
  final service = ref.read(messagingServiceProvider);
  final result = await showCcDialog<_SpaceSpec>(
    context: context,
    presentation: CcDialogPresentation.immediate,
    builder: (_) => _CreateSpaceDialog(
      agents: agents,
      repos: repos,
      folders: folders,
      initialFolderId: lastFolderId,
    ),
  );
  if (result == null || result.name.isEmpty) {
    return;
  }

  final space = await service.createSpace(
    workspaceId,
    result.name,
    result.agentIds,
    repoIds: result.repoIds,
  );
  // Opened from the global sidebar: surface the new conversation. The URL is
  // the source of truth, so navigation drives the selection.
  if (context.mounted) {
    GoRouter.of(context).go(spaceRoute(workspaceId, space.id));
  }
  // Without folders the dialog offered no choice, so there is nothing to file
  // or remember.
  if (folders.isEmpty) {
    return;
  }
  final folderId = result.folderId;
  if (folderId != null) {
    await folderActions.move(space.id, folderId);
  }
  if (folderId != lastFolderId) {
    await folderActions.rememberLast(folderId);
  }
}

class _EmptyHint extends StatelessWidget {
  const _EmptyHint({required this.text});
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
      child: Text(
        text,
        style: CcTypography.caption.copyWith(
          color: context.designSystem?.textTertiary,
        ),
      ),
    );
  }
}
