import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/bubble_body.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/bubble_shared.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/focusable_bubble.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/message_attachment_refs.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/message_attachment_strip.dart';
import 'package:control_center/features/messaging/providers/editing_message_provider.dart';
import 'package:control_center/features/messaging/providers/message_edit_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/markdown/file_reference_chip.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Renders a user message as a right-aligned bubble, capped at ~75% of the
/// centered content column. Your OWN messages stay implicit ("You" lives only
/// in the semantics label); another member's message carries their display
/// name above the bubble so multi-human rooms keep attribution legible. The
/// column width — not the viewport — bounds the cap, so the bubble shrinks on
/// narrow panes and stays composed on wide ones.
///
/// The hover toolbar offers edit + soft-delete for a user's own text messages
/// (§8.3); an edited message shows an "(edited)" marker and a deleted one is
/// replaced by a muted placeholder.
class UserBubble extends ConsumerWidget {
  /// Creates a [UserBubble].
  const UserBubble({
    super.key,
    required this.message,
    required this.codeFont,
    this.collapseHeader = false,
    this.canRevert = true,
    this.onStartThread,
  });

  /// The user message.
  final Message message;

  /// Font family for code blocks.
  final String codeFont;

  /// When true (consecutive same-sender turn), top padding tightens so grouped
  /// user messages read as one run.
  final bool collapseHeader;

  /// Whether the rail offers "revert to here". False for the conversation's
  /// newest row, which has nothing after it to revert.
  final bool canRevert;

  /// Hover-rail "start thread" affordance (opens a conversation anchored to
  /// this message). Null hides the action.
  final VoidCallback? onStartThread;

  /// Loads this message into the conversation's composer. Sending from there
  /// writes the edit; the composer parks and restores whatever draft was
  /// already in the field.
  void _edit(WidgetRef ref) {
    ref
        .read(
          editingMessageProvider((
            spaceId: message.spaceId,
            conversationId: message.conversationId,
          )).notifier,
        )
        .begin(message);
  }

  /// Confirms, then soft-deletes the message over RPC.
  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    final l10n = AppLocalizations.of(context);
    // Read before the dialog: the bubble can leave the feed while it is open,
    // and a confirmed delete still goes through.
    final edits = ref.read(messageEditControllerProvider);
    final confirmed = await showCcDialog<bool>(
      context: context,
      builder: (ctx) => CcDialog(
        title: l10n.deleteMessage,
        content: Text(l10n.deleteMessageConfirm),
        actions: [
          CcButton(
            onPressed: () => Navigator.pop(ctx, false),
            variant: CcButtonVariant.secondary,
            child: Text(l10n.cancel),
          ),
          CcButton(
            onPressed: () => Navigator.pop(ctx, true),
            variant: CcButtonVariant.destructive,
            child: Text(l10n.delete),
          ),
        ],
      ),
    );
    if (confirmed != true) {
      return;
    }
    await edits.softDelete(message);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = resolveTokens(context);
    final topPad = collapseHeader ? AppSpacing.xxs : AppSpacing.xl;
    final deleted = message.isDeleted;
    final l10n = AppLocalizations.of(context);
    // What the person attached, read once: the strip draws the cards and the
    // body's inline references resolve against the same list.
    final attachments = messageAttachmentsOf(message);
    // Attribution: the author is a real user id. A message from ANOTHER
    // member shows their name; your own stays implicit. While identity is
    // still loading, treat the message as your own (solo-first default).
    final currentUserId = ref.watch(currentUserIdProvider);
    final isOwn = currentUserId == null || message.senderId == currentUserId;
    // The directory is the whole roster. A profile edit for someone else
    // must not rebuild every bubble in the feed.
    final directoryName = isOwn
        ? null
        : ref.watch(
            usersByIdProvider.select(
              (async) => async.asData?.value[message.senderId]?.displayName,
            ),
          );
    final authorName = isOwn
        ? null
        : directoryName ??
              (message.senderId.length > 8
                  ? message.senderId.substring(0, 8)
                  : message.senderId);
    // The accent border is the message currently sitting in the composer.
    final editingId = ref.watch(
      editingMessageProvider((
        spaceId: message.spaceId,
        conversationId: message.conversationId,
      )).select((editing) => editing?.message.id),
    );
    final isEditing = editingId == message.id;

