/// Where a participant currently is, down to the artifact (PRD 16 §3).
///
/// A typed tagged union carried on the ephemeral presence lane — never
/// persisted. Compact wire keys (`t` = tag) because cursor-cadence presence
/// updates ride it at up to 10 Hz.
sealed class PresenceLocus {
  const PresenceLocus();

  /// Parses a locus from its wire map; null for a tag this build does not
  /// read, which is simply not rendered.
  static PresenceLocus? fromWire(Map<String, dynamic> wire) {
    // A client sends this: a field of the wrong type reads as missing.
    String? text(String key) => switch (wire[key]) {
      final String value => value,
      _ => null,
    };
    int? number(String key) => switch (wire[key]) {
      final num value => value.toInt(),
      _ => null,
    };
    switch (wire['t']) {
      case 'sp':
        return SpaceLocus(spaceId: text('c') ?? '', conversationId: text('cv'));
      case 'file':
        return FileLocus(
          repoId: text('r') ?? '',
          path: text('p') ?? '',
          line: number('l'),
        );
      case 'pr':
        return PrLocus(
          repoFullName: text('r') ?? '',
          prNumber: number('n') ?? 0,
        );
      case 'tk':
        return TicketLocus(ticketId: text('id') ?? '');
      case 'plan':
        return PlanNodeLocus(
          orchestrationId: text('o') ?? '',
          nodeId: text('n') ?? '',
        );
      default:
        return null;
    }
  }

  /// Serializes to the compact wire map.
  Map<String, dynamic> toWire();

  /// A short, human-readable label for roster rows and follow toasts
  /// (workspace metadata only — never file contents).
  String get label;
}

/// Viewing / typing in a space, optionally down to the conversation.
class SpaceLocus extends PresenceLocus {
  /// Creates a [SpaceLocus].
  const SpaceLocus({required this.spaceId, this.conversationId});

  /// The space id — what `/workspaces/:w/spaces/:spaceId` names.
  final String spaceId;

  /// The conversation within [spaceId], when the participant is in a specific
  /// one. A space holds parallel conversations and a conversation id is NEVER
  /// a space id, so this cannot be folded into [spaceId]: following someone
  /// needs the space to route to AND the conversation to focus.
  final String? conversationId;

  @override
  Map<String, dynamic> toWire() => {
    't': 'sp',
    'c': spaceId,
    'cv': ?conversationId,
  };

  @override
  String get label => 'space';

  @override
  bool operator ==(Object other) =>
      other is SpaceLocus &&
      other.spaceId == spaceId &&
      other.conversationId == conversationId;

  @override
  int get hashCode => Object.hash('sp', spaceId, conversationId);
}

/// Viewing / editing a file (optionally a specific line).
class FileLocus extends PresenceLocus {
  /// Creates a [FileLocus].
  const FileLocus({required this.repoId, required this.path, this.line});

  /// The repo the file belongs to.
  final String repoId;

  /// Worktree-relative path.
  final String path;

  /// 1-based line, when known.
  final int? line;

  @override
  Map<String, dynamic> toWire() => {
    't': 'file',
    'r': repoId,
    'p': path,
    'l': ?line,
  };

  @override
  String get label => line == null ? path : '$path:$line';

  @override
  bool operator ==(Object other) =>
      other is FileLocus &&
      other.repoId == repoId &&
      other.path == path &&
      other.line == line;

  @override
  int get hashCode => Object.hash('file', repoId, path, line);
}

/// Viewing a pull request.
class PrLocus extends PresenceLocus {
  /// Creates a [PrLocus].
  const PrLocus({required this.repoFullName, required this.prNumber});

  /// `owner/repo`.
  final String repoFullName;

  /// The PR number.
  final int prNumber;

  @override
  Map<String, dynamic> toWire() => {
    't': 'pr',
    'r': repoFullName,
    'n': prNumber,
  };

  @override
  String get label => '$repoFullName#$prNumber';

  @override
  bool operator ==(Object other) =>
      other is PrLocus &&
      other.repoFullName == repoFullName &&
      other.prNumber == prNumber;

  @override
  int get hashCode => Object.hash('pr', repoFullName, prNumber);
}

/// Viewing / editing a ticket.
class TicketLocus extends PresenceLocus {
  /// Creates a [TicketLocus].
  const TicketLocus({required this.ticketId});

  /// The ticket id.
  final String ticketId;

  @override
  Map<String, dynamic> toWire() => {'t': 'tk', 'id': ticketId};

  @override
  String get label => 'ticket';

  @override
  bool operator ==(Object other) =>
      other is TicketLocus && other.ticketId == ticketId;

  @override
  int get hashCode => Object.hash('tk', ticketId);
}

/// Viewing / editing a plan node (an orchestration proposal step).
class PlanNodeLocus extends PresenceLocus {
  /// Creates a [PlanNodeLocus].
  const PlanNodeLocus({required this.orchestrationId, required this.nodeId});

  /// The orchestration id.
  final String orchestrationId;

  /// The plan node id.
  final String nodeId;

  @override
  Map<String, dynamic> toWire() => {
    't': 'plan',
    'o': orchestrationId,
    'n': nodeId,
  };

  @override
  String get label => 'plan';

  @override
  bool operator ==(Object other) =>
      other is PlanNodeLocus &&
      other.orchestrationId == orchestrationId &&
      other.nodeId == nodeId;

  @override
  int get hashCode => Object.hash('plan', orchestrationId, nodeId);
}
