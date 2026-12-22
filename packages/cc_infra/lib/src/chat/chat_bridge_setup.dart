part of 'chat_bridge_service.dart';

/// A space's workspace setup on the card a request opened: progress while
/// the repositories are prepared, a catch-up for a card opened late, and an
/// error finish for a card no turn took over.
extension _ChatBridgeSetup on ChatBridgeService {
  /// Reports a space's workspace setup on the card the request already opened.
  ///
  /// A first mention clones every repo the agent will work in — minutes, during
  /// which the agent has said nothing. The card that said "Working on it…" now
  /// says "Cloning acme/widgets…" and the turn that follows takes it over.
  void _onSetup(SpaceProvisioningChanged event) {
    // Setup only reaches the reader as a card on an open stream: a whole post
    // would be a second message that the answer then arrives beneath.
    if (!_cardsOn ||
        !_can.streaming ||
        _streamingAvailable == false ||
        event.workspaceId != workspaceId) {
      return;
    }
    final target = _targets[event.spaceId];
    if (target == null || !_awaitingRequest.contains(event.spaceId)) {
      return;
    }
    // A card is already reporting a turn in this space and its own narration
    // is newer than anything setup has to say. Deliberately not "a run is
    // registered": dispatch registers the run and *then* waits for the workspace
    // it is being cloned for and a run that has not said a word yet is exactly
    // the silence this card exists to fill.
    if (_relays.values.any((relay) => relay.ccSpaceId == event.spaceId)) {
      return;
    }
    // A mention already opened a card; `ready` on a warm space that somehow
    // never did is left quiet rather than flashing "Starting the agent…".
    if (event.status == SpaceProvisioningStatus.ready &&
        !_setupRelays.containsKey(event.spaceId)) {
      return;
    }
    final relay = _setupRelays.putIfAbsent(
      event.spaceId,
      () => _TurnRelay(
        target: target,
        ccSpaceId: event.spaceId,
        // Not the turn's id — there is no turn yet. The card outlives setup, so
        // its id must survive being adopted by the turn that follows.
        cardId: 'setup-${event.spaceId}',
        title: target.requestTitle ?? _genericCardTitle,
        link: _cardLink(event.spaceId),
      ),
    );
    relay.setSetupNote(_setupNote(event));
    // Stopped counts the same as failed here: no turn is coming, so the card
    // must be closed rather than left spinning.
    if (event.status.isStopped) {
      _awaitingRequest.remove(event.spaceId);
      unawaited(_closeUnclaimedSetupCard(event.spaceId));
      return;
    }
    if (relay.hasCardUpdate) {
      relay.scheduleFlush(
        _flushInterval,
        () => _flush(relay, finish: false, outcome: null),
      );
    }
  }

  /// Paints a setup card from the space row when events raced the inbound
  /// handler: provisioning starts in `createSpace`, the first announce can
  /// land before `_awaitingRequest` contains the id.
  Future<void> _catchUpSetup(String ccSpaceId) async {
    try {
      final space = await _messages.getSpaceById(workspaceId, ccSpaceId);
      if (space == null ||
          space.provisioningStatus == SpaceProvisioningStatus.ready) {
        return;
      }
      _onSetup(
        SpaceProvisioningChanged(
          workspaceId: workspaceId,
          spaceId: ccSpaceId,
          status: space.provisioningStatus,
          step: space.provisioningStep,
          occurredAt: _clock(),
        ),
      );
    } on Object catch (e) {
      _warn('catching up on setup for $ccSpaceId failed: $e');
    }
  }

  /// What the card says while a space's workspace is being built.
  ///
  /// Server-side copy, like every other line the bridge writes: there is no
  /// `BuildContext` here and the provider does not tell us the reader's
  /// language. The desktop's localized banner says the same things.
  static String? _setupNote(SpaceProvisioningChanged event) =>
      switch (event.status) {
        SpaceProvisioningStatus.provisioning => switch (event.step) {
          SpaceProvisioningStep(
            kind: SpaceProvisioningStepKind.repo,
            :final subject,
          )
              when subject.isNotEmpty =>
            'Cloning $subject…',
          SpaceProvisioningStep(
            kind: SpaceProvisioningStepKind.prCheckout,
            :final subject,
          )
              when subject.isNotEmpty =>
            'Checking out the pull request in $subject…',
          SpaceProvisioningStep(
            kind: SpaceProvisioningStepKind.provisionTasks,
            :final subject,
          )
              when subject.isNotEmpty =>
            'Running worktree tasks for $subject…',
          SpaceProvisioningStep(
            kind: SpaceProvisioningStepKind.agent,
            :final subject,
          )
              when subject.isNotEmpty =>
            'Setting up $subject…',
          _ => 'Preparing the workspace…',
        },
        // Setup is done but the agent has not spoken yet, which is the same
        // wait a warm space has — so the card says what it is waiting for.
        SpaceProvisioningStatus.ready => 'Starting the agent…',
        SpaceProvisioningStatus.failed =>
          'Workspace setup failed — details are in Control Center.',
        SpaceProvisioningStatus.cancelled =>
          'Workspace setup was stopped — details are in Control Center.',
      };

  /// Closes a setup card that no turn ever adopted.
  ///
  /// Called when dispatch throws or provisioning fails. A card that was never
  /// sent is dropped: nothing was shown, so there is nothing to correct. One
  /// that already reached the reader is finished as an error rather than left
  /// spinning on an open stream.
  Future<void> _closeUnclaimedSetupCard(String ccSpaceId) async {
    if (_registry.activeIn(ccSpaceId).isNotEmpty) {
      return;
    }
    final relay = _setupRelays.remove(ccSpaceId);
    if (relay == null) {
      return;
    }
    relay.cancelFlush();
    if (relay.handle != null || relay.hasCardUpdate) {
      await relay.sequence(
        () => _flush(relay, finish: true, outcome: TurnOutcome.failed),
      );
    }
    relay.dispose();
  }
}
