import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/edit_message_choice_dialog.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/editing_message_banner.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/run_provider_notice.dart';
import 'package:control_center/features/messaging/presentation/widgets/work/composer_command_strip.dart';
import 'package:control_center/features/messaging/providers/composer_expanded_provider.dart';
import 'package:control_center/features/messaging/providers/conversation_checkpoint_providers.dart';
import 'package:control_center/features/messaging/providers/editing_message_provider.dart';
import 'package:control_center/features/messaging/providers/message_edit_providers.dart';
import 'package:control_center/features/messaging/providers/run_provider_readiness.dart';
import 'package:control_center/features/messaging/providers/space_attachment_upload_provider.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_scope.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/widgets/composer/composer.dart';
import 'package:control_center/shared/widgets/composer/composer_draft.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:control_center/shared/widgets/composer/mention/mention_source.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The space composer, including the "edit a sent message" session.
///
/// Edit loads the message into this field so it can be changed with the same
/// mentions, history and keyboard the draft already has. Sending asks whether
/// to revert the conversation to that message or to send the text as a new
/// one. Escape or the banner's cancel puts the parked draft back.
class SpaceMessageComposer extends ConsumerStatefulWidget {
  /// Creates a composer bound to one conversation.
  const SpaceMessageComposer({
    super.key,
    required this.spaceId,
    required this.conversationId,
    required this.draft,
    required this.sources,
    required this.onSubmit,
    required this.hint,
    required this.historyKey,
    this.history,
    this.minLines = 1,
    this.maxInputHeight,
    this.leading,
    this.isBusy = false,
    this.onStop,
    this.onPlanToggle,
    this.attachedTop = false,
    this.autofocus = false,
    this.submitGuard,
  });

  /// Space the edited message belongs to.
  final String spaceId;

  /// Conversation whose composer this is.
  final String conversationId;

  /// Session-owned text, mentions and attachments for this conversation.
  final ComposerDraft draft;

  /// Mention sources forwarded to the field.
  final List<MentionSource> sources;

  /// Called for a normal send. An in-progress edit never reaches this — it
  /// updates the loaded message instead.
  final Future<void> Function(ComposerSubmission submission) onSubmit;

  /// Placeholder shown while the field is empty.
  final String hint;

  /// What [history] belongs to. Changing it resets recall.
  final String historyKey;

  /// Previously sent texts, oldest first. Suppressed while editing so ArrowUp
  /// moves the caret through the message instead of replacing it.
  final List<String>? history;

  /// Minimum lines the field keeps open.
  final int minLines;

  /// Tallest the field grows before it scrolls; see
  /// [Composer.maxInputHeight].
  final double? maxInputHeight;

  /// Toolbar content before the built-in actions.
  final Widget? leading;

  /// Whether an agent is working, which turns an empty field's button into stop.
  final bool isBusy;

  /// Stops the live runs. Null hides the stop button.
  final Future<void> Function()? onStop;

  /// Shift+Tab. Left alone while editing — it flips the conversation mode,
  /// not the draft.
  final VoidCallback? onPlanToggle;

  /// Drops the box's top margin so a strip stacked above sits on the border.
  final bool attachedTop;

  /// Whether the field takes focus. Read on mount and on every flip to true,
  /// so a kept-alive tab that comes back on screen takes focus again.
  final bool autofocus;

  /// Refuses a normal send, keeping the draft; see [Composer.submitGuard].
  /// An edit is not guarded: it changes a message that was already sent.
  final bool Function(ComposerSubmission submission)? submitGuard;

  @override
  ConsumerState<SpaceMessageComposer> createState() =>
      _SpaceMessageComposerState();
}

class _SpaceMessageComposerState extends ConsumerState<SpaceMessageComposer> {
  late final FocusNode _focus;

  /// Back in the foreground, an incomplete model list (a lane failed, none
  /// listed, unreadable) is read again whatever the composer shows; a
  /// complete one is kept.
  late final AppLifecycleListener _resume;

  EditingConversation get _key =>
      (spaceId: widget.spaceId, conversationId: widget.conversationId);

  @override
  void initState() {
    super.initState();
    _focus = FocusNode();
    _resume = AppLifecycleListener(
      onResume: () {
        final workspaceId = ref.read(activeWorkspaceIdProvider);
        if (workspaceId != null) {
          refreshIncompleteRunModels(ref, workspaceId);
        }
      },
    );
    final pending = ref.read(editingMessageProvider(_key));
    if (pending != null || widget.autofocus) {
      _focusAfterFrame();
    }
  }

