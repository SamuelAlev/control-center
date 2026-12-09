import 'dart:async';

import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/core/domain/value_objects/entity_ref.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/space_provisioning_status.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/space_message_send_provider.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A message the user sent while the space's workspace was still provisioning.
/// Parked until the space is [SpaceProvisioningStatus.ready], then flushed
/// through the normal send path.
class PendingSpaceSend {
  /// Creates a pending send.
  const PendingSpaceSend({
    required this.content,
    required this.workspaceId,
    required this.conversationId,
    this.structuredMentions,
    this.entityRefs,
    this.attachments = const [],
    this.failure,
  });

  /// Message body.
  final String content;

  /// Workspace where the files were staged, even if selection changes later.
  final String workspaceId;

  /// The conversation the message was typed in. Without it the flush lands in
  /// the space's standing conversation, which is not the one on screen when
  /// the user queued from a thread or a second conversation.
  final String conversationId;

  /// `@agent` mentions parsed from the composer.
  final List<StructuredMention>? structuredMentions;

  /// `#entity` refs parsed from the composer.
  final List<EntityRef>? entityRefs;

  /// Files and pictures attached to the submission.
  ///
  /// Parked with the words rather than dropped: a message queued behind
  /// provisioning used to arrive later with its text intact and its screenshots
  /// gone, which reads to the agent as a question about pictures nobody sent.
  final List<ComposerAttachment> attachments;

  /// Why the last attempt to send this did not go through, or null when none
  /// has failed. A failed message stays parked, and says so, until the user
  /// retries or removes it.
  final Object? failure;

  PendingSpaceSend _withFailure(Object? failure) => PendingSpaceSend(
    content: content,
    workspaceId: workspaceId,
    conversationId: conversationId,
    structuredMentions: structuredMentions,
    entityRefs: entityRefs,
    attachments: attachments,
    failure: failure,
  );
}

/// In-memory, per-space queue of messages typed while the space's
/// conversation workspace is still provisioning (repos + overlay + `.mcp.json`).
///
/// The user types freely; submissions are parked here instead of dispatched.
/// [pendingSpaceSendsFlushProvider] drains the queue once the space is ready.
/// This notifier deliberately holds no listener of its own: Riverpod pauses a
/// provider's `ref.listen` whenever nothing on screen watches that provider,
/// and the only watcher is the composer strip. A queue that listened for
/// `ready` itself dropped its messages whenever the pane was hidden, or the
/// user was elsewhere, at the moment provisioning finished.
class PendingSpaceSendsNotifier extends Notifier<List<PendingSpaceSend>> {
  /// Creates a queue bound to [spaceId].
  PendingSpaceSendsNotifier(this.spaceId);

  /// The space this queue belongs to.
  final String spaceId;
  bool _flushing = false;

  @override
  List<PendingSpaceSend> build() => const [];

  /// Parks a submission to be dispatched when the space is ready.
  void enqueue({
    required String content,
    required String workspaceId,
    required String conversationId,
    List<StructuredMention>? structuredMentions,
    List<EntityRef>? entityRefs,
    List<ComposerAttachment> attachments = const [],
  }) {
    final trimmed = content.trim();
    // Emptiness is judged on text AND attachments, the same way the send path
    // judges it: a parked message that is nothing but a screenshot is still a
    // message.
    if (trimmed.isEmpty && attachments.isEmpty) {
      return;
    }
    state = [
      ...state,
      PendingSpaceSend(
        workspaceId: workspaceId,
        conversationId: conversationId,
        content: trimmed,
        structuredMentions: structuredMentions,
        entityRefs: entityRefs,
        attachments: [
          for (final a in attachments)
            a.copyWith(clearBytes: true, clearPath: a.fileId != null),
        ],
      ),
    ];
    ref.read(_pendingSpaceSendTargetsProvider.notifier).add((
      workspaceId: workspaceId,
      spaceId: spaceId,
    ));
  }

  /// Takes [item] back out of the queue without sending it.
  void remove(PendingSpaceSend item) {
    state = [
      for (final queued in state)
        if (!identical(queued, item)) queued,
    ];
    _forgetWhenEmpty();
  }

