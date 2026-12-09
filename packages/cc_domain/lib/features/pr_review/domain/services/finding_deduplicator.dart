// Cross-reviewer finding deduplication.
//
// Several reviewers read the same pull request in parallel with overlapping
// remits, so the same defect arriving from two or three reviewers — at slightly
// shifted lines, with slightly different path prefixes, or reworded prose — is
// expected. Publishing it twice or letting it double-count in the verdict is
// not.

import 'dart:math' as math;
import 'dart:typed_data';

import 'package:cc_domain/core/domain/ports/embedding_port.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';

/// Stopwords ignored when tokenizing finding titles and bodies.
const Set<String> _stopWords = {
  'a',
  'an',
  'and',
  'are',
  'as',
  'at',
  'be',
  'but',
  'by',
  'can',
  'could',
  'for',
  'from',
  'has',
  'have',
  'in',
  'is',
  'it',
  'its',
  'may',
  'might',
  'not',
  'of',
  'on',
  'or',
  'should',
  'that',
  'the',
  'this',
  'to',
  'was',
  'will',
  'with',
  'would',
};

/// Normalizes a finding's file path so worktree prefixes, leading `./`,
/// leading `/`, duplicate slashes and Windows separators compare consistently.
///
/// Returns `null` when [raw] is null or blank.
String? normalizeFindingPath(String? raw) {
  if (raw == null) {
    return null;
  }
  var path = raw.trim().replaceAll('\\', '/').replaceAll(RegExp('/+'), '/');
  if (path.isEmpty) {
    return null;
  }
  final worktreePrefix = RegExp(r'^.*/repos/[^/]+/').firstMatch(path);
  if (worktreePrefix != null) {
    path = path.substring(worktreePrefix.end);
  }
  while (path.startsWith('./') || path.startsWith('/')) {
    if (path.startsWith('./')) {
      path = path.substring(2);
    } else {
      path = path.substring(1);
    }
  }
  return path.isEmpty ? null : path;
}

/// Whether two finding file paths refer to the same file.
///
/// Matches exact normalized paths and also matches a `repos/<repo>/<rest>`
/// relative path against `<rest>` without colliding `repos/a/foo.dart` with
/// `repos/b/foo.dart`.
bool findingPathsMatch(String? a, String? b) {
  final na = normalizeFindingPath(a);
  final nb = normalizeFindingPath(b);
  if (na == null || nb == null) {
    return false;
  }
  if (na == nb) {
    return true;
  }
  return _stripRelativeRepoPrefix(na) == nb ||
      _stripRelativeRepoPrefix(nb) == na;
}

String? _stripRelativeRepoPrefix(String normalized) {
  final match = RegExp(r'^repos/[^/]+/(.+)$').firstMatch(normalized);
  return match?.group(1);
}

/// Extracted title, body, and normalized token sets for one finding.
class FindingTokens {
  /// Creates a [FindingTokens].
  const FindingTokens({
    required this.title,
    required this.titleTokens,
    required this.bodyTokens,
    required this.embeddingText,
  });

  /// The finding's first non-empty prose line with leading markdown markers
  /// removed.
  final String title;

  /// Normalized content tokens from [title].
  final Set<String> titleTokens;

  /// Normalized content tokens from the full prose body (excluding fenced
  /// code blocks).
  final Set<String> bodyTokens;

  /// Compact text representation fed to an optional embedder.
  final String embeddingText;
}

/// Extracts normalized title/body tokens and embedding text from [content].
///
/// Fenced code blocks are stripped from prose tokenization so boilerplate code
/// does not inflate similarity, while inline backtick identifiers are kept
/// because symbol names are a strong duplicate signal.
FindingTokens extractFindingTokens(String content) {
  final withoutFences = content.replaceAll(RegExp(r'```[\s\S]*?```'), ' ');
  final lines = withoutFences.split('\n');
  var title = '';
  for (final rawLine in lines) {
    final candidate = rawLine
        .replaceFirst(RegExp(r'^[#>\-*\s]+'), '')
        .replaceAll('**', '')
        .replaceAll('__', '')
        .trim();
    if (candidate.isNotEmpty) {
      title = candidate;
      break;
    }
  }
  final prose = withoutFences.replaceAll(RegExp(r'\s+'), ' ').trim();
  final embeddingText = prose.length <= 400 ? prose : prose.substring(0, 400);
  return FindingTokens(
    title: title,
    titleTokens: _tokenize(title),
    bodyTokens: _tokenize(prose),
    embeddingText: embeddingText,
  );
}

