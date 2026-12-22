import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_coverage.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_infra/src/pr_review/review_finalizer.dart'
    show reviewNodeAuthor;

/// Reads what the reviewers of one pass opened and filed, from the review
/// space's own messages.
///
/// Each reviewer works in a stream of its own and cannot see another's, so
/// only a space-wide read sees the whole pass. A review space outlives a
/// pass: everything before [ReviewCoverageService.compute]'s `since` belongs
/// to an earlier review of an earlier commit and is left out.
class ReviewCoverageService {
  /// Creates a [ReviewCoverageService].
  const ReviewCoverageService({required this._messaging});

  final MessagingRepository _messaging;

  /// The coverage of the pass that started at [since] (the whole space's
  /// history when null) over [changedFiles].
  Future<ReviewCoverage> compute({
    required String workspaceId,
    required String spaceId,
    required List<String> changedFiles,
    required DateTime? since,
  }) async {
    final messages = await _messaging.getSpaceMessages(workspaceId, spaceId);
    return reviewCoverageFromMessages(
      messages,
      changedFiles: changedFiles,
      since: since,
    );
  }
}

/// Tools whose arguments say what was written, not what was read.
const _filingTools = {
  'add_review_node',
  'confirm_review_node',
  'dismiss_review_node',
  'resolve_review_node',
  'send_message',
  'submit_output',
  'publish_artifact',
};

/// Computes coverage from a space's [messages]. See [ReviewCoverageService].
ReviewCoverage reviewCoverageFromMessages(
  List<Message> messages, {
  required List<String> changedFiles,
  required DateTime? since,
}) {
  final inputsByReviewer = <String, List<String>>{};
  final findings = <({CoverageFinding finding, int rank})>[];
  for (final m in messages) {
    if (since != null && m.createdAt.isBefore(since)) {
      continue;
    }
    if (m.messageType == MessageType.reviewNode) {
      final p = ReviewNodePayload.fromMetadata(m.metadata);
      if (p == null ||
          p.isDuplicate ||
          p.provenance != ReviewFindingProvenance.agent) {
        continue;
      }
      findings.add((
        finding: CoverageFinding(
          title: _title(m.content),
          severity: p.effectiveSeverity.wireName,
          filePath: p.anchor.filePath,
          line: p.anchor.lineNumber,
        ),
        rank: p.effectiveSeverity.index,
      ));
      continue;
    }
    for (final segment in m.transcript) {
      if (segment is! ToolSegment) {
        continue;
      }
      final tool = segment.toolName.split('__').last;
      if (_filingTools.contains(tool)) {
        continue;
      }
      final into = inputsByReviewer.putIfAbsent(reviewNodeAuthor(m), () => []);
      _collectStrings(segment.inputs, into);
    }
  }
  findings.sort((a, b) => a.rank.compareTo(b.rank));
  return computeReviewCoverage(
    changedFiles: changedFiles,
    reads: [
      for (final e in inputsByReviewer.entries)
        ReviewerReads(reviewer: e.key, toolInputs: e.value),
    ],
    findings: [for (final f in findings) f.finding],
  );
}

void _collectStrings(Object? value, List<String> into) {
  switch (value) {
    case final String s when s.isNotEmpty:
      into.add(s);
    case final Map<dynamic, dynamic> m:
      for (final v in m.values) {
        _collectStrings(v, into);
      }
    case final List<dynamic> l:
      for (final v in l) {
        _collectStrings(v, into);
      }
    default:
  }
}

String _title(String content) {
  final first = content.trim().split('\n').first.trim();
  final plain = first.replaceAll('**', '');
  return plain.length <= 160 ? plain : '${plain.substring(0, 160)}…';
}