    return Padding(
      padding: EdgeInsets.only(top: topPad),
      // Names the author only: the bubble's own text is the content, and a
      // label that repeated it was read twice.
      child: Semantics(
        container: true,
        label: deleted
            ? l10n.messageDeleted
            : authorName ?? l10n.messageAuthorYou,
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Cap the bubble at ~75% of the (already-centered, ≤760px) column
            // it sits in, not the viewport.
            final maxWidth = constraints.maxWidth * maxBubbleFraction;
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Flexible(
                  child: FocusableBubble(
                    messageId: message.id,
                    spaceId: message.spaceId,
                    alignRight: true,
                    copyText: deleted ? null : message.content,
                    canRevert: canRevert && !deleted,
                    onStartThread: onStartThread,
                    // Edit/delete only for your OWN live message — another
                    // member's words are not yours to rewrite.
                    onEdit: deleted || !isOwn ? null : () => _edit(ref),
                    onDelete: deleted || !isOwn
                        ? null
                        : () => _delete(context, ref),
                    // The width cap wraps the BUBBLE, not the whole
                    // [FocusableBubble]. The action rail underneath is a row of
                    // seven icons; inside this `IntrinsicWidth` it would set the
                    // floor, and a two-word message would be stretched to it.
                    child: ConstrainedBox(
                      constraints: BoxConstraints(maxWidth: maxWidth),
                      child: IntrinsicWidth(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            if (authorName != null && !collapseHeader)
                              Padding(
                                padding: const EdgeInsets.only(
                                  bottom: AppSpacing.xxs,
                                ),
                                child: Text(
                                  authorName,
                                  style: CcTypography.caption.copyWith(
                                    color: tokens.fgTertiary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            Container(
                              padding: bubblePadding,
                              decoration: BoxDecoration(
                                color: tokens.bgSecondary,
                                borderRadius: AppRadii.brMd,
                                border: Border.all(
                                  color: isEditing
                                      ? tokens.accent
                                      : tokens.borderSecondary,
                                ),
                              ),
                              child: deleted
                                  ? Text(
                                      l10n.messageDeleted,
                                      style: CcTypography.body
                                          .copyWith(color: tokens.textTertiary)
                                          .copyWith(
                                            color: tokens.fgTertiary,
                                            fontStyle: FontStyle.italic,
                                          ),
                                    )
                                  : FileRefScope(
                                      // Resolves each `@[file:…]` token in the
                                      // body to the file the message actually
                                      // carried, so the word in the sentence
                                      // and the card under it open the same
                                      // thing. Empty for a message with no
                                      // attachments — its references then draw
                                      // as plain words, which is the truth.
                                      attachments: messageAttachmentsByRefName(
                                        context,
                                        attachments: attachments,
                                        workspaceId: ref.watch(
                                          activeWorkspaceIdProvider,
                                        ),
                                      ),
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          BubbleBody(
                                            // The stored token, verbatim: the
                                            // chat markdown register parses
                                            // `@[file:…]` itself and draws the
                                            // composer's accent pill, so a sent
                                            // message reads the way it looked
                                            // while it was being typed.
                                            content: message.content,
                                            createdAt: message.createdAt,
                                            codeFont: codeFont,
                                            tokens: tokens,
                                            isEdited: message.isEdited,
                                          ),
                                          // What the person attached, still
                                          // openable after the send. Renders
                                          // nothing when there is none, so an
                                          // ordinary message is unchanged.
                                          MessageAttachmentStrip(
                                            attachments: attachments,
                                            tokens: tokens,
                                          ),
                                        ],
                                      ),
                                    ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
