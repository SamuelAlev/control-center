import 'dart:typed_data';

import 'package:cc_domain/core/domain/ports/embedding_port.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_deduplicator.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:test/test.dart';

class _FakeEmbedder implements EmbeddingPort {
  _FakeEmbedder({
    this.isReady = true,
    this.throwOnEmbed = false,
    this.vectors = const {},
  });

  @override
  final bool isReady;

  final bool throwOnEmbed;
  final Map<String, List<double>> vectors;

  @override
  int get dimension => 3;

  @override
  Future<Float32List> embed(String text) async {
    if (throwOnEmbed) {
      throw StateError('embedder offline');
    }
    for (final entry in vectors.entries) {
      if (text.contains(entry.key)) {
        return Float32List.fromList(entry.value);
      }
    }
    return Float32List.fromList([0, 0, 1]);
  }

  @override
  Future<List<Float32List>> embedAll(List<String> texts) async => [
    for (final t in texts) await embed(t),
  ];
}

DeduplicableFinding _item({
  required String id,
  String senderId = 'agent-a',
  required String content,
  String? filePath,
  int? lineNumber,
  int? lineEnd,
  ReviewNodeKind kind = ReviewNodeKind.bug,
  ReviewFindingSeverity? severity = ReviewFindingSeverity.minor,
  double confidence = 0.8,
  String? ruleId,
  String? fixSuggestion,
  String? fixDiff,
  DateTime? createdAt,
  ReviewFindingCategory? category,
}) {
  return DeduplicableFinding(
    id: id,
    senderId: senderId,
    content: content,
    createdAt: createdAt ?? DateTime.utc(2026, 1, 1),
    payload: ReviewNodePayload(
      kind: kind,
      priority: severity?.toPriority() ?? ReviewNodePriority.p2,
      severity: severity,
      confidence: confidence,
      anchor: ReviewNodeAnchor(
        filePath: filePath,
        lineNumber: lineNumber,
        lineEnd: lineEnd,
      ),
      status: ReviewNodeStatus.open,
      ruleId: ruleId,
      category: category,
      fixSuggestion: fixSuggestion,
      fixDiff: fixDiff,
    ),
  );
}

