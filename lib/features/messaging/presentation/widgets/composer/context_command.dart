/// The `/context` composer command: open the conversation's context window
/// as a tab.
///
/// Its own file because `local_slash_commands.dart` is already at its size
/// budget.
library;

import 'package:control_center/features/messaging/presentation/ide/editor/context_explorer_tab.dart';
import 'package:flutter/widgets.dart';

/// Opens the context explorer of this conversation's agent as an editor tab
/// beside it. A child conversation's window is its own: `/context` typed in
/// the child's tab opens the child's.
void handleContextCommand({
  required BuildContext context,
  required String spaceId,
  required String conversationId,
  required String workspaceId,
}) => openContextExplorer(
  context,
  workspaceId: workspaceId,
  spaceId: spaceId,
  conversationId: conversationId,
);
