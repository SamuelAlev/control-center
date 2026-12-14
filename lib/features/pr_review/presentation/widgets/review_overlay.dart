import 'dart:async';
import 'dart:convert';

import 'package:cc_domain/features/pr_review/domain/entities/pr_inline_thread.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/analytics_providers.dart';
import 'package:control_center/core/providers/text_draft_provider.dart';
import 'package:control_center/features/pr_review/presentation/utils/flyout_offset.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_comment_field.dart';
import 'package:control_center/features/pr_review/presentation/widgets/pr_sign_in_notice.dart';
import 'package:control_center/features/pr_review/providers/pr_comment_draft_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_filter_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_inline_comments_provider.dart';
import 'package:control_center/features/pr_review/providers/pr_review_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_viewed_files_provider.dart';
import 'package:control_center/features/pr_review/providers/review_submission.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/emoji_parser.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Button that opens the approve/review overlay.
class ReviewOverlayButton extends ConsumerStatefulWidget {
  /// ReviewOverlayButton({.
  const ReviewOverlayButton({
    super.key,
    required this.pr,
    required this.prRef,
    required this.owner,
    required this.repo,
    this.quiet = false,
    this.size = CcButtonSize.sm,
    this.fullWidth = false,
  });

  /// Whether the trigger fills its parent's width with a start-aligned label
  /// (the rail's stacked action block), instead of hugging its label.
  final bool fullWidth;

  /// The trigger button's size: the rail's dense action block passes
  /// [CcButtonSize.xs], toolbars keep the default.
  final CcButtonSize size;

  /// Renders a submitted verdict as a neutral trigger whose label and glyph
  /// carry it, instead of a filled one. The PR rail sets it: its merge action
  /// is the one primary there. Queued diff comments still fill the trigger,
  /// because a review left unsubmitted is the state that must not be missed.
  final bool quiet;

  /// PullRequest.
  final PullRequest pr;

  /// The PR's identity key (repo coords + number) for PR-keyed providers.
  final PrRef prRef;

  /// GitHub repository owner.
  final String owner;

  /// GitHub repository name.
  final String repo;

  @override
  ConsumerState<ReviewOverlayButton> createState() =>
      _ReviewOverlayButtonState();
}

class _ReviewOverlayButtonState extends ConsumerState<ReviewOverlayButton> {
  /// An emoji `:shortcode:` the comment field replaces as it is typed.
  static final _shortcode = RegExp(r':([a-zA-Z0-9_+-]+):');

  final OverlayPortalController _popupCtrl = OverlayPortalController();
  late TextEditingController _commentCtrl;
  final FocusNode _commentFocus = FocusNode();
  final _buttonKey = GlobalKey();

  Timer? _draftTimer;
  int _draftRevision = 0;
  bool _canRestoreDraft = false;
  final Set<TextDraftKey> _loadedDraftKeys = {};
  Future<void> _draftWrites = Future<void>.value();
  PrReviewRepository? _draftRepo;
  Offset? _overlayOffset;

  TextDraftKey get _draftKey => (
    workspaceId: widget.prRef.workspaceId,
    surface: 'pr-review-body',
    destination: (widget.prRef.repoFullName, widget.prRef.number),
  );

  /// Resolve per call so a reused widget follows the PR's repository key.
  PrReviewRepository? get _repo => ref.read(prRepositoryProvider(widget.prRef));

  @override
  void initState() {
    super.initState();
    _draftRepo = _repo;
    final provider = prCommentDraftControllerProvider(_draftKey);
    _canRestoreDraft = !ref.exists(provider);
    _commentCtrl = ref.read(provider);
    _commentCtrl.addListener(_onCommentChanged);
  }

