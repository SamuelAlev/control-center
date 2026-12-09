import 'dart:async';

import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_domain/features/messaging/domain/entities/space_folder.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/conversations_sidebar_section.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_customize_dialog.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_delete_dialog.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_glyph.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_folder_share_dialog.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_adornments.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_row_layout.dart';
import 'package:control_center/features/messaging/presentation/widgets/space_sidebar_item.dart';
import 'package:control_center/features/messaging/providers/space_folder_providers.dart';
import 'package:control_center/features/shell/providers/shell_route_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

part 'space_folders_list_drag_row.dart';
part 'space_folders_list_folder_drag.dart';
part 'space_folders_list_folder_menu.dart';
part 'space_folders_list_folder_row.dart';
part 'space_folders_list_unfile_zone.dart';

typedef _SpaceDragData = ({String workspaceId, String spaceId});

/// Asks for a new folder's name and appearance, then creates it in the
/// workspace, private to this person, with [spaceIds] filed inside.
Future<void> showNewSpaceFolderDialog(
  BuildContext context,
  WidgetRef ref,
  String workspaceId, {
  required List<String> spaceIds,
}) async {
  final actions = ref.read(spaceFolderActionsProvider(workspaceId));
  final style = await showSpaceFolderStyleDialog(context, folder: null);
  if (style != null && context.mounted) {
    await runSpaceFolderAction(
      context,
      () => actions.create(
        name: style.name,
        icon: style.icon,
        color: style.color,
        spaceIds: spaceIds,
      ),
    );
  }
}

/// Renders human spaces in the workspace's folders, followed by unfiled
/// spaces, each group in the person's chosen order. The caller supplies its
/// existing row so the two sidebar layouts keep their own selection and
/// conversation treatment.
class SpaceFoldersList extends ConsumerStatefulWidget {
  /// Renders workspace folders and unfiled [spaces].
  const SpaceFoldersList({
    super.key,
    required this.workspaceId,
    required this.spaces,
    required this.spaceBuilder,
    this.filter = '',
  });

  /// Workspace whose folders are displayed.
  final String workspaceId;

  /// Visible, human-facing spaces.
  final List<Space> spaces;

  /// Builds the layout-specific row for one space.
  final Widget Function(Space space) spaceBuilder;

  /// Optional name filter applied by the contextual sidebar.
  final String filter;

  @override
  ConsumerState<SpaceFoldersList> createState() => _SpaceFoldersListState();
}

class _SpaceFoldersListState extends ConsumerState<SpaceFoldersList> {
  final Map<String, bool> _expanded = {};
  String? _draggingSpaceId;

  SpaceFolderActions get _actions =>
      ref.read(spaceFolderActionsProvider(widget.workspaceId));

  bool _isFiled(String spaceId) => ref
      .read(spaceFoldersProvider(widget.workspaceId))
      .any((folder) => folder.spaceIds.contains(spaceId));

  void _unfile(String spaceId) {
    if (_isFiled(spaceId)) {
      unawaited(
        runSpaceFolderAction(context, () => _actions.move(spaceId, null)),
      );
    }
  }

  Widget _draggableSpace(Space space, Map<String, Space> available) {
    final workspaceId = widget.workspaceId;
    return _DraggableSpaceRow(
      key: ValueKey(space.id),
      space: space,
      available: available,
      workspaceId: workspaceId,
      onDropOnSpace: (sourceId, targetId) =>
          unawaited(_createFolderFromDrop(sourceId, targetId)),
      onDragStarted: () {
        if (mounted && widget.workspaceId == workspaceId) {
          setState(() => _draggingSpaceId = space.id);
        }
      },
      onDragEnd: (details) {
        if (mounted &&
            widget.workspaceId == workspaceId &&
            _draggingSpaceId == space.id) {
          setState(() => _draggingSpaceId = null);
        }
        _unfileOnFreeDrop(details, space.id, workspaceId);
      },
      child: widget.spaceBuilder(space),
    );
  }

  Future<void> _createFolderFromDrop(String sourceId, String targetId) async {
    if (sourceId == targetId) {
      return;
    }
    final visible = {for (final space in widget.spaces) space.id};
    if (!visible.contains(sourceId) || !visible.contains(targetId)) {
      return;
    }
    await showNewSpaceFolderDialog(
      context,
      ref,
      widget.workspaceId,
      spaceIds: [targetId, sourceId],
    );
  }