void main() {
  const deduplicator = FindingDeduplicator();

  group('normalizeFindingPath & findingPathsMatch', () {
    test('normalizes leading ./, /, backslashes, and worktree prefixes', () {
      expect(normalizeFindingPath('./lib/a.dart'), 'lib/a.dart');
      expect(normalizeFindingPath(r'lib\a.dart'), 'lib/a.dart');
      expect(normalizeFindingPath('//lib//a.dart'), 'lib/a.dart');
      expect(
        normalizeFindingPath('/var/worktrees/s1/repos/my-repo/lib/a.dart'),
        'lib/a.dart',
      );
      expect(normalizeFindingPath('   '), isNull);
    });

    test('matches repo-prefixed relative paths against repo-relative paths '
        'without colliding distinct repos', () {
      expect(
        findingPathsMatch('repos/my-repo/lib/a.dart', 'lib/a.dart'),
        isTrue,
      );
      expect(
        findingPathsMatch('lib/a.dart', 'repos/my-repo/lib/a.dart'),
        isTrue,
      );
      expect(
        findingPathsMatch('repos/repo-a/lib/a.dart', 'repos/repo-b/lib/a.dart'),
        isFalse,
      );
    });
  });

  group('extractFindingTokens', () {
    test('retains backticked symbol tokens and splits camelCase/snake_case', () {
      final tokens = extractFindingTokens(
        '**Validate `userToken` in `parse_auth_header`.**\n\n'
        '```dart\nfinal unusedCodeBlock = 123;\n```\n'
        'Missing `expireAt` check.',
      );
      expect(tokens.title, 'Validate `userToken` in `parse_auth_header`.');
      expect(tokens.titleTokens, containsAll(['validate', 'user', 'token']));
      expect(tokens.titleTokens, containsAll(['parse', 'auth', 'header']));
      expect(tokens.bodyTokens, containsAll(['expire', 'check']));
      expect(tokens.bodyTokens, isNot(contains('unused')));
    });
  });

  group('FindingDeduplicator.deduplicate', () {
    test('collapses overlapping line findings across path variants', () async {
      final result = await deduplicator.deduplicate([
        _item(
          id: 'weak',
          senderId: 'qa',
          filePath: './lib/auth.dart',
          lineNumber: 12,
          content: '**Check null token.**',
          severity: ReviewFindingSeverity.minor,
        ),
        _item(
          id: 'strong',
          senderId: 'engineer',
          filePath: '/tmp/ws/repos/app/lib/auth.dart',
          lineNumber: 10,
          lineEnd: 14,
          content: '**Guard null token before decoding.**',
          severity: ReviewFindingSeverity.critical,
        ),
      ]);

      expect(result.survivors.map((s) => s.id), ['strong']);
      expect(result.duplicateIds, {'weak'});
      expect(result.duplicateToCanonical, {'weak': 'strong'});
    });

    test('two different defects on the same lines stay two findings', () async {
      // Overlap alone merged them, and the loser was hidden for good: an
      // injection and a null dereference on one line are both worth fixing.
      final result = await deduplicator.deduplicate([
        _item(
          id: 'sec',
          content: 'SQL built by string concatenation from `userId`',
          filePath: 'lib/db.dart',
          lineNumber: 40,
          lineEnd: 42,
          category: ReviewFindingCategory.security,
        ),
        _item(
          id: 'null',
          senderId: 'agent-b',
          content: 'Result row dereferenced before the empty check',
          filePath: 'lib/db.dart',
          lineNumber: 41,
          category: ReviewFindingCategory.stability,
        ),
      ]);
      expect(result.survivors, hasLength(2));
    });

    test('the same defect filed under two categories still merges', () async {
      final result = await deduplicator.deduplicate([
        _item(
          id: 'a',
          content: 'SQL injection: query concatenates `userId` unescaped',
          filePath: 'lib/db.dart',
          lineNumber: 40,
          category: ReviewFindingCategory.security,
        ),
        _item(
          id: 'b',
          senderId: 'agent-b',
          content: 'SQL injection via unescaped `userId` in the query',
          filePath: 'lib/db.dart',
          lineNumber: 40,
          category: ReviewFindingCategory.correctness,
        ),
      ]);
      expect(result.survivors, hasLength(1));
    });

    test('one rule hitting twice in a file is two findings', () async {
      final result = await deduplicator.deduplicate([
        _item(
          id: 'first',
          content: 'Hardcoded secret',
          filePath: 'lib/config.dart',
          lineNumber: 10,
          ruleId: 'hardcoded_secret',
        ),
        _item(
          id: 'second',
          content: 'Hardcoded secret',
          filePath: 'lib/config.dart',
          lineNumber: 300,
          ruleId: 'hardcoded_secret',
        ),
      ]);
      expect(result.survivors, hasLength(2));
    });

    test('does not blindly collapse unrelated findings inside a huge span', () async {
      final result = await deduplicator.deduplicate([
        _item(
          id: 'wide',
          filePath: 'lib/service.dart',
          lineNumber: 1,
          lineEnd: 60,
          content: '**Refactor oversized transaction helper.**',
        ),
        _item(
          id: 'unrelated',
          filePath: 'lib/service.dart',
          lineNumber: 35,
          content: '**Sanitize SQL table name before interpolation.**',
        ),
      ]);

      expect(result.survivors.map((s) => s.id), ['wide', 'unrelated']);
      expect(result.duplicateIds, isEmpty);
    });

    test('collapses nearby non-overlapping lines with similar content', () async {
      final result = await deduplicator.deduplicate([
        _item(
          id: 'a',
          senderId: 'qa',
          filePath: 'lib/auth.dart',
          lineNumber: 40,
          content:
              '**Validate `sessionToken` expiry before accepting login.**\n'
              'Expired tokens are accepted when clock skew is negative.',
        ),
        _item(
          id: 'b',
          senderId: 'security',
          filePath: 'lib/auth.dart',
          lineNumber: 46,
          content:
              '**Check `sessionToken` expiration before login.**\n'
              'Negative clock skew lets expired tokens pass validation.',
        ),
      ]);

      expect(result.survivors, hasLength(1));
      expect(result.duplicateIds, hasLength(1));
    });

    test('keeps nearby non-overlapping lines separate when unrelated', () async {
      final result = await deduplicator.deduplicate([
        _item(
          id: 'a',
          filePath: 'lib/auth.dart',
          lineNumber: 40,
          content: '**Close database cursor on error.**',
        ),
        _item(
          id: 'b',
          filePath: 'lib/auth.dart',
          lineNumber: 45,
          content: '**Escape HTML attributes in profile bio.**',
        ),
      ]);

      expect(result.survivors.map((s) => s.id), ['a', 'b']);
      expect(result.duplicateIds, isEmpty);
    });

    test('collapses same-file distant or file-level duplicates while '
        'keeping unrelated file-level findings separate', () async {
      final result = await deduplicator.deduplicate([
        _item(
          id: 'f1',
          filePath: 'lib/repo.dart',
          lineNumber: null,
          content: '**Dispose stream subscription in controller dispose.**',
        ),
        _item(
          id: 'f2',
          filePath: 'lib/repo.dart',
          lineNumber: 120,
          content: '**Cancel stream subscription in controller dispose.**',
        ),
        _item(
          id: 'f3',
          filePath: 'lib/repo.dart',
          lineNumber: null,
          content: '**Add pagination limit to workspace query.**',
        ),
      ]);

      expect(result.survivors.map((s) => s.id), ['f2', 'f3']);
      expect(result.duplicateIds, {'f1'});
    });

    test('never collapses identical titles in different files', () async {
      final result = await deduplicator.deduplicate([
        _item(
          id: 'a',
          filePath: 'lib/a.dart',
          lineNumber: 10,
          content: '**Await future before closing database handle.**',
        ),
        _item(
          id: 'b',
          filePath: 'lib/b.dart',
          lineNumber: 10,
          content: '**Await future before closing database handle.**',
        ),
      ]);

      expect(result.survivors.map((s) => s.id), ['a', 'b']);
      expect(result.duplicateIds, isEmpty);
    });

    test('collapses unanchored duplicates with matching titles but preserves '
        'single-word fixtures', () async {
      final dupResult = await deduplicator.deduplicate([
        _item(
          id: 'u1',
          content: '**Validate webhook HMAC signature before parsing JSON.**',
        ),
        _item(
          id: 'u2',
          content: '**Verify webhook HMAC signature before JSON parsing.**',
        ),
      ]);
      expect(dupResult.survivors, hasLength(1));
      expect(dupResult.duplicateIds, hasLength(1));

      final singleWord = await deduplicator.deduplicate([
        _item(id: 's1', content: 'finding'),
        _item(id: 's2', content: 'finding'),
      ]);
      expect(singleWord.survivors.map((s) => s.id), ['s1', 's2']);
      expect(singleWord.duplicateIds, isEmpty);
    });

    test('collapses anchored vs unanchored equivalent finding and prefers '
        'the anchored one', () async {
      final result = await deduplicator.deduplicate([
        _item(
          id: 'unanchored',
          content: '**Validate webhook HMAC signature before parsing body.**',
        ),
        _item(
          id: 'anchored',
          filePath: 'lib/webhook.dart',
          lineNumber: 22,
          content: '**Validate webhook HMAC signature before parsing body.**',
        ),
      ]);

      expect(result.survivors.map((s) => s.id), ['anchored']);
      expect(result.duplicateIds, {'unanchored'});
    });

    test('merges transitive overlaps via Union-Find and ranks winner by '
        'severity, confidence, anchor, fix, and age', () async {
      final result = await deduplicator.deduplicate([
        _item(
          id: 'a',
          filePath: 'lib/x.dart',
          lineNumber: 10,
          lineEnd: 15,
          content: '**First span.**',
          severity: ReviewFindingSeverity.major,
          confidence: 0.7,
          createdAt: DateTime.utc(2026, 1, 2),
        ),
        _item(
          id: 'b',
          filePath: 'lib/x.dart',
          lineNumber: 14,
          lineEnd: 20,
          content: '**Bridge span.**',
          severity: ReviewFindingSeverity.major,
          confidence: 0.9,
          fixSuggestion: 'return safe();',
          createdAt: DateTime.utc(2026, 1, 3),
        ),
        _item(
          id: 'c',
          filePath: 'lib/x.dart',
          lineNumber: 19,
          lineEnd: 22,
          content: '**End span.**',
          severity: ReviewFindingSeverity.major,
          confidence: 0.9,
          createdAt: DateTime.utc(2026, 1, 1),
        ),
      ]);

      // b and c both have major + 0.9 confidence + file+line; b wins for having
      // an actionable fix suggestion.
      expect(result.survivors.map((s) => s.id), ['b']);
      expect(result.duplicateIds, {'a', 'c'});
    });

    test('uses embeddings for semantic duplicates and degrades gracefully when '
        'not ready or throwing', () async {
      final semantic = FindingDeduplicator(
        embedder: _FakeEmbedder(
          vectors: {
            'Race condition in token refresh': [1, 0, 0],
            'Concurrent callers refresh OAuth credentials twice': [
              0.98,
              0.2,
              0,
            ],
            'Unrelated UI padding tweak': [0, 1, 0],
          },
        ),
      );

      final result = await semantic.deduplicate([
        _item(
          id: 'sem1',
          filePath: 'lib/oauth.dart',
          lineNumber: 10,
          content: '**Race condition in token refresh.**',
        ),
        _item(
          id: 'sem2',
          filePath: 'lib/oauth.dart',
          lineNumber: 20,
          content: '**Concurrent callers refresh OAuth credentials twice.**',
        ),
        _item(
          id: 'other',
          filePath: 'lib/oauth.dart',
          lineNumber: 22,
          content: '**Unrelated UI padding tweak.**',
        ),
      ]);

      expect(result.survivors.map((s) => s.id), ['sem1', 'other']);
      expect(result.duplicateIds, {'sem2'});

      final failing = FindingDeduplicator(
        embedder: _FakeEmbedder(throwOnEmbed: true),
      );
      final fallback = await failing.deduplicate([
        _item(
          id: 'x1',
          filePath: 'lib/oauth.dart',
          lineNumber: 10,
          content: '**Race condition in token refresh.**',
        ),
        _item(
          id: 'x2',
          filePath: 'lib/oauth.dart',
          lineNumber: 20,
          content: '**Concurrent callers refresh OAuth credentials twice.**',
        ),
      ]);
      expect(fallback.survivors.map((s) => s.id), ['x1', 'x2']);

      final notReady = FindingDeduplicator(
        embedder: _FakeEmbedder(isReady: false),
      );
      final notReadyResult = await notReady.deduplicate([
        _item(
          id: 'n1',
          filePath: 'lib/oauth.dart',
          lineNumber: 10,
          content: '**Race condition in token refresh.**',
        ),
        _item(
          id: 'n2',
          filePath: 'lib/oauth.dart',
          lineNumber: 20,
          content: '**Concurrent callers refresh OAuth credentials twice.**',
        ),
      ]);
      expect(notReadyResult.survivors.map((s) => s.id), ['n1', 'n2']);
    });
  });
}
