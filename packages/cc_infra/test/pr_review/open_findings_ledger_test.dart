import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_infra/src/pr_review/open_findings_ledger.dart';
import 'package:test/test.dart';

Message _finding(
  String id, {
  String content = 'Missing null check',
  String conversationId = 'conv-engineer',
  ReviewNodeStatus status = ReviewNodeStatus.open,
  ReviewNodePriority priority = ReviewNodePriority.p1,
  String? duplicateOf,
  int? line = 12,
  int? lineEnd,
}) => Message(
  id: id,
  spaceId: 'space-1',
  conversationId: conversationId,
  senderId: 'agent-a',
  senderType: SenderType.agent,
  content: content,
  messageType: MessageType.reviewNode,
  createdAt: DateTime.utc(2026, 12, 8),
  metadata: ReviewNodePayload(
    kind: ReviewNodeKind.bug,
    priority: priority,
    confidence: 0.8,
    anchor: ReviewNodeAnchor(
      filePath: 'lib/auth.dart',
      lineNumber: line,
      lineEnd: lineEnd,
    ),
    status: status,
    duplicateOf: duplicateOf,
  ).toMetadata(),
);

void main() {
  group('renderOpenFindingsLedger', () {
    test('lists findings from every stream with the id a tool takes', () {
      // Each reviewer files in its own stream, which is why the verifier
      // could not read them: this list is the only place they meet.
      final text = renderOpenFindingsLedger([
        _finding('m1', conversationId: 'conv-engineer'),
        _finding('m2', conversationId: 'conv-qa', lineEnd: 20),
      ], carriedOverIds: const {});
      expect(text, contains('id `m1` · `lib/auth.dart:12`'));
      expect(text, contains('id `m2` · `lib/auth.dart:12-20`'));
      expect(text, contains('80%'));
    });

    test('leaves out what is already settled or merged away', () {
      final text = renderOpenFindingsLedger([
        _finding('open'),
        _finding('gone', status: ReviewNodeStatus.dismissed),
        _finding('fixed', status: ReviewNodeStatus.resolved),
        _finding('dup', duplicateOf: 'open'),
      ], carriedOverIds: const {});
      expect(text, contains('`open`'));
      expect(text, isNot(contains('`gone`')));
      expect(text, isNot(contains('`fixed`')));
      expect(text, isNot(contains('`dup`')));
    });

    test('marks what an earlier pass already reported', () {
      final text = renderOpenFindingsLedger(
        [_finding('old'), _finding('new')],
        carriedOverIds: const {'old'},
      );
      final lines = text.split('\n');
      expect(
        lines.firstWhere((l) => l.contains('`old`')),
        contains('carried over from an earlier pass'),
      );
      expect(
        lines.firstWhere((l) => l.contains('`new`')),
        isNot(contains('carried over')),
      );
    });

    test('is empty when nothing is open', () {
      expect(
        renderOpenFindingsLedger([
          _finding('gone', status: ReviewNodeStatus.dismissed),
        ], carriedOverIds: const {}),
        isEmpty,
      );
    });

    test('lists the most severe and counts the rest', () {
      final text = renderOpenFindingsLedger([
        for (var i = 0; i < OpenFindingsLedger.maxListed + 5; i++)
          _finding('low-$i', priority: ReviewNodePriority.p3),
        _finding('critical', priority: ReviewNodePriority.p0),
      ], carriedOverIds: const {});
      expect(text.split('\n').first, contains('`critical`'));
      expect(text, contains('6 more are open and not listed here'));
    });

    test('quotes a long claim only in part', () {
      final text = renderOpenFindingsLedger([
        _finding('m1', content: 'x' * 5000),
      ], carriedOverIds: const {});
      expect(text.length, lessThan(OpenFindingsLedger.maxClaimChars + 300));
    });
  });
}
