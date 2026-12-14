import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show RpcErrorCodes;
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart'
    show ForgeCapability;
import 'package:cc_domain/features/pr_review/domain/usecases/evaluate_pr_merge_readiness.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/utils/flyout_offset.dart';
import 'package:control_center/features/pr_review/presentation/widgets/merge_commit_form.dart';
import 'package:control_center/features/pr_review/presentation/widgets/merge_conflicts_panel.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_merge_readiness.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sign_in_notice.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/services.dart' show KeyDownEvent, LogicalKeyboardKey;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

// Readiness is NOT computed here. `evaluatePrMergeReadiness` in cc_domain owns
// it, because the server needs the same answer to decide whether to raise a
// "ready to merge" notification — and a button that says ready while the bell
// stays quiet (or the reverse) is worse than either alone.

/// Opens a [MergeFlyoutButton]'s flyout from elsewhere: the title bar's menu
/// opens the same merge flow the rail's button does, never a merge of its own.
class MergeFlyoutController {
  _MergeFlyoutButtonState? _state;

  /// Opens the flyout. Does nothing while no button is attached.
  void open() => _state?._open();
}

/// Button that opens the merge flyout with commit type selector and merge actions.
class MergeFlyoutButton extends ConsumerStatefulWidget {
  /// MergeFlyoutButton.
  const MergeFlyoutButton({
    super.key,
    required this.pr,
    required this.prRef,
    required this.owner,
    required this.repo,
    required this.checks,
    required this.reviews,
    this.controller,
    this.trigger,
    this.size = CcButtonSize.sm,
    this.fullWidth = false,
  });

  /// Whether the trigger fills its parent's width with a start-aligned label
  /// (the rail's stacked action block), instead of hugging its label.
  final bool fullWidth;

  /// The trigger button's size: the rail's dense action block passes
  /// [CcButtonSize.xs], toolbars keep the default.
  final CcButtonSize size;

  /// Opens the flyout from outside the button.
  final MergeFlyoutController? controller;

  /// Replaces the Merge button as what the flyout hangs from: the title bar
  /// anchors it under its menu button, whose Merge row opens it through
  /// [controller]. Shown even when the pull request cannot be merged.
  final Widget? trigger;

  /// Pull request to merge.
  final PullRequest pr;

  /// The PR's identity key (repo coords + number).
  final PrRef prRef;

  /// GitHub repository owner.
  final String owner;

  /// GitHub repository name.
  final String repo;

  /// Current check runs for the PR.
  final List<CheckRun> checks;

  /// Current review submissions for the PR.
  final List<PrReviewSubmission> reviews;

  @override
  ConsumerState<MergeFlyoutButton> createState() => _MergeFlyoutButtonState();
}

class _MergeFlyoutButtonState extends ConsumerState<MergeFlyoutButton> {
  final OverlayPortalController _popupCtrl = OverlayPortalController();
  final TextEditingController _titleCtrl = TextEditingController();
  final TextEditingController _descCtrl = TextEditingController();
  final _buttonKey = GlobalKey();

  bool _merging = false;
  Offset? _overlayOffset;
  PrMergeMethod _method = PrMergeMethod.squash;

  /// GitHub refused a merge of THIS head because it conflicts. The forge's
  /// `mergeable_state` can lag (it is computed asynchronously and the page
  /// may hold a stale copy), and the refusal is the fresher word — without
  /// it the flyout would keep offering a merge that just failed.
  bool _rejectedForConflicts = false;

  // The method labels share one full-width track. 520px clips
  // "Create a merge commit" at the control's body size.
  static const _mergeFormWidth = 576.0;

  // A file list and one button; the merge form's width would leave it
  // mostly empty.
  static const _conflictsWidth = 440.0;

  double get _overlayWidth =>
      _showConflictFix ? _conflictsWidth : _mergeFormWidth;

  /// Whether the flyout opens the conflict list and agent fix. Only a forge
  /// with `mergeConflictResolution` gets it; elsewhere the merge form shows
  /// the conflict warning and the forge's own page resolves it.
  bool get _showConflictFix =>
      _hasConflicts &&
      ref.read(
        prSupportsProvider((
          widget.prRef,
          ForgeCapability.mergeConflictResolution,
        )),
      );

  /// Whether the branch conflicts with its base, by the forge's state or by
  /// a merge it just refused.
  bool get _hasConflicts =>
      _rejectedForConflicts ||
      widget.pr.mergeableState == PrMergeableState.dirty;

