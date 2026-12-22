import 'package:cc_domain/features/messaging/domain/value_objects/space_provisioning_status.dart';
import 'package:cc_domain/features/telemetry/telemetry.dart';
import 'package:cc_harness/slash_command.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/providers/analytics_providers.dart';
import 'package:control_center/features/forge/presentation/repo_code_refusal.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/conversation_run_settings_chip.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/messaging_mention_sources.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/messaging_slash_commands.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/run_settings_recovery.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/space_local_command_dispatch.dart';
import 'package:control_center/features/messaging/providers/active_runs_providers.dart';
import 'package:control_center/features/messaging/providers/conversation_run_settings_provider.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/pending_space_sends_provider.dart';
import 'package:control_center/features/messaging/providers/space_message_send_provider.dart';
import 'package:control_center/features/messaging/providers/steering_queue_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_scope.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:control_center/shared/widgets/composer/file_reference.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Sends what the space composer submitted.
///
/// Slash commands that the client handles itself never reach the server.
/// A message typed while the conversation's agent is already working
/// (attachments included) becomes a queued steering card. Anything else is sent
/// immediately, or parked while the space is still provisioning. The person
/// talks to the conversation's own agent: an `@` names people, never an
/// agent.
///
/// Before a send, the person's last model pick is written to a conversation
/// that has none of its own. When the server still finds no model, or one
/// the workspace cannot run any more, the run settings dialog opens; a pick
/// there sends again, a dismissal keeps the draft.
Future<void> submitSpaceComposer({
  required WidgetRef ref,
  required BuildContext context,
  required String spaceId,
  required String conversationId,
  required ComposerSubmission submission,
}) async {
  final rawContent = _renderContent(submission);
  final workspaceId = ref.requireWorkspaceId();

  final parsedCommand = parseSlashCommand(rawContent.trim());
  final dispatched = await dispatchLocalSlashCommand(
    ref: ref,
    context: context,
    parsed: parsedCommand,
    rawContent: rawContent,
    spaceId: spaceId,
    conversationId: conversationId,
    workspaceId: workspaceId,
  );
  final command = _analyticsCommand(parsedCommand);
  if (dispatched == null) {
    ref.track(
      AnalyticsEvents.slashCommandRun(
        command: command ?? 'none',
        workspaceId: workspaceId,
        spaceId: spaceId,
      ),
    );
    return;
  }
  final content = dispatched;
  final runsKey = (workspaceId: workspaceId, conversationId: conversationId);
  void trackSent(String delivery) => ref.track(
    AnalyticsEvents.messageSent(
      workspaceId: workspaceId,
      spaceId: spaceId,
      conversationId: conversationId,
      delivery: delivery,
      charCount: content.length,
      attachmentCount: submission.attachments.length,
      mentionCount: submission.mentions.length,
      slashCommand: command,
    ),
  );

  // Mid-run steering: if agents are already working in this conversation and
  // the user submits a conversational message (no slash command), the submission becomes a QUEUED STEERING CARD (the strip
  // below the trail) instead of a new turn — the server persists it as a
  // conversation row, live harness runs inject it at their next turn boundary,
  // and anything still queued when the last run ends is converted to a normal
  // message.
  // Files were uploaded on insertion; queued steering reuses their catalog
  // ids without moving bytes again.
  // No toast: the card appearing in the strip IS the feedback.
  if (!parsedCommand.isCommand &&
      (content.trim().isNotEmpty || submission.attachments.isNotEmpty)) {
    final activeRuns =
        ref.read(conversationActiveRunsProvider(runsKey)).asData?.value ??
        const [];
    if (activeRuns.isNotEmpty) {
      final attachmentRefs = ref
          .read(spaceMessageSendProvider.notifier)
          .attachmentMetadata(submission.attachments);
      final port = ref.read(messagingServiceProvider);
      final ({String messageId, bool steerable})? queued;
      try {
        queued = await port.enqueueSteering(
          workspaceId: workspaceId,
          spaceId: spaceId,
          conversationId: conversationId,
          content: content,
          attachments: attachmentRefs,
        );
      } on Object catch (e) {
        // Steering a run that acts for someone else needs the write grant
        // (`repo_grant_required`, `level: write`): say so as the forge
        // refusals do, and keep the draft (the composer keeps it when the
        // submit throws). Never fall through to a send.
        final refusal = context.mounted
            ? repoCodeRefusalMessage(AppLocalizations.of(context), e)
            : null;
        if (refusal != null && context.mounted) {
          CcToastScope.maybeOf(
            context,
          )?.show(refusal, variant: CcToastVariant.danger);
        }
        rethrow;
      }
      if (queued != null) {
        // Remember whether ANY live run can inject mid-run: the strip's
        // "steer now" button is hidden for external-CLI transports (their
        // cards wait for run end), and this is the one moment the answer is
        // authoritative.
        ref
            .read(
              steeringSteerableProvider((
                spaceId: spaceId,
                conversationId: conversationId,
              )).notifier,
            )
            .set(queued.steerable);
        trackSent(AnalyticsEvents.messageDeliverySteer);
        return;
      }
      // The run ended between the read above and the enqueue — fall
      // through to a normal send.
    }
  }

  final settingsKey = (
    workspaceId: workspaceId,
    spaceId: spaceId,
    conversationId: conversationId,
  );
  final entityRefs = entityRefsFromMentions(submission.mentions);

  // Writes the person's pending model pick to the conversation first, so the
  // run starts on what the chip showed; then sends now, or parks the
  // submission while the space is still provisioning (the queue flushes on
  // the provisioning → ready transition). True when it was sent now.
  Future<bool> deliver() async {
    if (!parsedCommand.isCommand &&
        await ref
            .read(conversationRunSettingsProvider(settingsKey).notifier)
            .commitPending() &&
        context.mounted) {
      announceWorkspaceDefault(context);
    }
    final status = ref.read(spaceProvisioningStatusProvider(spaceId));
    if (status != SpaceProvisioningStatus.ready) {
      ref
          .read(pendingSpaceSendsProvider(spaceId).notifier)
          .enqueue(
            content: content,
            workspaceId: workspaceId,
            conversationId: conversationId,
            entityRefs: entityRefs,
            attachments: submission.attachments,
          );
      return false;
    }
    await ref
        .read(spaceMessageSendProvider.notifier)
        .send(
          content: content,
          spaceId: spaceId,
          workspaceId: workspaceId,
          conversationId: conversationId,
          entityRefs: entityRefs,
          attachments: submission.attachments,
        );
    return true;
  }

  var sentNow = false;
  var said = false;
  try {
    try {
      sentNow = await deliver();
    } on Object catch (e) {
      // No model anywhere, or one the workspace cannot run any more (the
      // conversation's own, the workspace default, or a pending pick the
      // list had not ruled out yet): the model picker is the answer, and a
      // pick sends again.
      if (!isRunSettingsRefusal(e)) {
        rethrow;
      }
      final picked =
          context.mounted &&
          await pickAfterConversationRefusal(
            context: context,
            ref: ref,
            key: settingsKey,
            error: e,
          );
      if (!picked) {
        rethrow;
      }
      try {
        sentNow = await deliver();
      } on Object catch (e) {
        // Refused again after a pick: always said, never another picker.
        said = true;
        if (context.mounted) {
          showRunFailure(context, e);
        }
        rethrow;
      }
    }
  } on Object catch (e) {
    // Any other refusal (a stopped child whose tree is full, a budget) is
    // said in words, and the draft stays (the composer keeps it when the
    // submit throws). A first run settings refusal was answered by the
    // picker; a dismissal keeps the draft quietly.
    if (!said && !isRunSettingsRefusal(e) && context.mounted) {
      showRunFailure(context, e);
    }
    rethrow;
  }
  trackSent(
    sentNow
        ? AnalyticsEvents.messageDeliverySend
        : AnalyticsEvents.messageDeliveryQueued,
  );
}

