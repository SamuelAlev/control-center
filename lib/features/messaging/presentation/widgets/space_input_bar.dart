import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/messaging_mention_sources.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/messaging_slash_commands.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/space_message_composer.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/wake_command_sources.dart';
import 'package:control_center/features/messaging/presentation/widgets/mode_dropdown.dart';
import 'package:control_center/features/messaging/presentation/widgets/mode_enforcement_badge.dart';
import 'package:control_center/features/messaging/presentation/widgets/work/work_text.dart';
import 'package:control_center/features/messaging/providers/composer_command_refusal.dart';
import 'package:control_center/features/messaging/providers/conversation_agent_gate.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/pending_space_sends_provider.dart';
import 'package:control_center/features/messaging/providers/space_composer_draft_provider.dart';
import 'package:control_center/features/messaging/providers/space_composer_submit.dart';
import 'package:control_center/features/messaging/providers/steering_queue_providers.dart';
import 'package:control_center/features/presence/providers/presence_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_scope.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/composer/composer_draft.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Composer bar with mode selector for sending space messages.
class SpaceInputBar extends ConsumerStatefulWidget {
  /// Creates a [SpaceInputBar].
  const SpaceInputBar({
    super.key,
    required this.spaceId,
    required this.conversationId,
    this.autofocus = false,
    this.maxInputHeight,
  });

  /// The space ID this bar sends to.
  final String spaceId;

  /// The conversation (stream) inside the space this bar sends to. Required:
  /// a conversation owns its own uuid, so there is no space-id fallback to
  /// send against — the host resolves the standing conversation before this
  /// bar is built.
  final String conversationId;

  /// Whether the composer takes focus; see [SpaceMessageComposer.autofocus].
  final bool autofocus;

  /// Tallest the field grows before it scrolls; see
  /// [SpaceMessageComposer.maxInputHeight].
  final double? maxInputHeight;

  @override
  ConsumerState<SpaceInputBar> createState() => _SpaceInputBarState();
}

class _SpaceInputBarState extends ConsumerState<SpaceInputBar> {
  ComposerDraft? _draft;
  // Resolve the notifier while mounted; teardown never reads the widget ref.
  late final MyPresenceNotifier _presence;

  @override
  void initState() {
    super.initState();
    _presence = ref.read(myPresenceProvider.notifier);
  }

