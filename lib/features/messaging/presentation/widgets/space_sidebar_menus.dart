import 'dart:async';

import 'package:cc_domain/features/messaging/domain/value_objects/space_sidebar_arrangement.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/conversations_sidebar_section.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_glyph.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folders_list.dart';
import 'package:control_center/features/messaging/providers/space_folder_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The three ways a person orders the spaces of every sidebar group, the one
/// in use checked. Their own choice: it changes nothing for anyone else.
List<CcMenuItem> spaceSortMenuItems(
  BuildContext context,
  WidgetRef ref,
  String workspaceId,
) {
  final l10n = AppLocalizations.of(context);
  final current = ref.read(spaceSidebarArrangementProvider(workspaceId)).sort;
  return [
    CcMenuItem.section(l10n.spaceSortSection),
    for (final (sort, label) in [
      (SpaceSidebarSort.lastUserMessage, l10n.spaceSortLastUserMessage),
      (SpaceSidebarSort.createdAt, l10n.spaceSortCreatedAt),
      (SpaceSidebarSort.manual, l10n.spaceSortManual),
    ])
      CcMenuItem(
        label: label,
        selected: sort == current,
        onSelected: () => unawaited(
          runSpaceFolderAction(
            context,
            () => ref
                .read(spaceFolderActionsProvider(workspaceId))
                .setSort(
                  sort,
                  drawnOrder: readSpaceSidebarLayout(
                    ref,
                    workspaceId,
                  ).drawnOrder,
                ),
          ),
        ),
      ),
  ];
}

/// Moves a space one place up or down in its folder (or among the unfiled
/// ones), in this person's own order. The sidebar switches to the manual sort
/// that shows it, starting from what is on screen.
void moveSpaceInSidebar(
  BuildContext context,
  WidgetRef ref, {
  required String workspaceId,
  required String spaceId,
  required int delta,
}) {
  final layout = readSpaceSidebarLayout(ref, workspaceId);
  final group = layout.groupOf(spaceId);
  if (group == null) {
    return;
  }
  unawaited(
    runSpaceFolderAction(
      context,
      () => ref
          .read(spaceFolderActionsProvider(workspaceId))
          .moveSpace(
            spaceId,
            delta: delta,
            group: group.group,
            drawn: group.ids,
            drawnOrder: layout.drawnOrder,
          ),
    ),
  );
}

/// The header action that opens the sort menu.
class SpaceSortButton extends ConsumerStatefulWidget {
  /// Creates a [SpaceSortButton] for [workspaceId].
  const SpaceSortButton({super.key, required this.workspaceId});

  /// Workspace whose sidebar is sorted.
  final String workspaceId;

  @override
  ConsumerState<SpaceSortButton> createState() => _SpaceSortButtonState();
}

class _SpaceSortButtonState extends ConsumerState<SpaceSortButton> {
  final CcOverlayController _menu = CcOverlayController();

  @override
  void dispose() {
    _menu.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Rebuilt with the choice so the open menu's check follows it.
    ref.watch(
      spaceSidebarArrangementProvider(
        widget.workspaceId,
      ).select((arrangement) => arrangement.sort),
    );
    final l10n = AppLocalizations.of(context);
    return CcMenu(
      controller: _menu,
      toggleOnTargetTap: false,
      semanticLabel: l10n.spaceSortTooltip,
      targetAnchor: AlignmentDirectional.bottomEnd,
      followerAnchor: AlignmentDirectional.topEnd,
      minWidth: 200,
      items: spaceSortMenuItems(context, ref, widget.workspaceId),
      target: CcIconButton(
        icon: AppIcons.slidersHorizontal,
        size: CcButtonSize.sm,
        variant: CcButtonVariant.ghost,
        tooltip: l10n.spaceSortTooltip,
        onPressed: _menu.toggle,
      ),
    );
  }
}

/// Opens the menu of the spaces list's empty area at [position]: new folder
/// and new space. The sort lives in the header ([SpaceSortButton]) only.
void showSpaceSidebarEmptyMenu(
  BuildContext context,
  WidgetRef ref, {
  required String workspaceId,
  required Offset position,
}) {
  final l10n = AppLocalizations.of(context);
  showCcMenuAt(
    context: context,
    position: position,
    minWidth: 200,
    items: [
      CcMenuItem(
        label: l10n.newSpaceFolder,
        icon: AppIcons.folder,
        onSelected: () => unawaited(
          showNewSpaceFolderDialog(
            context,
            ref,
            workspaceId,
            spaceIds: const [],
          ),
        ),
      ),
      CcMenuItem(
        label: l10n.newSpace,
        icon: AppIcons.plus,
        onSelected: () =>
            unawaited(showNewSpaceDialog(context, ref, folderId: null)),
      ),
    ],
  );
}

/// Gives the empty parts of a space list their own context menu: new folder
/// and new space. The sort lives in the header ([SpaceSortButton]) only.
///
/// The menu's hit area sits behind [child], so a right-click on a row, which
/// has a menu of its own, never reaches it.
class SpaceSidebarContextArea extends ConsumerWidget {
  /// Creates a [SpaceSidebarContextArea].
  const SpaceSidebarContextArea({
    super.key,
    required this.workspaceId,
    required this.child,
  });

  /// Workspace the list belongs to.
  final String workspaceId;

  /// The list.
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            excludeFromSemantics: true,
            onSecondaryTapDown: (details) => showSpaceSidebarEmptyMenu(
              context,
              ref,
              workspaceId: workspaceId,
              position: details.globalPosition,
            ),
          ),
        ),
        child,
      ],
    );
  }
}