  @override
  void didUpdateWidget(covariant SpaceMessageComposer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.autofocus && !oldWidget.autofocus) {
      _focusAfterFrame();
    }
  }

  /// Deferred so the request lands after the frame that put the field on
  /// screen, and after whatever took focus with the tap that got it there.
  void _focusAfterFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) {
        return;
      }
      _focus.requestFocus();
    });
  }

  @override
  void dispose() {
    _resume.dispose();
    _focus.dispose();
    super.dispose();
  }

  void _onEditChanged(EditingMessage? previous, EditingMessage? next) {
    if (next != null) {
      _focus.requestFocus();
    }
  }

  void _cancel() {
    ref.read(editingMessageProvider(_key).notifier).end();
  }

  Future<void> _submitEdit(
    EditingMessage editing,
    ComposerSubmission submission,
  ) async {
    final choice = await showEditMessageChoice(context);
    if (!mounted || choice == null) {
      if (mounted) {
        _focus.requestFocus();
      }
      return;
    }
    switch (choice) {
      case EditMessageChoice.revert:
        await _revertToEdited(editing, submission.text);
      case EditMessageChoice.sendNew:
        // End first so the parked draft is back in the field. The submission
        // was snapshotted before that, so the send still carries the edit.
        ref.read(editingMessageProvider(_key).notifier).end();
        await widget.onSubmit(submission);
    }
  }

  Future<void> _revertToEdited(EditingMessage editing, String content) async {
    final l10n = AppLocalizations.of(context);
    final message = editing.message;
    await ref
        .read(messageEditControllerProvider)
        .edit(message, content, undoLabel: l10n.undoLabelMessageEdit);
    if (!mounted) {
      return;
    }
    final hidden = await ref
        .read(conversationCheckpointControllerProvider)
        .revertTo(message.spaceId, message.id);
    if (!mounted) {
      return;
    }
    ref.read(editingMessageProvider(_key).notifier).end();
    final toast = CcToastScope.maybeOf(context);
    if (toast != null && hidden > 0) {
      toast.show(l10n.revertedToHere, variant: CcToastVariant.success);
    }
  }

  @override
  Widget build(BuildContext context) {
    final editing = ref.watch(editingMessageProvider(_key));
    ref.listen<EditingMessage?>(editingMessageProvider(_key), _onEditChanged);
    final isEditing = editing != null;
    final expanded = ref.watch(composerExpandedProvider(_key));
    final workspaceId = ref.requireWorkspaceId();
    final uploadService = ref.watch(
      spaceAttachmentUploadServiceProvider(workspaceId),
    );
    // No model can run here: nothing can answer, so sending is off and the
    // strip on top says why and what to do. The draft stays. A list that
    // could not be read blocks nothing; the strip offers to read it again.
    final readiness = ref.watch(runModelsReadinessProvider(workspaceId));
    final noProvider = readiness == RunModelsReadiness.none;
    return Composer(
      key: ObjectKey(widget.draft),
      attachedTop: widget.attachedTop,
      attachmentScope:
          '$workspaceId/${widget.spaceId}/${widget.conversationId}',
      attachmentUpload: uploadService.upload,
      attachmentDiscard: uploadService.discard,
      draft: widget.draft,
      focusNode: _focus,
      sources: widget.sources,
      hint: widget.hint,
      minLines: widget.minLines,
      maxInputHeight: widget.maxInputHeight,
      expanded: expanded,
      onExpandedChanged: (value) =>
          ref.read(composerExpandedProvider(_key).notifier).set(value),
      // Recall would swap the message out from under the edit. The caret
      // keeps the arrow keys while the session is open.
      history: isEditing ? null : widget.history,
      historyKey: widget.historyKey,
      onPlanToggle: widget.onPlanToggle,
      isBusy: widget.isBusy,
      onStop: widget.onStop,
      leading: widget.leading,
      // What sending will do, when it is not the plain thing: change a sent
      // message, or start the schedule being written.
      banner: isEditing
          ? EditingMessageBanner(onCancel: _cancel)
          : noProvider || readiness == RunModelsReadiness.unknown
          ? RunProviderNotice(workspaceId: workspaceId, readiness: readiness)
          : ComposerCommandStrip(
              spaceId: widget.spaceId,
              conversationId: widget.conversationId,
              controller: widget.draft.controller,
              focusNode: _focus,
            ),
      // The field stays put until the session ends, which restores the parked
      // draft. Clearing here would drop that draft and any attachments that
      // belonged to it.
      clearOnSubmit: !isEditing,
      submitGuard: isEditing ? null : widget.submitGuard,
      sendBlockedReason: noProvider && !isEditing
          ? AppLocalizations.of(context).composerProviderSendBlocked
          : null,
      onEscape: isEditing ? _cancel : null,
      onSubmit: (submission) async {
        final current = ref.read(editingMessageProvider(_key));
        if (current != null) {
          await _submitEdit(current, submission);
          return;
        }
        await widget.onSubmit(submission);
      },
    );
  }
}
