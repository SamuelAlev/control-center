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

    test('lists every open finding, the most severe first', () {
      // Everything open is published, so everything open is shown to the
      // verifier: a finding it never saw reaches the pull request unchecked.
      final text = renderOpenFindingsLedger([
        for (var i = 0; i < OpenFindingsLedger.maxListed + 5; i++)
          _finding('low-$i', priority: ReviewNodePriority.p3),
        _finding('critical', priority: ReviewNodePriority.p0),
      ], carriedOverIds: const {});
      expect(text.split('\n').first, contains('`critical`'));
      expect(
        'id `low-'.allMatches(text),
        hasLength(OpenFindingsLedger.maxListed + 5),
      );
      expect(text, isNot(contains('not listed here')));
    });

    test('past the first forty a small finding is quoted shorter', () {
      final long = 'y' * 400;
      final text = renderOpenFindingsLedger([
        for (var i = 0; i < OpenFindingsLedger.maxListed + 1; i++)
          _finding('low-$i', priority: ReviewNodePriority.p3, content: long),
      ], carriedOverIds: const {});
      final quotes = text
          .split('\n')
          .where((l) => l.trimLeft().startsWith('yyy'))
          .toList();
      expect(quotes.first.trim(), hasLength(400));
      expect(
        quotes.last.trim().length,
        OpenFindingsLedger.compactClaimChars + 1,
      );
    });

    test('a critical or major finding is quoted in full wherever it falls', () {
      final long = 'z' * 400;
      final text = renderOpenFindingsLedger([
        for (var i = 0; i < OpenFindingsLedger.maxListed + 20; i++)
          _finding('major-$i', content: long),
      ], carriedOverIds: const {});
      for (final l in text.split('\n').where((l) => l.contains('zzz'))) {
        expect(l.trim(), hasLength(400));
      }
    });

    test('counts what is past the cap', () {
      final text = renderOpenFindingsLedger([
        for (var i = 0; i < OpenFindingsLedger.maxTotal + 6; i++)
          _finding('low-$i', priority: ReviewNodePriority.p3),
      ], carriedOverIds: const {});
      expect(text, contains('6 more are open and not listed here'));
    });

    test('quotes a long claim only in part', () {
      final text = renderOpenFindingsLedger([
        _finding('m1', content: 'x' * 5000),
      ], carriedOverIds: const {});
      expect(text.length, lessThan(OpenFindingsLedger.maxClaimChars + 300));
    });
  });

  group('renderAgentDismissedLedger', () {
    Message dismissed(
      String id, {
      bool automated = true,
      ReviewNodePriority priority = ReviewNodePriority.p1,
      String at = '2026-12-14T10:05:00.000Z',
    }) {
      final m = _finding(
        id,
        status: ReviewNodeStatus.dismissed,
        priority: priority,
      );
      return m.copyWith(
        metadata: {
          ...?m.metadata,
          'statusAutomated': automated,
          'statusUpdatedAt': at,
          'statusReason': 'the guard above covers it',
        },
      );
    }

    final since = DateTime.utc(2026, 12, 14, 10);

    test('lists critical and major findings an agent dismissed', () {
      final ledger = renderAgentDismissedLedger([
        dismissed('m1'),
        dismissed('crit', priority: ReviewNodePriority.p0),
      ], since: since);
      expect(ledger.count, 2);
      expect(ledger.text.split('\n').first, contains('`crit`'));
      expect(ledger.text, contains('id `m1` · `lib/auth.dart:12`'));
    });

    test('does not hand over the reason it was dismissed for', () {
      final ledger = renderAgentDismissedLedger([
        dismissed('m1'),
      ], since: since);
      expect(ledger.text, isNot(contains('the guard above covers it')));
    });

    test('leaves out what a person dismissed', () {
      final ledger = renderAgentDismissedLedger([
        dismissed('person', automated: false),
      ], since: since);
      expect(ledger.count, 0);
      expect(ledger.text, isEmpty);
    });

    test('leaves out small findings and open ones', () {
      final ledger = renderAgentDismissedLedger([
        dismissed('minor', priority: ReviewNodePriority.p2),
        _finding('open'),
      ], since: since);
      expect(ledger.count, 0);
    });

    test('leaves out what an earlier pass dismissed', () {
      final ledger = renderAgentDismissedLedger([
        dismissed('old', at: '2026-12-13T09:00:00.000Z'),
        dismissed('now'),
      ], since: since);
      expect(ledger.count, 1);
      expect(ledger.text, contains('`now`'));
      expect(
        renderAgentDismissedLedger([
          dismissed('old', at: '2026-12-13T09:00:00.000Z'),
        ], since: null).count,
        1,
      );
    });

    test('is capped', () {
      final ledger = renderAgentDismissedLedger([
        for (var i = 0; i < OpenFindingsLedger.maxDismissedListed + 9; i++)
          dismissed('m$i'),
      ], since: since);
      expect(ledger.count, OpenFindingsLedger.maxDismissedListed);
    });
  });
}