Set<String> _tokenize(String raw) {
  if (raw.isEmpty) {
    return const {};
  }
  final splitCamel = raw
      .replaceAllMapped(
        RegExp('([a-z0-9])([A-Z])'),
        (m) => '${m[1]} ${m[2]}',
      )
      .replaceAllMapped(
        RegExp('([A-Z]+)([A-Z][a-z])'),
        (m) => '${m[1]} ${m[2]}',
      );
  final cleaned = splitCamel.toLowerCase().replaceAll(RegExp('[^a-z0-9]'), ' ');
  final tokens = <String>{};
  for (final word in cleaned.split(RegExp(r'\s+'))) {
    if (word.length < 3) {
      continue;
    }
    if (_stopWords.contains(word)) {
      continue;
    }
    if (RegExp(r'^\d+$').hasMatch(word)) {
      continue;
    }
    tokens.add(word);
  }
  return tokens;
}

/// A review finding input to [FindingDeduplicator.deduplicate].
class DeduplicableFinding {
  /// Creates a [DeduplicableFinding].
  const DeduplicableFinding({
    required this.id,
    required this.senderId,
    required this.content,
    required this.payload,
    required this.createdAt,
  });

  /// Unique message id of the finding.
  final String id;

  /// Agent or user id that filed the finding.
  final String senderId;

  /// Markdown body of the finding.
  final String content;

  /// Structured payload metadata.
  final ReviewNodePayload payload;

  /// Creation timestamp, used as a deterministic canonical tie-breaker.
  final DateTime createdAt;
}

/// One cluster of duplicate findings collapsed onto [canonical].
class DuplicateCluster {
  /// Creates a [DuplicateCluster].
  const DuplicateCluster({required this.canonical, required this.duplicates});

  /// The winning finding that remains active.
  final DeduplicableFinding canonical;

  /// Redundant findings collapsed onto [canonical].
  final List<DeduplicableFinding> duplicates;
}

/// The outcome of running [FindingDeduplicator.deduplicate].
class DeduplicationResult {
  /// Creates a [DeduplicationResult].
  const DeduplicationResult({
    required this.survivors,
    required this.clusters,
    required this.duplicateToCanonical,
  });

  /// Canonical findings that remain active after collapsing duplicates.
  final List<DeduplicableFinding> survivors;

  /// Clusters that had at least one duplicate collapsed onto a canonical item.
  final List<DuplicateCluster> clusters;

  /// Map from collapsed duplicate message id to its canonical message id.
  final Map<String, String> duplicateToCanonical;

  /// Ids of all collapsed duplicate findings.
  Set<String> get duplicateIds => duplicateToCanonical.keys.toSet();
}

/// Deduplicates overlapping, near-line, same-file, and semantically equivalent
/// review findings across reviewers.
class FindingDeduplicator {
  /// Creates a [FindingDeduplicator].
  const FindingDeduplicator({
    this.embedder,
    this.nearbyLineWindow = 15,
    this.maxBlindOverlapSpan = 25,
    this.nearbyCosineThreshold = 0.75,
    this.sameFileCosineThreshold = 0.82,
    this.unanchoredCosineThreshold = 0.85,
    this.anchoredVsUnanchoredCosineThreshold = 0.86,
  });

  /// Optional embedding port for semantic duplicate matching.
  final EmbeddingPort? embedder;

  /// Maximum line gap within the same file treated as "nearby" context.
  final int nearbyLineWindow;

  /// Maximum line span for blind overlap collapsing without lexical/semantic
  /// confirmation, so a huge range cannot swallow unrelated findings inside it.
  final int maxBlindOverlapSpan;

  /// Cosine similarity threshold for nearby findings in the same file.
  final double nearbyCosineThreshold;

  /// Cosine similarity threshold for distant or file-level findings in the
  /// same file.
  final double sameFileCosineThreshold;

  /// Cosine similarity threshold when both findings are unanchored.
  final double unanchoredCosineThreshold;

  /// Cosine similarity threshold when one finding is anchored and one is not.
  final double anchoredVsUnanchoredCosineThreshold;

