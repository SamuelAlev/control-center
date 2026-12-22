part of 'ticket_detail_screen.dart';

extension _TicketAiStartAction on _TicketDetailScreenState {
  /// "Start with AI": the server opens a conversation for [ticket] in its
  /// space on the workspace's default model and the phone moves into it. A
  /// ticket that already has one opens that conversation instead.
  Future<void> _startWithAi(TicketDto ticket, String workspaceId) async {
    final l10n = AppLocalizations.of(context);
    final spaceId = ticket.spaceId;
    void open(String conversationId) {
      if (spaceId == null || !mounted) return;
      context.push(
        remoteSpaceLocation(
          workspaceId: workspaceId,
          spaceId: spaceId,
          conversationId: conversationId,
        ),
      );
    }

    String? refusal;
    await _run(workspaceId, (repo) async {
      try {
        open(await repo.startWithAi(workspaceId, ticket.id));
      } on RunSettingsMissingException {
        refusal = l10n.ticketStartNoModel;
      } on TicketAiStartRefusedException catch (e) {
        if (e.code == TicketAiStart.alreadyStartedKind &&
            e.conversationId != null) {
          open(e.conversationId!);
          return;
        }
        refusal = switch (e.code) {
          TicketAiStart.closedKind => l10n.ticketStartClosed,
          TicketAiStart.noSpaceKind => l10n.ticketStartNoSpace,
          _ => l10n.ticketStartAlreadyStarted,
        };
      }
    });
    final text = refusal;
    if (text != null && mounted) _setError(text);
  }
}