  @override
  void didUpdateWidget(covariant SpaceInputBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.spaceId != widget.spaceId ||
        oldWidget.conversationId != widget.conversationId) {
      _presence.clearTypingAfterUnmount(oldWidget.spaceId);
    }
  }

  @override
  void dispose() {
    // Leaving the composer (space switch/unmount) clears any "typing"
    // presence for this space rather than waiting out the 5s timer.
    _presence.clearTypingAfterUnmount(widget.spaceId);
    _draft?.controller.removeListener(_onDraftChanged);
    super.dispose();
  }

  /// Typing presence (PRD 16 §1): a non-empty draft in this space publishes
  /// `typingInSpaceId`. The composer clears its own text on submit (see
  /// `Composer`), which fires this same listener and clears it again — no
  /// separate "clear on send" wiring needed.
  void _onDraftChanged() {
    final hasText = _draft!.controller.text.trim().isNotEmpty;
    _presence.setTyping(hasText ? widget.spaceId : null);
  }

  @override
  Widget build(BuildContext context) {
    final spaceId = widget.spaceId;
    final conversationId = widget.conversationId;
    final workspaceId = ref.watch(activeWorkspaceIdProvider);
    final l10n = AppLocalizations.of(context);
    final draft = ref.watch(
      spaceComposerDraftProvider((
        workspaceId: ref.requireWorkspaceId(),
        spaceId: spaceId,
        conversationId: conversationId,
      )),
    );
    if (!identical(_draft, draft)) {
      _draft?.controller.removeListener(_onDraftChanged);
      _draft = draft;
      draft.controller.addListener(_onDraftChanged);
    }
    final sources = [
      ...buildMessagingMentionSources(
        ref,
        workspaceId,
        spaceId: spaceId,
        commandHints: workCommandHints(l10n),
      ),
      // /loop and /schedule go on, in the same list, to when they fire and
      // their limits.
      WakeArgumentSource.when(
        l10n: l10n,
        timeLabel: (at) => workTimeLabel(context, at),
      ),
      WakeArgumentSource.option(l10n: l10n),
    ];
    final currentMode = ref.watch(
      conversationModeProvider((
        spaceId: spaceId,
        conversationId: conversationId,
      )),
    );
    Future<void> setMode(Mode mode) => setConversationMode(
      ref,
      workspaceId: ref.requireWorkspaceId(),
      conversationId: conversationId,
      mode: mode,
    );

    // Live agent runs in THIS conversation — a run log id equals its agent
    // turn's message id. Drives the composer's stop affordance: while any agent
    // is working, the send button becomes a stop button (when the input is
    // empty). Keyed by the pane's conversation, not the space: a composer in a
    // side conversation that watched the wrong stream showed no "running" state for the runs
    // right above it (so no stop button) and would have stopped somebody else's.
    final activeRunIds = workspaceId == null
        ? const <String>[]
        : (ref
                  .watch(
                    conversationActiveRunsProvider((
                      workspaceId: workspaceId,
                      conversationId: conversationId,
                    )),
                  )
                  .asData
                  ?.value
                  .map((r) => r.id)
                  .toList() ??
              const <String>[]);

    // ↑/↓ recall (terminal-style prompt history) feeds on this pane's OWN
    // conversation — the standing-conversation watch would offer the main
    // thread's prompts to a side thread's composer.
    final historyAsync = ref.watch(
      conversationUserHistoryProvider((
        spaceId: spaceId,
        conversationId: conversationId,
      )),
    );

    // The steering strip renders directly above this bar and draws down onto
    // its top border, so the box drops its top margin while the queue holds
    // anything. Read from the same derived provider the strip renders (itself
    // a projection of the feed window this pane already watches), so the two
    // cannot disagree about whether there is something up there.
    final steeringQueued = ref.watch(
      steeringQueueProvider((
        spaceId: spaceId,
        conversationId: conversationId,
      )).select((queue) => queue.isNotEmpty),
    );
    // The messages parked while the space prepares are drawn the same way,
    // with no bottom border of their own: without this the box kept its top
    // margin and the cards floated over a gap with an open bottom edge.
    final sendsParked = ref.watch(
      pendingSpaceSendsProvider(spaceId).select(
        (parked) => parked.any((p) => p.conversationId == conversationId),
      ),
    );
    final steeringAttached = steeringQueued || sendsParked;

    // Only an agent answers a message, so a conversation with none in it
    // starts nothing until one is mentioned (which adds it). Unknown while the
    // participants load: the composer must not claim an empty room it has not
    // seen yet.
    final needsAgent =
        ref
            .watch(spaceParticipantsProvider(spaceId))
            .whenOrNull(data: (participants) => !spaceHasAgent(participants)) ??
        false;

    return SpaceMessageComposer(
      key: ObjectKey(draft),
      spaceId: spaceId,
      conversationId: conversationId,
      attachedTop: steeringAttached,
      autofocus: widget.autofocus,
      draft: draft,
      sources: sources,
      // While agents work, a submit becomes a queued steering card, not a
      // turn — the hint says what Enter will do.
      hint: activeRunIds.isNotEmpty
          ? l10n.messageQueueHint
          : needsAgent
          ? l10n.conversationNeedsAgent
          : l10n.messagePlaceholder,
      // A /goal, /loop or /schedule the server could not read either stays
      // in the draft; the composer's command strip says what it needs.
      submitGuard: (submission) =>
          ref
              .read(
                composerCommandRefusalProvider((
                  spaceId: spaceId,
                  conversationId: conversationId,
                )).notifier,
              )
              .check(submission.text) &&
          (!needsAgent || _reachesAnAgent(submission, workspaceId)),
      minLines: 2,
      maxInputHeight: widget.maxInputHeight,
      history: historyAsync.value,
      historyKey: conversationId,
      // Shift+Tab toggles plan mode (PRD 17 §8). It flips this conversation's
      // mode — the authority every enforcement layer reads — rather than
      // typing a `/plan ` prefix, which the server never saw.
      onPlanToggle: () =>
          setMode(currentMode == Mode.plan ? Mode.chat : Mode.plan),
      isBusy: activeRunIds.isNotEmpty,
      onStop: activeRunIds.isEmpty
          ? null
          : () => _handleStop(ref, activeRunIds),
      // The mode selector states a guarantee; the badge beside it discloses when
      // the space's adapter cannot keep it (PRD 24 §3). It renders nothing on
      // the common path, so the toolbar is unchanged for chat mode and for a
      // fully-enforcing adapter.
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Flexible(
            child: ModeDropdown(
              currentMode: currentMode,
              onChanged: setMode,
            ),
          ),
          ModeEnforcementBadge(spaceId: spaceId, currentMode: currentMode),
        ],
      ),
      onSubmit: (submission) => submitSpaceComposer(
        ref: ref,
        context: context,
        spaceId: spaceId,
        conversationId: conversationId,
        submission: submission,
      ),
    );
  }

  /// Whether [submission] brings an agent into this agent-less conversation;
  /// says why not, keeping the draft, when it does not.
  bool _reachesAnAgent(ComposerSubmission submission, String? workspaceId) {
    final roster = workspaceId == null
        ? null
        : ref.read(workspaceAgentsProvider(workspaceId)).value;
    if (submissionReachesAnAgent(submission, roster: roster ?? const [])) {
      return true;
    }
    CcToastScope.maybeOf(context)?.show(
      AppLocalizations.of(context).conversationNeedsAgent,
      variant: CcToastVariant.warning,
    );
    return false;
  }

  /// Stops every agent currently working in this space. Multi-agent rooms can
  /// have several live runs, so all are stopped (each run log id == its agent
  /// turn's message id).
  Future<void> _handleStop(WidgetRef ref, List<String> runLogIds) async {
    final port = ref.read(messagingServiceProvider);
    final workspaceId = ref.requireWorkspaceId();
    // Every run is asked at once, and one failing stop does not spare the
    // rest; the first failure still surfaces once all have answered.
    await Future.wait([
      for (final id in runLogIds) port.stopRun(workspaceId, id),
    ]);
  }
}