  @override
  void didUpdateWidget(covariant MergeFlyoutButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      if (oldWidget.controller?._state == this) {
        oldWidget.controller?._state = null;
      }
      widget.controller?._state = this;
    }
    // A push is a new head: the refusal was about the old one.
    if (oldWidget.pr.headSha != widget.pr.headSha) {
      _rejectedForConflicts = false;
    }
  }

  @override
  void initState() {
    super.initState();
    widget.controller?._state = this;
    _prefillFields();
  }

  @override
  void dispose() {
    if (widget.controller?._state == this) {
      widget.controller?._state = null;
    }
    if (_popupCtrl.isShowing) {
      _popupCtrl.hide();
    }
    _titleCtrl.dispose();
    _descCtrl.dispose();
    super.dispose();
  }

  void _prefillFields() {
    switch (_method) {
      case PrMergeMethod.squash:
        _titleCtrl.text = widget.pr.title;
        _descCtrl.text = widget.pr.body;
      case PrMergeMethod.merge:
        _titleCtrl.text =
            'Merge pull request #${widget.pr.number} from ${widget.pr.headRef}';
        _descCtrl.text = widget.pr.title;
      case PrMergeMethod.rebase:
        _titleCtrl.clear();
        _descCtrl.clear();
    }
  }

  bool get _allChecksPass {
    final checks = widget.checks;
    if (checks.isEmpty) {
      return true;
    }
    return checks.every(
      (c) =>
          c.isSuccess ||
          c.conclusion == CheckRunConclusion.skipped ||
          c.conclusion == CheckRunConclusion.neutral,
    );
  }

  /// The approving reviewers among the reviews this widget was handed.
  Iterable<String> get _approvedLogins =>
      approvedReviewerLogins(widget.reviews);

  /// Whether the review requirement is satisfied.
  ///
  /// Read independently of [_readiness] for the warning list: a PR the forge
  /// calls `clean` can still have a requested reviewer who has not looked, and
  /// saying so is useful even though merging is allowed.
  bool get _reviewsSatisfied => prReviewsSatisfied(
    reviewDecision: widget.pr.reviewDecision,
    requestedReviewerLogins: widget.pr.requestedReviewers.map((r) => r.login),
    requestedTeamSlugs: widget.pr.requestedTeamSlugs,
    approvedLogins: _approvedLogins,
  );

  /// Merging from here would override the forge, so the confirm button turns
  /// destructive and says "force merge". A `pending` PR is NOT an override:
  /// GitHub itself allows that merge, the run just isn't all-green yet.
  bool get _isOverrideMerge => _readiness == PrMergeReadiness.blocked;

  /// Readiness signal used to colour the merge button ([prMergeReadiness]).
  ///
  /// The draft case never arises here (the button is hidden on drafts) but the
  /// shared function checks it anyway, because the poller sees drafts.
  PrMergeReadiness get _readiness => prMergeReadiness(
    pr: widget.pr,
    checks: widget.checks,
    reviews: widget.reviews,
  );

  String get _mergeMethodApiName {
    switch (_method) {
      case PrMergeMethod.squash:
        return 'squash';
      case PrMergeMethod.merge:
        return 'merge';
      case PrMergeMethod.rebase:
        return 'rebase';
    }
  }

  void _toggle() {
    if (_popupCtrl.isShowing) {
      _close();
    } else {
      _open();
    }
  }

  void _open() {
    if (!widget.pr.canMerge || !mounted) {
      return;
    }
    _computeOverlayOffset();
    _popupCtrl.show();
    setState(() {});
  }

  void _close() => _popupCtrl.hide();

  void _computeOverlayOffset() {
    final ctx = _buttonKey.currentContext;
    final box = ctx?.findRenderObject() as RenderBox?;
    final overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox?;
    if (box == null || overlay == null) {
      return;
    }

    _overlayOffset = flyoutOffsetBelow(
      button: box,
      overlay: overlay,
      width: _overlayWidth,
      textDirection: Directionality.of(context),
    );
  }

  Future<void> _merge() async {
    if (_merging) {
      return;
    }
    setState(() => _merging = true);

    final toaster = CcToastScope.of(context);
    final l10n = AppLocalizations.of(context);
    final repository = ref.read(prRepositoryProvider(widget.prRef));
    if (repository == null) {
      setState(() => _merging = false);
      return;
    }

    try {
      final outcome = await repository.mergePullRequest(
        prNumber: widget.prRef.number,
        mergeMethod: _mergeMethodApiName,
        commitTitle: _method != PrMergeMethod.rebase ? _titleCtrl.text : null,
        commitMessage: _method != PrMergeMethod.rebase ? _descCtrl.text : null,
      );
      // The forge can answer without an error and still not have merged; the
      // flyout stays open and says so rather than claiming a merge.
      if (!outcome.merged) {
        toaster.show(
          l10n.failedToMergePr(outcome.message),
          variant: CcToastVariant.danger,
        );
        return;
      }
      _close();
      toaster.show(l10n.pullRequestMerged, variant: CcToastVariant.success);
    } on RemoteRpcException catch (e) {
      // The forge's own reason ("Pull Request has merge conflicts"), not a
      // generic failure. A conflict also turns the flyout into the conflicts
      // view, which is where the fix lives.
      if (e.code == RpcErrorCodes.prNotMergeable &&
          e.data is Map &&
          (e.data! as Map)['has_conflicts'] == true &&
          mounted) {
        setState(() {
          _rejectedForConflicts = true;
          _computeOverlayOffset();
        });
      }
      if (mounted) {
        showPrError(
          context,
          ref,
          e,
          (l) => l.failedToMergePr(e.message),
          prRef: widget.prRef,
        );
      }
    } on Exception catch (e) {
      toaster.show(l10n.failedToMergePr('$e'), variant: CcToastVariant.danger);
    } finally {
      if (mounted) {
        setState(() => _merging = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final trigger = widget.trigger;
    if (!widget.pr.canMerge) {
      return trigger ?? const SizedBox.shrink();
    }
    if (trigger != null) {
      return OverlayPortal(
        controller: _popupCtrl,
        overlayChildBuilder: _buildOverlay,
        child: KeyedSubtree(key: _buttonKey, child: trigger),
      );
    }

    final l10n = AppLocalizations.of(context);

    final conflicts = _hasConflicts;
    // Watched so the label follows the repository's forge as it resolves.
    final canFixConflicts = ref.watch(
      prSupportsProvider((
        widget.prRef,
        ForgeCapability.mergeConflictResolution,
      )),
    );
    final readiness = _readiness;
    // Only a mergeable PR is the primary action. Everything else is a neutral
    // trigger whose LABEL carries the state: "Bypass and merge" when the
    // forge's rules are not met (the flyout's confirm turns red and says
    // "force merge"), "Resolve conflicts" when GitHub refuses the merge
    // outright and the flyout opens the agent fix. Two solid red blocks at
    // the top of the rail would outshout the page they summarize.
    final variant = !conflicts && readiness == PrMergeReadiness.ready
        ? CcButtonVariant.primary
        : CcButtonVariant.secondary;
    final label = prMergeActionLabel(
      l10n,
      conflicts: conflicts,
      canFixConflicts: canFixConflicts,
      readiness: readiness,
    );

    return OverlayPortal(
      controller: _popupCtrl,
      overlayChildBuilder: _buildOverlay,
      child: CcButton(
        key: _buttonKey,
        onPressed: _toggle,
        size: widget.size,
        fullWidth: widget.fullWidth,
        variant: variant,
        icon: conflicts ? AppIcons.alertTriangle : AppIcons.gitMerge,
        child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
  }

  Widget _buildOverlay(BuildContext overlayCtx) {
    final tokens = context.designSystem!;
    final l10n = AppLocalizations.of(context);
    final offset = _overlayOffset ?? Offset.zero;

    // What the forge alone knows first (a conflict or a protection rule is
    // invisible in a check list), then what the local signals still add.
    final warnings = <String>[];
    switch (widget.pr.mergeableState) {
      case PrMergeableState.dirty:
        warnings.add(l10n.mergeConflictsWithBase);
      case PrMergeableState.behind:
        warnings.add(l10n.branchOutOfDateWithBase);
      case PrMergeableState.blocked:
        warnings.add(l10n.mergeBlockedByBranchProtection);
      case PrMergeableState.clean:
      case PrMergeableState.hasHooks:
      case PrMergeableState.unstable:
      case PrMergeableState.unknown:
      case PrMergeableState.unrecognized:
        break;
    }
    if (!_allChecksPass) {
      warnings.add(l10n.checksFailing);
    }
    if (!_reviewsSatisfied) {
      warnings.add(l10n.reviewsPending);
    }

    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: _close,
          ),
        ),
        Positioned(
          left: offset.dx,
          top: offset.dy,
          width: _overlayWidth,
          // The trap moves focus into the form, holds Tab there instead of
          // letting it walk the page behind the barrier, and hands focus back
          // to the Merge button on close. Escape is caught above it.
          child: Focus(
            canRequestFocus: false,
            onKeyEvent: (_, event) {
              if (event is KeyDownEvent &&
                  event.logicalKey == LogicalKeyboardKey.escape) {
                _close();
                return KeyEventResult.handled;
              }
              return KeyEventResult.ignored;
            },
            child: CcFocusTrap(
              debugLabel: 'merge-flyout',
              child: RepaintBoundary(
                child: Material(
                  elevation: 0,
                  borderRadius: BorderRadius.circular(4),
                  color: tokens.bgPrimary,
                  child: Container(
                    width: _overlayWidth,
                    decoration: BoxDecoration(
                      color: tokens.bgPrimary,
                      borderRadius: BorderRadius.circular(4),
                      border: Border.all(color: tokens.borderSecondary),
                      boxShadow: AppShadows.golden,
                    ),
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                    child: _showConflictFix
                        ? MergeConflictsPanel(
                            pr: widget.pr,
                            prRef: widget.prRef,
                            onFixStarted: _close,
                          )
                        : MergeCommitForm(
                            method: _method,
                            onMethodChanged: (method) {
                              setState(() {
                                _method = method;
                                _prefillFields();
                              });
                            },
                            titleController: _titleCtrl,
                            descriptionController: _descCtrl,
                            baseRef: widget.pr.baseRef,
                            headRef: widget.pr.headRef,
                            commitsCount: widget.pr.commitsCount,
                            warnings: warnings,
                            merging: _merging,
                            overrideMerge: _isOverrideMerge,
                            onMerge: _merge,
                          ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