  @override
  void didUpdateWidget(ReviewOverlayButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.prRef != widget.prRef) {
      if (_commentCtrl.text.isNotEmpty || _draftRevision > 0) {
        _saveDraftFor(_draftRepo, oldWidget.prRef, _commentCtrl.text);
      }
      _draftTimer?.cancel();
      _commentCtrl.removeListener(_onCommentChanged);
      _draftRepo = _repo;
      final provider = prCommentDraftControllerProvider(_draftKey);
      _canRestoreDraft = !ref.exists(provider);
      _commentCtrl = ref.read(provider);
      _draftRevision = 0;
      _commentCtrl.addListener(_onCommentChanged);
      if (_popupCtrl.isShowing) {
        _close(saveDraft: false);
      }
    }
  }

  @override
  void dispose() {
    if (_popupCtrl.isShowing) {
      _popupCtrl.hide();
    }
    _draftTimer?.cancel();
    if (_commentCtrl.text.isNotEmpty || _draftRevision > 0) {
      _saveDraftFor(_draftRepo, widget.prRef, _commentCtrl.text);
    }
    _commentCtrl.removeListener(_onCommentChanged);
    _commentFocus.dispose();
    super.dispose();
  }

  void _onCommentChanged() {
    _draftRevision++;
    _autoReplaceShortcodes();
    _scheduleDraftSave();
  }

  void _autoReplaceShortcodes() {
    final text = _commentCtrl.text;
    final match = _shortcode.firstMatch(text);
    if (match == null) {
      return;
    }

    final name = match.group(1)!;
    final parser = emojiParser;
    if (!parser.hasName(name)) {
      return;
    }

    final emojiChar = parser.get(name).code;
    final start = match.start;
    final end = match.end;
    _commentCtrl.removeListener(_onCommentChanged);
    _commentCtrl.text =
        text.substring(0, start) + emojiChar + text.substring(end);
    _commentCtrl.selection = TextSelection.collapsed(
      offset: start + emojiChar.length,
    );
    _commentCtrl.addListener(_onCommentChanged);
  }

  void _scheduleDraftSave() {
    _draftTimer?.cancel();
    _draftRepo = _repo ?? _draftRepo;
    final repo = _draftRepo;
    final pr = widget.prRef;
    final controller = _commentCtrl;
    _draftTimer = Timer(
      const Duration(milliseconds: 800),
      () => _saveDraftFor(repo, pr, controller.text),
    );
  }

  void _saveDraftFor(PrReviewRepository? repo, PrRef pr, String text) {
    if (repo == null) {
      return;
    }
    _draftWrites = _draftWrites.then((_) async {
      try {
        if (text.isEmpty) {
          await repo.clearDraft(pr.number);
        } else {
          await repo.upsertDraft(pr.number, text);
        }
      } on Object {
        // The session controller remains authoritative when the server is down.
      }
    });
  }

  Future<void> _loadDraft() async {
    final key = _draftKey;
    _draftRepo = _repo ?? _draftRepo;
    final repo = _draftRepo;
    final controller = _commentCtrl;
    final revision = _draftRevision;
    final prNumber = widget.prRef.number;
    if (!_canRestoreDraft ||
        repo == null ||
        controller.text.isNotEmpty ||
        !_loadedDraftKeys.add(key)) {
      return;
    }
    try {
      final draft = await repo.getDraft(prNumber);
      if (draft != null &&
          draft.isNotEmpty &&
          controller.text.isEmpty &&
          _draftRevision == revision &&
          mounted &&
          _draftKey == key) {
        controller.text = draft;
      }
    } on Object {
      _loadedDraftKeys.remove(key);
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
    _computeOverlayOffset();
    _popupCtrl.show();
    _loadDraft();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _commentFocus.requestFocus();
      }
    });
    setState(() {});
  }

  /// Closing preserves both the session draft and the existing server draft.
  void _close({bool saveDraft = true}) {
    _draftTimer?.cancel();
    if (saveDraft) {
      _saveDraftFor(_draftRepo, widget.prRef, _commentCtrl.text);
    }
    _popupCtrl.hide();
  }

  /// Wide enough for the three verdicts to sit on ONE row without any of them
  /// ellipsizing in a translated locale — and, as a bonus, for the composer's
  /// formatting toolbar to fit beside the Write/Preview tabs instead of
  /// wrapping onto a second line.
  static const _overlayWidth = 660.0;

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

  PrInlineCommentsController get _inlineComments =>
      ref.read(prInlineCommentsControllerProvider(widget.prRef).notifier);

  /// Comments the reviewer queued in the diff, waiting to go out with a
  /// verdict.
  List<PrInlineThread> get _pending => _inlineComments.pendingReviewThreads;

  /// Submits the verdict together with every queued inline comment, so the
  /// author gets ONE review rather than a verdict plus N drive-by comments.
  ///
  /// The optimistic verdict is set first and rolled back on failure; the queued
  /// comments are never dropped by a failure (the controller keeps them and
  /// marks them errored), so a rejected submit can simply be retried.
  Future<void> _submit(
    String event,
    PrReviewSubmissionState? optimistic,
    String Function(AppLocalizations) successMessage,
  ) async {
    final toaster = CcToastScope.of(context);
    final l10n = AppLocalizations.of(context);
    final draftCtrl = _commentCtrl;
    final comment = draftCtrl.text.trim();
    final originalText = draftCtrl.text;
    final prRef = widget.prRef;
    final repo = _repo;
    final ctl = _inlineComments;
    final queued = ctl.pendingReviewThreads.length;
    final analytics = ref.read(analyticsProvider);
    // GitHub rejects a comment-only review with neither a body nor comments.
    if (event == 'COMMENT' && comment.isEmpty && queued == 0) {
      toaster.show(l10n.reviewNeedsABody, variant: CcToastVariant.warning);
      return;
    }
    if (optimistic != null) {
      ref.read(prOptimisticReviewStateProvider.notifier).set(prRef, optimistic);
    }
    _close(saveDraft: false);
    try {
      final submitted = await submitPrReview(
        prRef: prRef,
        comments: ctl,
        repo: repo,
        analytics: analytics,
        event: event,
        body: comment.isEmpty ? null : comment,
      );
      if (!submitted) {
        return;
      }
      if (draftCtrl.text == originalText) {
        if (identical(_commentCtrl, draftCtrl)) {
          _draftTimer?.cancel();
        }
        draftCtrl.clear();
        _saveDraftFor(repo, prRef, '');
      }
      if (mounted) {
        refreshPrAfterReviewSubmit(ref, prRef, postedComments: queued > 0);
      }
      toaster.show(successMessage(l10n), variant: CcToastVariant.success);
    } on Object catch (e) {
      if (!mounted) {
        return;
      }
      if (optimistic != null) {
        ref.read(prOptimisticReviewStateProvider.notifier).set(prRef, null);
      }
      showPrError(
        context,
        ref,
        e,
        (l) => l.failedToSubmitReview('$e'),
        prRef: prRef,
      );
    }
  }

  Future<void> _approve() => _submit(
    'APPROVE',
    PrReviewSubmissionState.approved,
    (l10n) => l10n.pullRequestApproved,
  );

  Future<void> _requestChanges() => _submit(
    'REQUEST_CHANGES',
    PrReviewSubmissionState.changesRequested,
    (l10n) => l10n.changesRequested,
  );

  Future<void> _comment() =>
      _submit('COMMENT', null, (l10n) => l10n.reviewSubmitted);

  void _insertAtCursor(String text) {
    final ctrl = _commentCtrl;
    final selection = ctrl.selection;
    final old = ctrl.text;
    if (selection.isValid && selection.start >= 0) {
      final start = selection.start;
      final end = selection.end;
      ctrl.text = old.substring(0, start) + text + old.substring(end);
      ctrl.selection = TextSelection.collapsed(offset: start + text.length);
    } else {
      ctrl.text = old + text;
      ctrl.selection = TextSelection.collapsed(offset: ctrl.text.length);
    }
  }

  Future<void> _attachFile() async {
    final owner = widget.owner;
    final repo = widget.repo;
    if (owner.isEmpty || repo.isEmpty) {
      CcToastScope.of(context).show(
        AppLocalizations.of(context).noActiveWorkspaceGithub,
        variant: CcToastVariant.danger,
      );
      return;
    }
    // Resolved before the picker opens: the overlay can be gone by the time
    // it returns, and a disposed state has no ref to read.
    final reviewRepo = _repo;
    final files = await openFiles(
      acceptedTypeGroups: [
        XTypeGroup(
          label: AppLocalizations.of(context).images,
          extensions: ['png', 'jpg', 'jpeg', 'gif', 'webp', 'bmp'],
        ),
      ],
    );
    for (final file in files) {
      try {
        final bytes = await file.readAsBytes();
        final base64 = base64Encode(bytes);
        final uniqueId = DateTime.now().millisecondsSinceEpoch;
        final path = '.github/pr-assets/${uniqueId}_${file.name}';
        if (reviewRepo == null || !mounted) {
          return;
        }
        final url = await reviewRepo.uploadContent(
          path,
          base64,
          'Upload image for PR review',
        );
        if (!mounted) {
          return;
        }
        _insertAtCursor('![${file.name}]($url)\n');
      } on Exception catch (e) {
        if (!mounted) {
          return;
        }

        CcToastScope.of(context).show(
          AppLocalizations.of(context).failedToUpload(file.name, '$e'),
          variant: CcToastVariant.danger,
        );
      }
    }
  }

  PrReviewSubmissionState? get _myReviewState {
    final pr = widget.prRef;
    final optimistic = ref.read(prOptimisticReviewStateProvider)[pr];
    if (optimistic != null) {
      final reviews = ref.read(prReviewsProvider(pr)).asData?.value;
      if (reviews != null) {
        final myLogin = ref.read(currentUserLoginForPrProvider(pr));
        if (myLogin.isNotEmpty) {
          for (final r in reviews.reversed) {
            if (r.author?.login.toLowerCase() == myLogin) {
              if (r.state == optimistic) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  if (mounted) {
                    ref
                        .read(prOptimisticReviewStateProvider.notifier)
                        .set(pr, null);
                  }
                });
              }
              break;
            }
          }
        }
      }
      return optimistic;
    }

    final reviews = ref.read(prReviewsProvider(pr)).asData?.value;
    if (reviews == null || reviews.isEmpty) {
      return null;
    }
    final myLogin = ref.read(currentUserLoginForPrProvider(pr));
    if (myLogin.isEmpty) {
      return null;
    }
    for (final r in reviews.reversed) {
      if (r.author?.login.toLowerCase() == myLogin) {
        return r.state;
      }
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    ref.watch(prOptimisticReviewStateProvider);
    // The verdict the label names: watched here rather than left to the host
    // to rebuild this button when a review lands.
    ref
      ..watch(prReviewsProvider(widget.prRef))
      ..watch(currentUserLoginForPrProvider(widget.prRef));
    // Watch (not read) the inline-comment state so the queued count on the
    // button tracks the diff live — a review being drafted a few files away
    // must be visible from here, or the reviewer forgets it and never submits.
    ref.watch(prInlineCommentsControllerProvider(widget.prRef));
    final pendingCount = _pending.length;
    final myState = _myReviewState;
    final isApproved = myState == PrReviewSubmissionState.approved;
    final isChangesRequested =
        myState == PrReviewSubmissionState.changesRequested;

    final l10n = AppLocalizations.of(context);
    final baseLabel = switch (myState) {
      PrReviewSubmissionState.approved => l10n.approved,
      PrReviewSubmissionState.changesRequested => l10n.requestedChanges,
      // A comment-only review is a review without a verdict: the next one is
      // another pass, not a first.
      PrReviewSubmissionState.commented => l10n.reviewAgain,
      PrReviewSubmissionState.pending || null => l10n.review,
    };
    final label = pendingCount > 0 ? '$baseLabel ($pendingCount)' : baseLabel;

    final icon = switch (myState) {
      PrReviewSubmissionState.approved => AppIcons.checkCircle2,
      PrReviewSubmissionState.changesRequested => AppIcons.xCircle,
      _ => AppIcons.checkCircle,
    };

    final variant = widget.quiet
        ? (pendingCount > 0
              ? CcButtonVariant.primary
              : CcButtonVariant.secondary)
        : isChangesRequested
        ? CcButtonVariant.destructive
        : pendingCount > 0
        ? CcButtonVariant.primary
        : isApproved
        ? CcButtonVariant.secondary
        : CcButtonVariant.primary;

    return OverlayPortal(
      controller: _popupCtrl,
      overlayChildBuilder: _buildOverlay,
      child: CcButton(
        key: _buttonKey,
        onPressed: _toggle,
        size: widget.size,
        fullWidth: widget.fullWidth,
        variant: variant,
        icon: icon,
        child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
  }

  Widget _buildOverlay(BuildContext overlayCtx) {
    final tokens = context.designSystem!;
    final l10n = AppLocalizations.of(context);
    final offset = _overlayOffset ?? Offset.zero;
    final pending = _pending;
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
          // The trap holds Tab inside the panel instead of letting it walk the
          // page behind the barrier, and hands focus back to the Review button
          // on close. Escape is caught above it.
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
              debugLabel: 'review-panel',
              child: RepaintBoundary(
                child: Material(
                  elevation: 8,
                  borderRadius: AppRadii.brLg,
                  color: tokens.bgPrimary,
                  child: Container(
                    width: _overlayWidth,
                    decoration: BoxDecoration(
                      borderRadius: AppRadii.brLg,
                      border: Border.all(color: tokens.borderSecondary),
                    ),
                    padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Semantics(
                                header: true,
                                child: Text(
                                  l10n.finishYourReview,
                                  style: CcTypography.body.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: tokens.textPrimary,
                                  ),
                                ),
                              ),
                            ),
                            _FilesViewedProgress(prRef: widget.prRef),
                          ],
                        ),
                        // The queued comments are the review. Naming them here —
                        // with the file:line of each — is what turns "submit"
                        // from a leap of faith into a read-back of what goes out.
                        if (pending.isNotEmpty) ...[
                          const SizedBox(height: 8),
                          _PendingCommentsSummary(
                            threads: pending,
                            onDiscard: () {
                              _inlineComments.discardPendingReview();
                              setState(() {});
                            },
                          ),
                        ],
                        const SizedBox(height: 10),
                        // The same rich field the diff composer and thread
                        // replies use. Emoji, GIFs, image upload, formatting and
                        // the preview used to live here and only here, inlined —
                        // which is why a comment written on the diff had none of
                        // them. Image upload stays host-supplied: it needs repo
                        // write access, which only this surface has.
                        PrCommentField(
                          controller: _commentCtrl,
                          focusNode: _commentFocus,
                          hintText: l10n.reviewCommentHint,
                          owner: widget.owner,
                          repo: widget.repo,
                          minLines: 5,
                          maxLines: 10,
                          onAttachImage: _attachFile,
                        ),
                        const SizedBox(height: 12),
                        // One row, read left to right in ascending commitment:
                        // the negative verdict, the no-verdict option, then the
                        // one that ships it. Approve sits last because that is
                        // where a confirming action lives in every other dialog
                        // in the app, and carries the PRIMARY variant rather than
                        // green: green would sign it as a status, and this is a
                        // button, not a badge. Request-changes keeps the solid
                        // red — nothing is destroyed here, but the design
                        // system's destructive variant is the red a negative
                        // verdict needs. "Comment" stays neutral on purpose: it
                        // is the no-verdict option, so tinting it would imply a
                        // third position.
                        // `Expanded` and not `fullWidth`: the three share the
                        // width equally, and full-width flushes a label left,
                        // which reads as three ragged buttons in a row of equals.
                        Row(
                          children: [
                            Expanded(
                              child: CcButton(
                                onPressed: _requestChanges,
                                variant: CcButtonVariant.destructive,
                                child: Text(
                                  // Ellipsize rather than overflow: this label is
                                  // one of the longest strings in the app once
                                  // translated.
                                  l10n.requestChanges,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: CcButton(
                                onPressed: _comment,
                                variant: CcButtonVariant.secondary,
                                child: Text(
                                  l10n.commentVerdict,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: CcButton(
                                onPressed: _approve,
                                variant: CcButtonVariant.primary,
                                child: Text(
                                  l10n.approve,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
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

/// "3 of 10 files viewed": how much of the change the reviewer has marked
/// viewed, read from the same index and pending toggles as the diff's file
/// tree. Watched only while the panel is open. Absent until the index answers
/// or when the pull request changes no files.
class _FilesViewedProgress extends ConsumerWidget {
  const _FilesViewedProgress({required this.prRef});

  final PrRef prRef;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final files = ref.watch(prFileIndexProvider(prRef)).value;
    if (files == null || files.isEmpty) {
      return const SizedBox.shrink();
    }
    final viewed = viewedPathsOf(
      files,
      ref.watch(prViewedOverridesProvider(prRef)),
    ).length;
    // Root-overlay context, resolved as [_PendingCommentsSummary] does.
    final tokens =
        context.designSystem ??
        (Theme.of(context).brightness == Brightness.dark
            ? DesignSystemTokens.dark()
            : DesignSystemTokens.light());
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 8),
      child: Text(
        AppLocalizations.of(
          context,
        ).reviewFilesViewedProgress(viewed, files.length),
        style: CcFonts.numeric(
          textStyle: CcTypography.caption,
        ).copyWith(color: tokens.textSecondary),
      ),
    );
  }
}

/// Lists the inline comments queued for this review, with a way to throw the
/// whole batch away.
///
/// Deliberately shows the anchor (`path:line`) rather than the body: the
/// question at submit time is "did I mean to send these five", and the file and
/// line answer it faster than a wall of prose would.
class _PendingCommentsSummary extends StatelessWidget {
  const _PendingCommentsSummary({
    required this.threads,
    required this.onDiscard,
  });

  final List<PrInlineThread> threads;
  final VoidCallback onDiscard;

  @override
  Widget build(BuildContext context) {
    // Root-overlay context: a CcTheme ancestor is not guaranteed here, so this
    // resolves defensively rather than asserting one into existence.
    final tokens =
        context.designSystem ??
        (Theme.of(context).brightness == Brightness.dark
            ? DesignSystemTokens.dark()
            : DesignSystemTokens.light());
    final l10n = AppLocalizations.of(context);
    return Container(
      decoration: BoxDecoration(
        color: tokens.bgSecondary,
        borderRadius: AppRadii.brMd,
        border: Border.all(color: tokens.borderSecondary),
      ),
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 8, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Icon(
                AppIcons.messageSquare,
                size: 13,
                color: tokens.textTertiary,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  l10n.pendingCommentsCount(threads.length),
                  style: CcTypography.caption.copyWith(
                    color: tokens.textSecondary,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              CcButton(
                onPressed: onDiscard,
                variant: CcButtonVariant.ghost,
                size: CcButtonSize.sm,
                child: Text(l10n.discard),
              ),
            ],
          ),
          const SizedBox(height: 4),
          for (final t in threads.take(6))
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                t.isMultiLine
                    ? '${t.filePath}:${t.line}-${t.lineEnd}'
                    : '${t.filePath}:${t.lineEnd}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CcTypography.caption.copyWith(
                  color: tokens.textTertiary,
                ),
              ),
            ),
          if (threads.length > 6)
            Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                l10n.andNMore(threads.length - 6),
                style: CcTypography.caption.copyWith(
                  color: tokens.textTertiary,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
