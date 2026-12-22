import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/messaging_tab_kinds.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/editor/editor_tab.dart';
import 'package:control_center/shared/editor/editor_tab_opener.dart';
import 'package:flutter/widgets.dart';

/// Builds the editor tab that shows one plan a Plan-mode conversation
/// delivered.
///
/// `dedupKey` is the plan's identity, so re-opening the same plan refocuses
/// its tab instead of stacking a second copy.
EditorTab planTab({
  required String planId,
  required String conversationId,
  required String spaceId,
  required String label,
}) => EditorTab(
  kind: MessagingTabKinds.plan,
  label: label,
  icon: MessagingTabKinds.iconFor(MessagingTabKinds.plan),
  dedupKey: 'plan:$planId',
  args: {
    'planId': planId,
    'conversationId': conversationId,
    'spaceId': spaceId,
  },
);

/// Opens [plan] in a tab next to the conversation that delivered it. Does
/// nothing on a surface with no editor layout (the caller offers the action
/// only where one exists).
void openPlanTab(
  BuildContext context, {
  required PlanDocument plan,
  required String spaceId,
}) {
  EditorTabOpenerScope.maybeOf(context)?.open(
    planTab(
      planId: plan.id,
      conversationId: plan.conversationId,
      spaceId: spaceId,
      label: planTabLabel(context, plan.goal),
    ),
  );
}

/// Tab-strip label for a plan: its goal, clipped to a tab-sized string,
/// falling back to "Plan" when the plan has no usable goal yet.
String planTabLabel(BuildContext context, String? title) {
  final trimmed = title?.trim() ?? '';
  if (trimmed.isEmpty) {
    return AppLocalizations.of(context).planTabTitle;
  }
  const maxChars = 32;
  if (trimmed.length <= maxChars) {
    return trimmed;
  }
  return '${trimmed.substring(0, maxChars).trimRight()}…';
}
