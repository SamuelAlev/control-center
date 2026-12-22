import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/context_explorer_pane.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/messaging_tab_kinds.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/editor/editor_tab.dart';
import 'package:control_center/shared/editor/editor_tab_opener.dart';
import 'package:flutter/widgets.dart';

/// Builds the editor tab that hosts the context explorer for one
/// conversation. Re-opening the same conversation
/// refocuses its tab; another conversation gets its own inspection.
EditorTab contextExplorerTab({
  required String workspaceId,
  required String spaceId,
  required String conversationId,
  required String label,
}) => EditorTab(
  kind: MessagingTabKinds.contextExplorer,
  label: label,
  icon: MessagingTabKinds.iconFor(MessagingTabKinds.contextExplorer),
  dedupKey: 'contextExplorer:$spaceId:$conversationId',
  // The workspace rides along so a restored layout can be checked against the
  // active workspace before it renders (the same guard the artifact tab makes).
  args: {
    'workspaceId': workspaceId,
    'spaceId': spaceId,
    'conversationId': conversationId,
  },
);

/// Opens the context explorer for ([spaceId], [conversationId]) on a surface
/// of its own.
///
/// Inside the messaging IDE that is a new editor tab next to the
/// conversation the meter belongs to. On a surface with no host layout it
/// falls back to a modal, since the explorer has no route of its own: the
/// action must never dead-end on the button.
void openContextExplorer(
  BuildContext context, {
  required String workspaceId,
  required String spaceId,
  required String conversationId,
}) {
  final label = AppLocalizations.of(context).contextExplorerTitle;
  final opener = EditorTabOpenerScope.maybeOf(context);
  if (opener != null) {
    opener.open(
      contextExplorerTab(
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
        label: label,
      ),
    );
    return;
  }
  showCcDialog<void>(
    context: context,
    builder: (dialogContext) => CcDialog(
      title: label,
      maxWidth: 1100,
      onClose: () => Navigator.of(dialogContext).pop(),
      content: SizedBox(
        height: MediaQuery.sizeOf(dialogContext).height * 0.75,
        child: ContextExplorerPane(
          workspaceId: workspaceId,
          spaceId: spaceId,
          conversationId: conversationId,
        ),
      ),
    ),
  );
}
