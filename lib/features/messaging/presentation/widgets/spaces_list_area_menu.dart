import 'package:control_center/features/messaging/presentation/widgets/space_sidebar_menus.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Gives the whole scrolling area of the global sidebar's spaces list its
/// context menu (new folder, new space, sort), the empty space below the last
/// row included.
///
/// It listens from above the rows and acts on the release of a right-click,
/// so it only opens when nothing under the pointer claimed that click: a
/// space or folder row keeps its own menu.
class SpacesListAreaMenu extends ConsumerWidget {
  /// Creates a [SpacesListAreaMenu].
  const SpacesListAreaMenu({
    super.key,
    required this.workspaceId,
    required this.child,
  });

  /// Workspace the list belongs to.
  final String workspaceId;

  /// The scrolling list.
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) => GestureDetector(
    behavior: HitTestBehavior.translucent,
    excludeFromSemantics: true,
    onSecondaryTapUp: (details) => showSpaceSidebarEmptyMenu(
      context,
      ref,
      workspaceId: workspaceId,
      position: details.globalPosition,
    ),
    child: child,
  );
}