  /// Collapses duplicate findings in [findings] into canonical survivors.
  Future<DeduplicationResult> deduplicate(
    List<DeduplicableFinding> findings,
  ) async {
    if (findings.length < 2) {
      return DeduplicationResult(
        survivors: List.unmodifiable(findings),
        clusters: const [],
        duplicateToCanonical: const {},
      );
    }

    final prepared = [
      for (final f in findings)
        _PreparedFinding(
          finding: f,
          normalizedPath: normalizeFindingPath(f.payload.anchor.filePath),
          tokens: extractFindingTokens(f.content),
        ),
    ];

    final vectors = await _embedAllBestEffort(prepared);

    final uf = _UnionFind(prepared.length);
    for (var i = 0; i < prepared.length; i++) {
      for (var j = i + 1; j < prepared.length; j++) {
        if (uf.find(i) == uf.find(j)) {
          continue;
        }
        final cosine = vectors == null
            ? null
            : _cosine(vectors[i], vectors[j]);
        if (_areDuplicates(prepared[i], prepared[j], cosine: cosine)) {
          uf.union(i, j);
        }
      }
    }

    final components = <int, List<int>>{};
    for (var i = 0; i < prepared.length; i++) {
      components.putIfAbsent(uf.find(i), () => []).add(i);
    }

    final canonicalIndices = <int>[];
    final clusters = <DuplicateCluster>[];
    final duplicateToCanonical = <String, String>{};

    for (final indices in components.values) {
      if (indices.length == 1) {
        canonicalIndices.add(indices.single);
        continue;
      }
      final sorted = [...indices]
        ..sort((a, b) => _compareCanonical(prepared[a], prepared[b]));
      final winnerIndex = sorted.first;
      final winner = findings[winnerIndex];
      canonicalIndices.add(winnerIndex);
      final dups = <DeduplicableFinding>[
        for (final idx in sorted.skip(1)) findings[idx],
      ];
      clusters.add(DuplicateCluster(canonical: winner, duplicates: dups));
      for (final d in dups) {
        duplicateToCanonical[d.id] = winner.id;
      }
    }

    // Keep original relative order among canonical survivors.
    canonicalIndices.sort();
    final survivors = [for (final idx in canonicalIndices) findings[idx]];

    return DeduplicationResult(
      survivors: List.unmodifiable(survivors),
      clusters: List.unmodifiable(clusters),
      duplicateToCanonical: Map.unmodifiable(duplicateToCanonical),
    );
  }

  Future<List<Float32List>?> _embedAllBestEffort(
    List<_PreparedFinding> prepared,
  ) async {
    final embedder = this.embedder;
    if (embedder == null || !embedder.isReady) {
      return null;
    }
    try {
      final vectors = await embedder.embedAll([
        for (final p in prepared) p.tokens.embeddingText,
      ]);
      if (vectors.length != prepared.length) {
        return null;
      }
      return vectors;
    } on Object catch (_) {
      return null;
    }
  }

  bool _areDuplicates(
    _PreparedFinding a,
    _PreparedFinding b, {
    required double? cosine,
  }) {
    final aHasPath = a.normalizedPath != null;
    final bHasPath = b.normalizedPath != null;

    if (aHasPath && bHasPath) {
      if (!findingPathsMatch(
        a.finding.payload.anchor.filePath,
        b.finding.payload.anchor.filePath,
      )) {
        return false;
      }
      return _areSameFileDuplicates(a, b, cosine: cosine);
    }

    if (!aHasPath && !bHasPath) {
      return _areBothUnanchoredDuplicates(a, b, cosine: cosine);
    }

    return _areAnchoredVsUnanchoredDuplicates(a, b, cosine: cosine);
  }

