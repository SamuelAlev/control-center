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

  /// The most findings listed in full. Past this the rest are counted, most
  /// severe first, so a runaway reviewer cannot crowd the verifier's prompt
  /// out of its own instructions.
  static const int maxListed = 40;

  /// The most of one finding's text that is quoted.
  static const int maxClaimChars = 420;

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
  for (final entry in open.take(OpenFindingsLedger.maxListed)) {
    final p = entry.payload;
    final path = p.anchor.filePath;
    final start = p.anchor.lineNumber;
    final end = p.anchor.lineEnd;
    final where = path == null
        ? 'no file'
        : '$path${start == null ? '' : ':$start'}'
              '${start != null && end != null && end > start ? '-$end' : ''}';
    final carried = carriedOverIds.contains(entry.message.id)
        ? ' · carried over from an earlier pass'
        : '';
    final claim = entry.message.content.trim().replaceAll(RegExp(r'\s+'), ' ');
    final quoted = claim.length <= OpenFindingsLedger.maxClaimChars
        ? claim
        : '${claim.substring(0, OpenFindingsLedger.maxClaimChars)}…';
    buf
      ..writeln(
        '- id `${entry.message.id}` · `$where` · '
        '${p.effectiveSeverity.wireName} · '
        '${(p.confidence * 100).round()}% · filed by '
        '`${entry.message.senderId}`$carried',
      )
      ..writeln('  $quoted');
    if (p.fixSuggestion != null) {
      buf.writeln('  (carries a `fix_suggestion`; check it too)');
    }
  }
  final rest = open.length - OpenFindingsLedger.maxListed;
  if (rest > 0) {
    buf.writeln(
      '\n$rest more are open and not listed here (the least severe). Leave '
      'them as they are.',
    );
  }
  return buf.toString().trimRight();
}
