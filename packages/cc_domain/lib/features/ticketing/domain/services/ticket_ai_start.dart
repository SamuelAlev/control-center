import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';

/// What "Start with AI" on a ticket asks the server to create.
///
/// The rule ([TicketAiStart.plan]) creates nothing itself. The server, in
/// order: creates a conversation in [spaceId] named [conversationTitle] on
/// [runSettings], records it on the ticket
/// (`TicketWorkflowService.attachConversation`), then enqueues one wake for
/// that conversation's agent with [wakeReason], [wakeDedupKey] and
/// [wakePayload] (the ticket's text rides inside the wake-data envelope).
class TicketAiStart {
  /// Creates a [TicketAiStart].
  TicketAiStart({
    required this.workspaceId,
    required this.ticketId,
    required this.spaceId,
    required this.conversationTitle,
    required this.runSettings,
    required this.wakePayload,
  }) {
    for (final (value, name) in [
      (workspaceId, 'workspaceId'),
      (ticketId, 'ticketId'),
      (spaceId, 'spaceId'),
      (conversationTitle, 'conversationTitle'),
    ]) {
      if (value.trim().isEmpty) {
        throw ArgumentError.value(value, name, 'must not be empty');
      }
    }
  }

  /// Refusal kind: the ticket already has a conversation.
  static const String alreadyStartedKind = 'ticket_already_started';

  /// Refusal kind: the ticket is done, failed or cancelled.
  static const String closedKind = 'ticket_closed';

  /// Refusal kind: the ticket belongs to no space to open the conversation in.
  static const String noSpaceKind = 'ticket_space_missing';

  /// Refusal kind: the workspace has no default model (`run_settings_missing`).
  static const String runSettingsMissingKind = 'run_settings_missing';

  /// The longest conversation title [plan] makes.
  static const int maxTitleChars = 120;

  /// The workspace of the ticket.
  final String workspaceId;

  /// The ticket being started.
  final String ticketId;

  /// The space the conversation is created in: the ticket's own.
  final String spaceId;

  /// The new conversation's title.
  final String conversationTitle;

  /// The new conversation's lane, model and effort: the workspace default.
  final RunSettings runSettings;

  /// The text the wake carries: the ticket's key, title, link and body.
  final String wakePayload;

  /// The wake's reason.
  WakeReason get wakeReason => WakeReason.assignment;

  /// The wake's dedup key: one start per ticket.
  String get wakeDedupKey => 'ticket-start:$ticketId';

  /// Decides whether [ticket] can be started with AI and, when it can, what
  /// to create, on [workspaceDefault] (the workspace's default run settings).
  static TicketAiStartDecision plan({
    required Ticket ticket,
    required RunSettings? workspaceDefault,
  }) {
    final existing = ticket.conversationId;
    if (existing != null) {
      return TicketAiStartRefused(alreadyStartedKind, conversationId: existing);
    }
    if (ticket.isTerminal) {
      return const TicketAiStartRefused(closedKind);
    }
    final space = ticket.spaceId;
    if (space == null || space.isEmpty) {
      return const TicketAiStartRefused(noSpaceKind);
    }
    if (workspaceDefault == null) {
      return const TicketAiStartRefused(runSettingsMissingKind);
    }
    return TicketAiStartPlanned(
      TicketAiStart(
        workspaceId: ticket.workspaceId,
        ticketId: ticket.id,
        spaceId: space,
        conversationTitle: _title(ticket),
        runSettings: workspaceDefault,
        wakePayload: _payload(ticket),
      ),
    );
  }

  static String _title(Ticket ticket) {
    final key = ticket.externalKey;
    final full = ticket.isRemote && key != null
        ? '$key ${ticket.title}'
        : ticket.title;
    final oneLine = full.replaceAll(RegExp(r'\s+'), ' ').trim();
    return oneLine.length <= maxTitleChars
        ? oneLine
        : '${oneLine.substring(0, maxTitleChars - 1)}…';
  }

  static String _payload(Ticket ticket) {
    final key = ticket.isRemote ? ticket.displayKey : ticket.id;
    final out = StringBuffer('Ticket $key: ${ticket.title}');
    final url = ticket.url;
    if (url != null && url.isNotEmpty) {
      out.write('\n$url');
    }
    final body = ticket.description?.trim();
    if (body != null && body.isNotEmpty) {
      out.write('\n\n$body');
    }
    return out.toString();
  }
}

/// The answer of [TicketAiStart.plan].
sealed class TicketAiStartDecision {
  const TicketAiStartDecision();
}

/// The ticket can be started: create what [start] says.
final class TicketAiStartPlanned extends TicketAiStartDecision {
  /// Creates a [TicketAiStartPlanned].
  const TicketAiStartPlanned(this.start);

  /// What to create.
  final TicketAiStart start;
}

/// The ticket cannot be started; [kind] is one of the `TicketAiStart.*Kind`
/// refusal kinds, the `data.kind` a client localizes.
final class TicketAiStartRefused extends TicketAiStartDecision {
  /// Creates a [TicketAiStartRefused].
  const TicketAiStartRefused(this.kind, {this.conversationId});

  /// The refusal kind.
  final String kind;

  /// The conversation the ticket already has, for
  /// [TicketAiStart.alreadyStartedKind].
  final String? conversationId;
}