  bool _areSameFileDuplicates(
    _PreparedFinding a,
    _PreparedFinding b, {
    required double? cosine,
  }) {
    final aStart = a.finding.payload.anchor.lineNumber;
    final bStart = b.finding.payload.anchor.lineNumber;
    if (_sameRuleId(a.finding.payload, b.finding.payload)) {
      // One rule firing twice in a file is two findings (two hardcoded
      // secrets), unless both hits sit on the same lines.
      if (aStart == null || bStart == null) {
        return true;
      }
      return _lineGap(
            aStart,
            _effectiveLineEnd(a.finding.payload.anchor),
            bStart,
            _effectiveLineEnd(b.finding.payload.anchor),
          ) <=
          nearbyLineWindow;
    }

    if (aStart != null && bStart != null) {
      final aEnd = _effectiveLineEnd(a.finding.payload.anchor);
      final bEnd = _effectiveLineEnd(b.finding.payload.anchor);
      final gap = _lineGap(aStart, aEnd, bStart, bEnd);
      final aSpan = aEnd - aStart + 1;
      final bSpan = bEnd - bStart + 1;

      // Overlapping lines are the same finding without reading a word of
      // either, unless the reviewers themselves filed them as different
      // kinds of problem: an injection and a null dereference on one line
      // are two defects, and merging them hides one for good.
      final aCategory = a.finding.payload.category;
      final bCategory = b.finding.payload.category;
      final differentConcern =
          aCategory != null && bCategory != null && aCategory != bCategory;
      if (gap == 0 &&
          !differentConcern &&
          aSpan <= maxBlindOverlapSpan &&
          bSpan <= maxBlindOverlapSpan) {
        return true;
      }

      if (gap <= nearbyLineWindow) {
        return _matchesLexicalOrCosine(
          a.tokens,
          b.tokens,
          cosine: cosine,
          minTitleShared: 2,
          titleJaccardFloor: 0.35,
          titleOverlapFloor: 0.60,
          minBodyShared: 4,
          bodyJaccardFloor: 0.30,
          bodyOverlapFloor: 0.55,
          cosineFloor: nearbyCosineThreshold,
        );
      }
    }

    // Same file, distant lines or at least one file-level finding.
    return _matchesLexicalOrCosine(
      a.tokens,
      b.tokens,
      cosine: cosine,
      minTitleShared: 3,
      titleJaccardFloor: 0.50,
      titleOverlapFloor: 0.75,
      minBodyShared: 5,
      bodyJaccardFloor: 0.45,
      bodyOverlapFloor: null,
      cosineFloor: sameFileCosineThreshold,
    );
  }

  bool _areBothUnanchoredDuplicates(
    _PreparedFinding a,
    _PreparedFinding b, {
    required double? cosine,
  }) {
    if (_sameRuleId(a.finding.payload, b.finding.payload)) {
      return true;
    }
    return _matchesLexicalOrCosine(
      a.tokens,
      b.tokens,
      cosine: cosine,
      minTitleShared: 3,
      titleJaccardFloor: 0.55,
      titleOverlapFloor: null,
      minBodyShared: 5,
      bodyJaccardFloor: 0.50,
      bodyOverlapFloor: null,
      cosineFloor: unanchoredCosineThreshold,
    );
  }

  bool _areAnchoredVsUnanchoredDuplicates(
    _PreparedFinding a,
    _PreparedFinding b, {
    required double? cosine,
  }) {
    final titleSim = _setSimilarity(a.tokens.titleTokens, b.tokens.titleTokens);
    if (titleSim.shared >= 3 && titleSim.jaccard >= 0.65) {
      return true;
    }
    if (cosine != null && cosine >= anchoredVsUnanchoredCosineThreshold) {
      return true;
    }
    return false;
  }

  bool _matchesLexicalOrCosine(
    FindingTokens a,
    FindingTokens b, {
    required double? cosine,
    required int minTitleShared,
    required double titleJaccardFloor,
    required double? titleOverlapFloor,
    required int minBodyShared,
    required double bodyJaccardFloor,
    required double? bodyOverlapFloor,
    required double cosineFloor,
  }) {
    if (_exactTitleTokensMatch(a.titleTokens, b.titleTokens)) {
      return true;
    }
    final titleSim = _setSimilarity(a.titleTokens, b.titleTokens);
    if (titleSim.shared >= minTitleShared) {
      if (titleSim.jaccard >= titleJaccardFloor) {
        return true;
      }
      if (titleOverlapFloor != null && titleSim.overlap >= titleOverlapFloor) {
        return true;
      }
    }
    final bodySim = _setSimilarity(a.bodyTokens, b.bodyTokens);
    if (bodySim.shared >= minBodyShared) {
      if (bodySim.jaccard >= bodyJaccardFloor) {
        return true;
      }
      if (bodyOverlapFloor != null && bodySim.overlap >= bodyOverlapFloor) {
        return true;
      }
    }
    if (cosine != null && cosine >= cosineFloor) {
      return true;
    }
    return false;
  }

