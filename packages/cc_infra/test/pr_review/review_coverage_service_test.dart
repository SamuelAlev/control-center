import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_infra/src/pr_review/review_coverage_service.dart';
import 'package:test/test.dart';

final _passStart = DateTime.utc(2026, 12, 14, 10);

Message _turn(
  String id, {
  required String sender,
  required List<(String tool, Map<String, dynamic> inputs)> calls,
  DateTime? at,
}) => Message(
  id: id,
  spaceId: 'space-1',
  conversationId: 'conv-$sender',
  senderId: sender,
  senderType: SenderType.agent,
  content: '',
  messageType: MessageType.agentTurn,
  createdAt: at ?? _passStart.add(const Duration(minutes: 1)),
  metadata: {
    'segments': encodeTranscript([
      for (final (i, call) in calls.indexed)
        ToolSegment(
          toolName: call.$1,
          toolCallId: '$id-$i',
          inputs: call.$2,
          startedAt: _passStart,
        ),
    ]),
  },
);

Message _finding(
  String id, {
  String file = 'lib/a.dart',
  ReviewFindingProvenance provenance = ReviewFindingProvenance.agent,
  ReviewNodePriority priority = ReviewNodePriority.p1,
  String? duplicateOf,
  DateTime? at,
}) => Message(
  id: id,
  spaceId: 'space-1',
  conversationId: 'conv-eng',
  senderId: 'eng',
  senderType: SenderType.agent,
  content: '**Await the write.**\nBody.',
  messageType: MessageType.reviewNode,
  createdAt: at ?? _passStart.add(const Duration(minutes: 2)),
  metadata: ReviewNodePayload(
    kind: ReviewNodeKind.bug,
    priority: priority,
    confidence: 0.8,
    anchor: ReviewNodeAnchor(filePath: file, lineNumber: 4),
    status: ReviewNodeStatus.open,
    provenance: provenance,
    duplicateOf: duplicateOf,
  ).toMetadata(),
);

void main() {
  const changed = ['lib/a.dart', 'lib/b.dart', 'lib/c.dart'];

  test('reads what each reviewer opened from its tool calls', () {
    final coverage = reviewCoverageFromMessages(
      [
        _turn(
          't1',
          sender: 'eng',
          calls: [
            ('read', {'path': 'repos/shop-ui/lib/a.dart'}),
            ('bash', {'command': 'git show HEAD:lib/b.dart | head'}),
          ],
        ),
        _turn(
          't2',
          sender: 'qa',
          calls: [
            ('Read', {'file_path': '/work/repos/shop-ui/lib/a.dart'}),
          ],
        ),
        _finding('f1'),
      ],
      changedFiles: changed,
      since: _passStart,
    );
    // Reviewers are named by principal id: each one's conversation.
    expect(coverage.openedBy['conv-eng'], ['lib/a.dart', 'lib/b.dart']);
    expect(coverage.openedBy['conv-qa'], ['lib/a.dart']);
    expect(coverage.unread, ['lib/c.dart']);
    expect(coverage.quiet, ['lib/b.dart']);
    expect(coverage.findings.single.title, 'Await the write.');
  });

  test('a path a reviewer wrote in a finding is not a read', () {
    final coverage = reviewCoverageFromMessages(
      [
        _turn(
          't1',
          sender: 'eng',
          calls: [
            ('mcp__cc__add_review_node', {'file_path': 'lib/c.dart'}),
            ('send_message', {'content': 'see lib/b.dart'}),
          ],
        ),
      ],
      changedFiles: changed,
      since: _passStart,
    );
    expect(coverage.unread, changed);
  });

  test('an earlier pass in the same space is left out', () {
    final before = _passStart.subtract(const Duration(days: 1));
    final coverage = reviewCoverageFromMessages(
      [
        _turn(
          'old',
          sender: 'eng',
          calls: [
            ('read', {'path': 'lib/a.dart'}),
          ],
          at: before,
        ),
        _finding('old-f', at: before),
      ],
      changedFiles: changed,
      since: _passStart,
    );
    expect(coverage.unread, changed);
    expect(coverage.findings, isEmpty);
  });

  test('static-rule findings and duplicates do not count as filed', () {
    final coverage = reviewCoverageFromMessages(
      [
        _finding('s', provenance: ReviewFindingProvenance.staticRule),
        _finding('d', duplicateOf: 'x'),
      ],
      changedFiles: changed,
      since: _passStart,
    );
    // Nothing a reviewer filed: the review is empty and gets its second look.
    expect(coverage.findings, isEmpty);
  });

  test('findings are listed most severe first', () {
    final coverage = reviewCoverageFromMessages(
      [
        _finding('low', priority: ReviewNodePriority.p3, file: 'lib/b.dart'),
        _finding('high', priority: ReviewNodePriority.p0),
      ],
      changedFiles: changed,
      since: null,
    );
    expect(coverage.findings.first.severity, 'critical');
  });
}