/// The slash command's analytics name: built-in and composer commands by
/// name, skills as `skill`, anything else (a repo's own command, whose name
/// can say what the project is) as `custom`. Null when there is no command.
String? _analyticsCommand(ParsedSlashCommand parsed) {
  final name = parsed.command;
  if (name == null) {
    return null;
  }
  if (name.startsWith(skillCommandPrefix)) {
    return 'skill';
  }
  if (harnessBuiltinCommands.contains(name) ||
      kMessagingSlashCommands.any((c) => c.name == name)) {
    return name;
  }
  return 'custom';
}

/// The message text as it is STORED — references intact.
///
/// Uploaded files retain their inline references; the server resolves the
/// catalog-backed blob references at dispatch time. A repository-file mention
/// is already a server-side checkout path and stays a reference. Its
/// out-of-band path is appended only when there is no inline reference.
String _renderContent(ComposerSubmission submission) {
  final text = submission.text.trim();
  final named = {for (final match in findFileRefs(text)) match.name};
  final buffer = StringBuffer(text);
  for (final a in submission.attachments) {
    if (a.payload != null &&
        a.kind == 'file' &&
        a.path != null &&
        !named.contains(a.refName)) {
      if (buffer.isNotEmpty) {
        buffer.write('\n');
      }
      buffer.write(a.path);
    }
  }
  return buffer.toString();
}
