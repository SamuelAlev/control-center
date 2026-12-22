part of 'space_screen.dart';

extension _SpaceComposer on _SpaceScreenState {
  /// The composer's model chip; a failed write of the choice shows where a
  /// failed send does. While no provider is connected, or the model list
  /// could not be read, the notice above it says so.
  Widget _runSettingsChip(bool writable) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    mainAxisSize: MainAxisSize.min,
    children: [
      RunProviderNoticeSlot(workspaceId: _scope.workspaceId),
      Align(
        alignment: AlignmentDirectional.centerStart,
        child: ConversationRunSettingsChip(
          settingsKey: _scope,
          enabled: writable && !_sending,
          draft: _draft,
        ),
      ),
    ],
  );

  /// False once the server said no model can run here: the send button is
  /// off and the draft stays.
  bool get _providersReady => watchRunProvidersReady(ref, _scope.workspaceId);

  /// Whether a send of [text] can start a run: the conversation's model, the
  /// person's last pick or the workspace default. With none, the model sheet
  /// opens instead and the draft stays. A slash command, or settings still
  /// loading, go to the server, which refuses with the same kind.
  bool _runSettingsReady(String text) {
    final settings = ref.read(phoneConversationRunSettingsProvider(_scope));
    if (text.startsWith('/') ||
        !settings.loaded ||
        settings.effective != null) {
      return true;
    }
    _askForRunSettings(refusal: null).ignore();
    return false;
  }

  /// Opens the model sheet ([pickRunSettingsForDraft]); after a [refusal]
  /// it does not offer the workspace default when that is what was refused.
  Future<void> _askForRunSettings({required Object? refusal}) =>
      pickRunSettingsForDraft(
        context: context,
        ref: ref,
        key: _scope,
        draft: _draft,
        refusal: refusal,
      );

  /// The draft's failure in words: a steering refusal by its kind, any
  /// other failure as it is. The draft stays for a retry.
  String? _draftErrorText() {
    final error = _draft.error;
    return error == null
        ? null
        : steeringFailureText(AppLocalizations.of(context), error);
  }

  Future<void> _attach() async {
    final picked = await pickAttachments();
    if (!mounted || picked.isEmpty) return;
    // Resolved while mounted: the draft outlives this screen, so uploads that
    // finish after the person leaves the thread must not touch `ref`.
    final endpoint = ref.read(mediaEndpointProvider).value;
    final rejected = picked
        .where((file) => !attachmentFitsLane(file.bytes.length))
        .toList();
    final accepted = [
      for (final file in picked)
        if (!rejected.contains(file)) DraftAttachment(file),
    ];
    _set(
      () => _attachError = rejected.isEmpty
          ? null
          : AppLocalizations.of(context).attachmentsTooLarge(
              rejected.length,
              rejected.map((file) => file.name).join(', '),
            ),
    );
    _pending.addAll(accepted);
    _draft.changed();
    for (final file in accepted) {
      await _upload(file, endpoint);
    }
  }

  /// The retry of one failed file, from the composer while it is on screen.
  Future<void> _uploadDraftAttachment(DraftAttachment file) =>
      _upload(file, ref.read(mediaEndpointProvider).value);

  Future<void> _upload(
    DraftAttachment file,
    RemoteMediaEndpoint? endpoint,
  ) async {
    if (file.uploading || file.stored != null || !_pending.contains(file)) {
      return;
    }
    file.uploading = true;
    file.error = null;
    _draft.changed();
    try {
      if (endpoint == null) {
        throw StateError('Secure upload connection unavailable');
      }
      file.stored = await uploadAttachment(
        picked: file.picked,
        workspaceId: widget.workspaceId,
        endpoint: endpoint,
        order: _pending.indexOf(file),
      );
    } catch (error) {
      file.error = error;
      _draft.error = error;
    } finally {
      file.uploading = false;
      if (_pending.every((item) => item.error == null)) _draft.error = null;
      _draft.changed();
    }
  }

  Future<void> _removeAttachment(DraftAttachment file) async {
    if (_sending || file.uploading) return;
    try {
      if (file.stored case final stored?) {
        final client = ref.read(rpcClientProvider).value;
        if (client == null) throw StateError('Connection unavailable');
        await client.call('files.discard', {
          'workspace_id': widget.workspaceId,
          'file_id': stored.fileId,
        });
      }
      _pending.remove(file);
      if (_pending.every((item) => item.error == null)) _draft.error = null;
    } catch (error) {
      _draft.error = error;
    }
    _draft.changed();
  }

  Future<void> _send() async {
    if (!_draft.ready) return;
    final text = _composer.text.trim();
    if (text.isEmpty && _pending.isEmpty) return;
    final draft = _draft;
    final scope = _scope;
    final client = ref.read(rpcClientProvider).value;
    if (client == null ||
        ref.read(activeWorkspaceIdProvider).value != scope.workspaceId ||
        ref.read(workspaceRoleProvider).value?.canWrite != true) {
      draft.error = StateError(
        'Authenticated workspace connection unavailable',
      );
      draft.changed();
      return;
    }
    final active =
        (ref.read(activeRunLogsProvider(scope.conversationId)).value ??
                const <AgentRunLogDto>[])
            .any(
              (run) =>
                  const ['pending', 'running', 'paused'].contains(run.status),
            );
    if (!active && !_runSettingsReady(text)) return;
    final analytics = ref.read(analyticsProvider);
    draft.sending = true;
    draft.error = null;
    _attachError = null;
    draft.changed();
    Object? refusal;
    try {
      final stored = [for (final file in draft.attachments) file.stored!];
      final refs = stored.map((file) => '@[file:${file.name}]').join(' ');
      final content = refs.isEmpty
          ? text
          : text.isEmpty
          ? refs
          : '$text\n\n$refs';
      final intent = draft.intentKey(
        '$content\u0000${stored.map((file) => file.fileId).join(',')}',
      );
      final dispatch = RemoteMessagingDispatch(client);
      final queued = draft.queueForIntent(active)
          ? await dispatch.enqueueSteering(
              workspaceId: scope.workspaceId,
              spaceId: scope.spaceId,
              conversationId: scope.conversationId,
              content: content,
              attachments: [for (final file in stored) file.toJson()],
              idempotencyKey: '$intent:queue',
            )
          : null;
      if (queued == null) {
        // The person's last pick is written to the conversation first, so
        // the run starts on what the chip showed.
        await ref
            .read(phoneConversationRunSettingsProvider(scope).notifier)
            .commitPending();
        await dispatch.sendAndDispatch(
          scope.workspaceId,
          scope.spaceId,
          content,
          conversationId: scope.conversationId,
          metadata: stored.isEmpty
              ? null
              : {
                  'attachments': [for (final file in stored) file.toJson()],
                },
          idempotencyKey: '$intent:send',
        );
      }
      analytics.track(
        AnalyticsEvents.messageSent(
          workspaceId: scope.workspaceId,
          spaceId: scope.spaceId,
          conversationId: scope.conversationId,
          delivery: queued == null
              ? AnalyticsEvents.messageDeliverySend
              : AnalyticsEvents.messageDeliverySteer,
          charCount: text.length,
          attachmentCount: stored.length,
          mentionCount: 0,
        ),
      );
      draft.sent();
    } catch (error) {
      // Text, uploads and the action key survive; a retry reuses the server's
      // write ledger. Every refusal is said, so a send refused again after a
      // pick never just reopens the sheet. With no model, or one the
      // workspace cannot run, the person also picks one.
      draft.error = error;
      if (isRunSettingsRefusal(error)) refusal = error;
    } finally {
      draft.sending = false;
      draft.changed();
    }
    if (refusal != null && mounted) await _askForRunSettings(refusal: refusal);
  }
}
