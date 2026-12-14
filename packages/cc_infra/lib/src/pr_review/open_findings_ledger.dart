import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/review_studio_repository.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';

/// Lists a review space's open findings for the verifier: one entry per
/// finding with the id a status tool takes, where it points, how much its
/// reviewer says it weighs, and the claim itself.
///
/// The findings are filed in each reviewer's own stream, so only a
/// space-wide read sees all of them. Findings a finalized earlier pass
/// already reported are marked as carried over: those are the ones a new
/// commit may have fixed.
class OpenFindingsLedger {
  /// Creates an [OpenFindingsLedger].
  const OpenFindingsLedger({
    required this._messaging,
    required this._reviewSpaces,
    required this._runSnapshots,
  });

  final MessagingRepository _messaging;
  final ReviewSpaceRepository _reviewSpaces;
  final ReviewRunSnapshotRepository _runSnapshots;

  /// The most findings quoted at full length ([maxClaimChars]). Critical and
  /// major findings are always quoted in full, whatever their number.
  static const int maxListed = 40;

  /// The most findings listed at all. Everything open is listed up to here,
  /// because everything open is published: a finding the verifier was never
  /// shown reaches the pull request unchecked. Past [maxListed] an entry is
  /// cut to [compactClaimChars], which keeps a runaway reviewer from crowding
  /// the verifier's instructions out of its own prompt.
  static const int maxTotal = 150;

  /// The most of one finding's text that is quoted.
  static const int maxClaimChars = 420;

  /// The most of a finding's text quoted once [maxListed] have been listed.
  static const int compactClaimChars = 160;

  /// The most dismissed findings listed for the second check.
  static const int maxDismissedListed = 20;

  /// The ledger for [spaceId], or an empty string when nothing is open.
  Future<String> render({
    required String workspaceId,
    required String spaceId,
  }) async {
    final messages = await _messaging.getSpaceMessages(workspaceId, spaceId);
    final carried = await _carriedOverIds(workspaceId, spaceId);
    return renderOpenFindingsLedger(messages, carriedOverIds: carried);
  }

  Future<Set<String>> _carriedOverIds(
    String workspaceId,
    String spaceId,
  ) async {
    try {
      final association = await _reviewSpaces
          .watchBySpace(workspaceId, spaceId)
          .first;
      if (association == null || association.prExternalId.isEmpty) {
        return const {};
      }
      final previous = await _runSnapshots.latestForPr(
        workspaceId,
        association.prExternalId,
      );
      return {...?previous?.fingerprints.map((f) => f.messageId)};
    } on Object {
      // Without the earlier pass every finding reads as new, which only
      // costs the "fixed since" check.
      return const {};
    }
  }
}

/// Renders the ledger from a space's [messages]. Findings whose id is in
/// [carriedOverIds] are marked as reported by an earlier pass.
String renderOpenFindingsLedger(
  List<Message> messages, {
  required Set<String> carriedOverIds,
}) {
  final open = <({Message message, ReviewNodePayload payload})>[];
  for (final m in messages) {
    if (m.messageType != MessageType.reviewNode) {
      continue;
    }
    final payload = ReviewNodePayload.fromMetadata(m.metadata);
    if (payload == null || payload.isDuplicate) {
      continue;
    }
    if (payload.status != ReviewNodeStatus.open &&
        payload.status != ReviewNodeStatus.consensusReady) {
      continue;
    }
    open.add((message: m, payload: payload));
  }
  if (open.isEmpty) {
    return '';
  }
  open.sort((a, b) {
    final bySeverity = a.payload.effectiveSeverity.index.compareTo(
      b.payload.effectiveSeverity.index,
    );
    return bySeverity != 0
        ? bySeverity
        : a.message.createdAt.compareTo(b.message.createdAt);
  });

  final buf = StringBuffer();
  var listed = 0;
  for (final entry in open.take(OpenFindingsLedger.maxTotal)) {
    final p = entry.payload;
    final weighty =
        p.effectiveSeverity == ReviewFindingSeverity.critical ||
        p.effectiveSeverity == ReviewFindingSeverity.major;
    final full = weighty || listed < OpenFindingsLedger.maxListed;
    listed++;
    final carried = carriedOverIds.contains(entry.message.id)
        ? ' · carried over from an earlier pass'
        : '';
    buf
      ..writeln(
        '- id `${entry.message.id}` · `${_where(p)}` · '
        '${p.effectiveSeverity.wireName} · '
        '${(p.confidence * 100).round()}% · filed by '
        '`${entry.message.senderId}`$carried',
      )
      ..writeln(
        '  ${_quote(entry.message.content, full ? OpenFindingsLedger.maxClaimChars : OpenFindingsLedger.compactClaimChars)}',
      );
    if (p.fixSuggestion != null) {
      buf.writeln('  (carries a `fix_suggestion`; check it too)');
    }
  }
  final rest = open.length - OpenFindingsLedger.maxTotal;
  if (rest > 0) {
    buf.writeln(
      '\n$rest more are open and not listed here (the least severe). Leave '
      'them as they are.',
    );
  }
  return buf.toString().trimRight();
}

/// Renders the critical and major findings an agent dismissed at or after
/// [since] (every such finding when [since] is null), without the reasons
/// they were dismissed for: the second check decides from the code.
({String text, int count}) renderAgentDismissedLedger(
  List<Message> messages, {
  required DateTime? since,
}) {
  final dismissed = <({Message message, ReviewNodePayload payload})>[];
  for (final m in messages) {
    if (m.messageType != MessageType.reviewNode) {
      continue;
    }
    final p = ReviewNodePayload.fromMetadata(m.metadata);
    if (p == null ||
        p.isDuplicate ||
        p.status != ReviewNodeStatus.dismissed ||
        !p.statusAutomated) {
      continue;
    }
    if (p.effectiveSeverity != ReviewFindingSeverity.critical &&
        p.effectiveSeverity != ReviewFindingSeverity.major) {
      continue;
    }
    final at = DateTime.tryParse(p.statusUpdatedAt ?? '');
    if (since != null && (at == null || at.isBefore(since))) {
      continue;
    }
    dismissed.add((message: m, payload: p));
  }
  if (dismissed.isEmpty) {
    return (text: '', count: 0);
  }
  dismissed.sort((a, b) {
    final bySeverity = a.payload.effectiveSeverity.index.compareTo(
      b.payload.effectiveSeverity.index,
    );
    return bySeverity != 0
        ? bySeverity
        : a.message.createdAt.compareTo(b.message.createdAt);
  });
  final shown = dismissed.take(OpenFindingsLedger.maxDismissedListed).toList();
  final buf = StringBuffer();
  for (final entry in shown) {
    final p = entry.payload;
    buf
      ..writeln(
        '- id `${entry.message.id}` · `${_where(p)}` · '
        '${p.effectiveSeverity.wireName} · filed by '
        '`${entry.message.senderId}`',
      )
      ..writeln(
        '  ${_quote(entry.message.content, OpenFindingsLedger.maxClaimChars)}',
      );
  }
  return (text: buf.toString().trimRight(), count: shown.length);
}

String _where(ReviewNodePayload p) {
  final path = p.anchor.filePath;
  final start = p.anchor.lineNumber;
  final end = p.anchor.lineEnd;
  return path == null
      ? 'no file'
      : '$path${start == null ? '' : ':$start'}'
            '${start != null && end != null && end > start ? '-$end' : ''}';
}

String _quote(String content, int max) {
  final claim = content.trim().replaceAll(RegExp(r'\s+'), ' ');
  return claim.length <= max ? claim : '${claim.substring(0, max)}…';
}
