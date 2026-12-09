import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_axis.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_verdict.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/pr_review/providers/review_artifact_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

const _space = 'space-1';

Message _finding(String id, ReviewNodeStatus status) => Message(
  id: id,
  spaceId: _space,
  conversationId: _space,
  senderId: 'agent-a',
  senderType: SenderType.agent,
  content: 'Injection in the query builder',
  messageType: MessageType.reviewNode,
  createdAt: DateTime.utc(2026, 12, 8),
  metadata: ReviewNodePayload(
    kind: ReviewNodeKind.bug,
    priority: ReviewNodePriority.p0,
    confidence: 0.9,
    anchor: const ReviewNodeAnchor(filePath: 'lib/db.dart', lineNumber: 4),
    status: status,
  ).toMetadata(),
);

Message _summary(ReviewVerdict finalized) => Message(
  id: 'summary',
  spaceId: _space,
  conversationId: _space,
  senderId: 'ceo',
  senderType: SenderType.agent,
  content: '# Review summary',
  messageType: MessageType.reviewSummary,
  createdAt: DateTime.utc(2026, 12, 8, 1),
  metadata: finalized.toMetadata(),
);

const _blocked = ReviewVerdict(
  overall: ReviewVerdictOverall.block,
  confidence: 0.9,
  explanation: 'One critical finding.',
  counts: {ReviewNodePriority.p0: 1},
);

Future<ReviewVerdict> _verdictFor(List<Message> messages) async {
  final container = ProviderContainer(
    overrides: [
      spaceWideMessagesProvider(
        _space,
      ).overrideWith((ref) => Stream.value(messages)),
    ],
  );
  addTearDown(container.dispose);
  final sub = container.listen(reviewArtifactProvider(_space), (_, _) {});
  addTearDown(sub.close);
  await container.read(spaceWideMessagesProvider(_space).future);
  return container.read(reviewArtifactProvider(_space))!.verdict;
}

void main() {
  test('the verdict follows the findings as they stand now', () async {
    // The stored verdict is frozen when the review finalizes. Shown as is,
    // it went on saying Block after the blocking finding was dismissed,
    // while publishing posted the verdict of what was left.
    final stillOpen = await _verdictFor([
      _finding('f1', ReviewNodeStatus.open),
      _summary(_blocked),
    ]);
    expect(stillOpen.overall, ReviewVerdictOverall.block);

    final dismissed = await _verdictFor([
      _finding('f1', ReviewNodeStatus.dismissed),
      _summary(_blocked),
    ]);
    expect(dismissed.overall, ReviewVerdictOverall.ship);
    expect(dismissed.p0Count, 0);
  });

  test('a gate the review finalized with still holds', () async {
    final gated = _blocked.withAxisResults(const [
      ReviewAxisResult(
        axis: ReviewAxis.security,
        verdict: ReviewAxisVerdict.partial,
        findingsCount: 0,
        gated: true,
        confidence: 0,
      ),
    ]);
    final verdict = await _verdictFor([
      _finding('f1', ReviewNodeStatus.dismissed),
      _summary(gated),
    ]);
    expect(verdict.overall, ReviewVerdictOverall.hold);
  });
}
