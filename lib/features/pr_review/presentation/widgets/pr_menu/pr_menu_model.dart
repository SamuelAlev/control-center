import 'package:cc_domain/core/domain/entities/ide_editor.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:flutter/widgets.dart';

/// What the pull request menu may offer the viewer, decided by the same gates
/// as the surfaces each row stands in for. A row whose gate is closed is left
/// out, never shown disabled.
@immutable
class PrMenuGates {
  /// Creates a [PrMenuGates].
  const PrMenuGates({
    required this.pr,
    required this.forge,
    this.editors = const [],
    this.canRemind = false,
    this.reminderLabel,
    this.canEdit = false,
    this.canEditLabels = false,
    this.canEditReviewers = false,
    this.canQuickApprove = false,
    this.canToggleDraft = false,
    this.mergeLabel,
    this.canClose = false,
    this.aiLoading = false,
    this.reviewLevel,
    this.checkoutCommand,
  });

  /// The pull request.
  final PullRequest pr;

  /// The forge it lives on.
  final ForgeHost forge;

  /// Editors on the server host the viewer may open it in, default first.
  /// Empty hides "Open in".
  final List<IdeEditor> editors;

  /// Whether reminders can be set here (not on a demo).
  final bool canRemind;

  /// When the viewer's pending reminder fires, as shown; null when none.
  final String? reminderLabel;

  /// Whether the viewer may edit assignees.
  final bool canEdit;

  /// Whether the viewer may edit labels (and the forge has them).
  final bool canEditLabels;

  /// Whether the viewer may edit reviewers and the current ones have loaded:
  /// the checklist measures its change against them.
  final bool canEditReviewers;

  /// Whether a one-step approval is open to the viewer.
  final bool canQuickApprove;

  /// Whether the viewer may move the pull request in or out of draft.
  final bool canToggleDraft;

  /// The merge row's label ("Merge", "Bypass and merge", …); null when the
  /// viewer cannot merge it.
  final String? mergeLabel;

  /// Whether the viewer may close it.
  final bool canClose;

  /// Whether an AI review is being started.
  final bool aiLoading;

  /// The workspace's default review level, checked in Ask AI.
  final ReviewLevel? reviewLevel;

  /// The checkout command, or null when the forge cannot reach the head.
  final String? checkoutCommand;
}

/// What each row does. The menu closes before any of these run.
@immutable
class PrMenuActions {
  /// Creates a [PrMenuActions].
  const PrMenuActions({
    required this.openOnForge,
    required this.openInEditor,
    required this.copy,
    required this.appLink,
    required this.reviewPrompt,
    required this.titleLink,
    required this.remindPanel,
    required this.assigneesPanel,
    required this.labelsPanel,
    required this.reviewersPanel,
    required this.editorLogo,
    required this.quickApprove,
    required this.askAi,
    required this.toggleDraft,
    required this.merge,
    required this.close,
  });

  /// Opens the pull request on its forge.
  final VoidCallback openOnForge;

  /// Opens it in an editor on the host.
  final ValueChanged<IdeEditor> openInEditor;

  /// Puts text on the clipboard and says so.
  final ValueChanged<String> copy;

  /// The link that opens it in this app.
  final String appLink;

  /// The review prompt.
  final String reviewPrompt;

  /// Its title as a Markdown link.
  final String titleLink;

  /// The Remind me panel, the Assignees, Labels and Reviewers checklists.
  final Widget Function(BuildContext context, VoidCallback close) remindPanel;

  /// See [remindPanel].
  final Widget Function(BuildContext context, VoidCallback close)
  assigneesPanel;

  /// See [remindPanel].
  final Widget Function(BuildContext context, VoidCallback close) labelsPanel;

  /// See [remindPanel].
  final Widget Function(BuildContext context, VoidCallback close)
  reviewersPanel;

  /// An editor's logo, tinted with the row's label color.
  final Widget Function(IdeEditor editor, Color color) editorLogo;

  /// Approves in one step.
  final VoidCallback quickApprove;

  /// Starts an AI review at a level.
  final ValueChanged<ReviewLevel> askAi;

  /// Converts to draft, or marks ready for review.
  final VoidCallback toggleDraft;

  /// Opens the merge flow.
  final VoidCallback merge;

  /// Closes the pull request, after its confirmation.
  final VoidCallback close;
}