  static bool _exactTitleTokensMatch(Set<String> a, Set<String> b) =>
      a.length >= 2 && a.length == b.length && a.containsAll(b);

  static bool _sameRuleId(ReviewNodePayload a, ReviewNodePayload b) {
    final ra = a.ruleId?.trim();
    final rb = b.ruleId?.trim();
    return ra != null && ra.isNotEmpty && ra == rb;
  }

  static int _effectiveLineEnd(ReviewNodeAnchor anchor) {
    final start = anchor.lineNumber!;
    final end = anchor.lineEnd;
    return (end != null && end >= start) ? end : start;
  }

  static int _lineGap(int aStart, int aEnd, int bStart, int bEnd) {
    if (aStart <= bEnd && bStart <= aEnd) {
      return 0;
    }
    return aEnd < bStart ? bStart - aEnd : aStart - bEnd;
  }

  static ({int shared, double jaccard, double overlap}) _setSimilarity(
    Set<String> a,
    Set<String> b,
  ) {
    if (a.isEmpty || b.isEmpty) {
      return (shared: 0, jaccard: 0, overlap: 0);
    }
    final smaller = a.length <= b.length ? a : b;
    final larger = a.length <= b.length ? b : a;
    var shared = 0;
    for (final token in smaller) {
      if (larger.contains(token)) {
        shared++;
      }
    }
    if (shared == 0) {
      return (shared: 0, jaccard: 0, overlap: 0);
    }
    final union = a.length + b.length - shared;
    return (
      shared: shared,
      jaccard: shared / union,
      overlap: shared / smaller.length,
    );
  }

  static double _cosine(Float32List a, Float32List b) {
    if (a.length != b.length || a.isEmpty) {
      return 0;
    }
    var dot = 0.0;
    var normA = 0.0;
    var normB = 0.0;
    for (var i = 0; i < a.length; i++) {
      dot += a[i] * b[i];
      normA += a[i] * a[i];
      normB += b[i] * b[i];
    }
    if (normA == 0 || normB == 0) {
      return 0;
    }
    return dot / (math.sqrt(normA) * math.sqrt(normB));
  }

  static int _compareCanonical(_PreparedFinding a, _PreparedFinding b) {
    final pa = a.finding.payload;
    final pb = b.finding.payload;

    final bySeverity = pa.effectiveSeverity.index.compareTo(
      pb.effectiveSeverity.index,
    );
    if (bySeverity != 0) {
      return bySeverity;
    }
    final byConfidence = pb.confidence.compareTo(pa.confidence);
    if (byConfidence != 0) {
      return byConfidence;
    }
    final byAnchor = _anchorSpecificity(b).compareTo(_anchorSpecificity(a));
    if (byAnchor != 0) {
      return byAnchor;
    }
    final byFix = _hasFix(pb).compareTo(_hasFix(pa));
    if (byFix != 0) {
      return byFix;
    }
    final byTime = a.finding.createdAt.compareTo(b.finding.createdAt);
    if (byTime != 0) {
      return byTime;
    }
    return a.finding.id.compareTo(b.finding.id);
  }

  static int _anchorSpecificity(_PreparedFinding f) {
    if (f.normalizedPath == null) {
      return 0;
    }
    return f.finding.payload.anchor.lineNumber != null ? 2 : 1;
  }

  static int _hasFix(ReviewNodePayload p) =>
      (p.fixSuggestion != null || p.fixDiff != null) ? 1 : 0;
}

class _PreparedFinding {
  const _PreparedFinding({
    required this.finding,
    required this.normalizedPath,
    required this.tokens,
  });

  final DeduplicableFinding finding;
  final String? normalizedPath;
  final FindingTokens tokens;
}

class _UnionFind {
  _UnionFind(int n) : _parent = List<int>.generate(n, (i) => i);

  final List<int> _parent;

  int find(int x) {
    while (_parent[x] != x) {
      _parent[x] = _parent[_parent[x]];
      x = _parent[x];
    }
    return x;
  }

  void union(int a, int b) {
    final ra = find(a);
    final rb = find(b);
    if (ra != rb) {
      _parent[rb] = ra;
    }
  }
}