  /// Sends everything parked, in order, through the normal message path.
  ///
  /// Called by [pendingSpaceSendsFlushProvider] once the space is ready, and
  /// by the strip's retry after a failure. A send that fails stops the drain:
  /// that message and the ones behind it stay parked, the first carrying the
  /// failure, so order holds and nothing disappears without a message.
  Future<void> flush() async {
    if (state.isEmpty || _flushing) {
      return;
    }
    _flushing = true;
    try {
      while (ref.mounted && state.isNotEmpty) {
        final item = state.first;
        try {
          await ref
              .read(spaceMessageSendProvider.notifier)
              .send(
                content: item.content,
                spaceId: spaceId,
                workspaceId: item.workspaceId,
                conversationId: item.conversationId,
                structuredMentions: item.structuredMentions,
                entityRefs: item.entityRefs,
                attachments: item.attachments,
              );
        } on Object catch (e) {
          if (ref.mounted) {
            state = [
              for (final queued in state)
                identical(queued, item) ? item._withFailure(e) : queued,
            ];
          }
          return;
        }
        if (!ref.mounted) {
          return;
        }
        state = [
          for (final queued in state)
            if (!identical(queued, item)) queued,
        ];
      }
    } finally {
      _flushing = false;
      if (ref.mounted) {
        _forgetWhenEmpty();
      }
    }
  }

  void _forgetWhenEmpty() {
    if (state.isNotEmpty) {
      return;
    }
    ref.read(_pendingSpaceSendTargetsProvider.notifier).removeSpace(spaceId);
  }
}

/// Per-space pending-send state (see [PendingSpaceSendsNotifier]).
final pendingSpaceSendsProvider =
    NotifierProvider.family<
      PendingSpaceSendsNotifier,
      List<PendingSpaceSend>,
      String
    >(PendingSpaceSendsNotifier.new);

typedef _PendingSendTarget = ({String workspaceId, String spaceId});

/// The spaces that currently hold a parked message, with the workspace each
/// was parked in: what [pendingSpaceSendsFlushProvider] has to watch.
class _PendingSpaceSendTargets extends Notifier<Set<_PendingSendTarget>> {
  @override
  Set<_PendingSendTarget> build() => const {};

  void add(_PendingSendTarget target) {
    if (!state.contains(target)) {
      state = {...state, target};
    }
  }

  void removeSpace(String spaceId) {
    if (state.any((t) => t.spaceId == spaceId)) {
      state = {
        for (final t in state)
          if (t.spaceId != spaceId) t,
      };
    }
  }
}

final _pendingSpaceSendTargetsProvider =
    NotifierProvider<_PendingSpaceSendTargets, Set<_PendingSendTarget>>(
      _PendingSpaceSendTargets.new,
    );

/// Drains each space's parked messages once that space is ready.
///
/// A side-effect sink watched from `ControlCenterApp`, which is what makes it
/// the one listener Riverpod never pauses: a parked message sends whether or
/// not its conversation is on screen when provisioning finishes.
///
/// Readiness is read off the space's own row in the workspace the message was
/// parked in, and a row the stream has not delivered is not ready. That is
/// stricter than `spaceProvisioningStatusProvider` on purpose: it answers
/// `ready` for a missing row and follows the active workspace, so it would
/// send into a space still cloning on a transient miss or a workspace switch.
/// The check runs whenever the set of waiting spaces changes as well as when
/// a status does, so a space that became ready unobserved still drains.
final pendingSpaceSendsFlushProvider = Provider<void>((ref) {
  for (final target in ref.watch(_pendingSpaceSendTargetsProvider)) {
    ref.listen<SpaceProvisioningStatus?>(
      workspaceSpacesProvider(target.workspaceId).select(
        (spaces) => spaces.value
            ?.where((space) => space.id == target.spaceId)
            .firstOrNull
            ?.provisioningStatus,
      ),
      (_, status) {
        if (status != SpaceProvisioningStatus.ready) {
          return;
        }
        // Deferred: the first call fires while this provider builds, and a
        // provider may not change another one from inside its own build.
        unawaited(
          Future<void>.microtask(
            ref.read(pendingSpaceSendsProvider(target.spaceId).notifier).flush,
          ),
        );
      },
      fireImmediately: true,
    );
  }
});

/// Triggers a host-side re-provision of a space's workspace after a failure.
/// Calls `messaging.retrySpaceProvisioning`, which re-runs the background
/// worktree + overlay + `.mcp.json` setup and flips the status back to
/// `provisioning` → `ready`/`failed`.
final retrySpaceProvisioningProvider =
    Provider<Future<void> Function(String workspaceId, String spaceId)>((ref) {
      return RemoteMessagingRepository(
        ref.watch(rpcClientProvider),
      ).retrySpaceProvisioning;
    });

/// Stops a space's in-flight workspace preparation.
///
/// Calls `messaging.cancelSpaceProvisioning`, which KILLS the running
/// clone/fetch on the host — not merely the client's waiting — checks out no
/// further repo and flips the space to `cancelled` (from where the banner's
/// Retry re-provisions).
final cancelSpaceProvisioningProvider =
    Provider<Future<void> Function(String workspaceId, String spaceId)>((ref) {
      return RemoteMessagingRepository(
        ref.watch(rpcClientProvider),
      ).cancelSpaceProvisioning;
    });