  void _unfileOnFreeDrop(
    DraggableDetails details,
    String spaceId,
    String workspaceId,
  ) {
    if (details.wasAccepted || !mounted || workspaceId != widget.workspaceId) {
      return;
    }
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) {
      return;
    }
    // RTL carve-out: global pointer coordinates and viewport bounds are
    // physical geometry. Never unfile when dropping into the main pane.
    final origin = box.localToGlobal(Offset.zero);
    final position = details.offset;
    if (position.dx < origin.dx ||
        position.dx >= origin.dx + box.size.width ||
        position.dy < origin.dy ||
        position.dy >= MediaQuery.sizeOf(context).height) {
      return;
    }
    _unfile(spaceId);
  }

  @override
  void didUpdateWidget(covariant SpaceFoldersList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.workspaceId != widget.workspaceId) {
      _draggingSpaceId = null;
      _expanded.clear();
    }
  }

  /// A newly opened space must not be hidden behind a previously closed
  /// folder. A manual collapse of the currently selected folder still holds.
  void _revealRouteSpace(String? spaceId) {
    if (spaceId == null) {
      return;
    }
    final reopened = [
      for (final folder in ref.read(spaceFoldersProvider(widget.workspaceId)))
        if (folder.spaceIds.contains(spaceId) &&
            _expanded.containsKey(folder.folder.id))
          folder.folder.id,
    ];
    if (reopened.isNotEmpty) {
      setState(() => reopened.forEach(_expanded.remove));
    }
  }

  @override
  Widget build(BuildContext context) {
    // The route's space through a listener, not a watch: the list reacts to
    // a navigation only when it has a folder to reopen, and otherwise never
    // rebuilds for one.
    ref.listen<String?>(
      routeSpaceIdProvider((
        router: GoRouter.of(context),
        workspaceId: widget.workspaceId,
      )),
      (_, spaceId) => _revealRouteSpace(spaceId),
    );
    final workspaceId = widget.workspaceId;
    final layout = watchSpaceSidebarLayout(ref, workspaceId, widget.spaces);
    final pinned = ref.watch(
      spaceSidebarArrangementProvider(
        workspaceId,
      ).select((arrangement) => arrangement.pinnedFolderIds),
    );
    final filtering = widget.filter.trim().isNotEmpty;
    final available = {for (final space in widget.spaces) space.id: space};
    final drawnFolderIds = [
      for (final entry in layout.folders) entry.folder.folder.id,
    ];
    final children = <Widget>[];
    var draggingFiled = false;

    for (final (:folder, :spaces) in layout.folders) {
      // Only spaces this sidebar shows are drawn; an archived one keeps its
      // place in the folder and returns to it when restored.
      if (filtering && spaces.isEmpty) {
        continue;
      }
      final id = folder.folder.id;
      final expanded = _expanded[id] ?? true;
      draggingFiled =
          draggingFiled || spaces.any((space) => space.id == _draggingSpaceId);
      children.add(
        SpaceFolderBlock(
          key: ValueKey('folder-$id'),
          color: folder.folder.color,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _FolderReorder(
                workspaceId: workspaceId,
                folderId: id,
                name: folder.folder.name,
                pinned: pinned,
                drawn: drawnFolderIds,
                child: _FolderRow(
                  key: ValueKey(id),
                  view: folder,
                  hasSpaces: spaces.isNotEmpty,
                  available: available,
                  expanded: expanded,
                  pinned: pinned.contains(id),
                  drawnFolderIds: drawnFolderIds,
                  onToggle: () => setState(() => _expanded[id] = !expanded),
                  workspaceId: workspaceId,
                ),
              ),
              CcCollapsible(
                key: ValueKey('children-$id'),
                expanded: expanded || filtering,
                // Air under the last space, inside the collapse so a closed
                // folder stays as tall as its row. Outside the branch, so
                // the rail ends with the last card.
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: spaces.isEmpty ? 0 : AppSpacing.sm,
                  ),
                  child: CcSidebarBranch(
                    children: [
                      for (final space in spaces)
                        _draggableSpace(space, available),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    if (draggingFiled) {
      children.add(
        _UnfileDropZone(
          accepts: (data) =>
              data.workspaceId == widget.workspaceId &&
              available.containsKey(data.spaceId) &&
              _isFiled(data.spaceId),
          onUnfile: _unfile,
        ),
      );
    }
    for (final space in layout.unfiled) {
      children.add(_draggableSpace(space, available));
    }
    return children.isEmpty
        ? const SizedBox.shrink()
        : CcSidebarGroup(children: children);
  }
}
