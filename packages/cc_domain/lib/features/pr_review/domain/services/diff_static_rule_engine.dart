import 'package:cc_domain/features/pr_review/domain/value_objects/change_path_heuristics.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';

/// One deterministic static finding discovered on an added diff line.
class StaticDiffRuleFinding {
  /// Creates a [StaticDiffRuleFinding].
  const StaticDiffRuleFinding({
    required this.ruleId,
    required this.filePath,
    required this.lineNumber,
    required this.headline,
    required this.explanation,
    required this.kind,
    required this.severity,
    required this.category,
    required this.effort,
    required this.confidence,
  });

  /// Stable machine identifier (folded into finding fingerprint).
  final String ruleId;

  /// Repository-relative file path.
  final String filePath;

  /// 1-based target line number on the post-change side.
  final int lineNumber;

  /// Bold imperative single-sentence title.
  final String headline;

  /// Short explanation + remediation.
  final String explanation;

  /// Node kind.
  final ReviewNodeKind kind;

  /// Severity rating.
  final ReviewFindingSeverity severity;

  /// Finding category.
  final ReviewFindingCategory category;

  /// Estimated fix effort.
  final ReviewFindingEffort effort;

  /// Confidence in `[0, 1]`.
  final double confidence;

  /// Converts to the structured [ReviewNodePayload] persisted on review nodes.
  ReviewNodePayload toPayload({String? cohortKey}) => ReviewNodePayload(
    kind: kind,
    priority: severity.toPriority(),
    confidence: confidence,
    anchor: ReviewNodeAnchor(filePath: filePath, lineNumber: lineNumber),
    status: ReviewNodeStatus.open,
    cohortKey: cohortKey,
    provenance: ReviewFindingProvenance.staticRule,
    ruleId: ruleId,
    category: category,
    severity: severity,
    effort: effort,
  );

  /// Formatted markdown body matching Control Center's review node convention.
  String get formattedContent => '**$headline**\n\n$explanation';
}

/// Pure deterministic rule scanner over unified diff `+` hunks.
class DiffStaticRuleEngine {
  /// Creates a [DiffStaticRuleEngine].
  const DiffStaticRuleEngine();

  static final _hunkHeader = RegExp(r'^@@ -\d+(?:,\d+)? \+(\d+)(?:,\d+)? @@');
  static final _awsKey = RegExp(r'\bAKIA[0-9A-Z]{16}\b');
  static final _privateKey = RegExp(
    r'-----BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY-----',
  );
  static final _githubToken = RegExp(
    r'\b(?:ghp|gho|ghu|ghs)_[A-Za-z0-9_]{30,}\b|\bgithub_pat_[A-Za-z0-9_]{30,}\b',
  );
  static final _rawProcess = RegExp(
    r'\bProcess\.(?:start|run|runSync|startDetached)\s*\(',
  );
  static final _unsafeHtmlOrEval = RegExp(
    r'dangerouslySetInnerHTML\s*:|\beval\s*\(',
  );
  static final _interpolatedSql = RegExp(
    r'''(?:customStatement|customSelect|rawQuery|execute)\s*\(\s*['"][^'"]*\$[a-zA-Z_{]''',
  );
  static final _debugArtifact = RegExp(
    r'^\s*(?:debugger;|print\s*\(|console\.log\s*\()',
  );

  /// Scans each `{filePath: unifiedPatch}` entry and returns high-signal
  /// deterministic findings anchored to added `+` lines.
  List<StaticDiffRuleFinding> scan({
    required Map<String, String> patchByFile,
  }) {
    final findings = <StaticDiffRuleFinding>[];
    final seen = <String>{};

    for (final entry in patchByFile.entries) {
      final path = entry.key;
      final patch = entry.value;
      if (path.isEmpty || patch.isEmpty) {
        continue;
      }
      final lowerPath = path.toLowerCase();
      final isTestOrDoc = isTestPath(lowerPath) || _isDocFile(lowerPath);

      for (final added in _addedLines(patch)) {
        final line = added.line;
        final text = added.text;
        if (text.contains('cc-review-ignore')) {
          continue;
        }

        void emit(StaticDiffRuleFinding f) {
          final key = '${f.ruleId}|${f.filePath}|${f.lineNumber}';
          if (seen.add(key)) {
            findings.add(f);
          }
        }

        if (_awsKey.hasMatch(text) && !_looksPlaceholder(text)) {
          emit(
            StaticDiffRuleFinding(
              ruleId: 'secret_aws_key',
              filePath: path,
              lineNumber: line,
              headline: 'Remove hardcoded AWS access key.',
              explanation:
                  'This added line matches an AWS access key id. Move '
                  'credentials to the workspace secret/credential broker instead.',
              kind: ReviewNodeKind.bug,
              severity: ReviewFindingSeverity.critical,
              category: ReviewFindingCategory.security,
              effort: ReviewFindingEffort.quickWin,
              confidence: 0.98,
            ),
          );
        }

        if (_privateKey.hasMatch(text)) {
          emit(
            StaticDiffRuleFinding(
              ruleId: 'secret_private_key',
              filePath: path,
              lineNumber: line,
              headline: 'Remove private key material from source control.',
              explanation:
                  'A PEM private key header was added to the diff. Strip the '
                  'key, rotate it, and load signing keys at runtime.',
              kind: ReviewNodeKind.bug,
              severity: ReviewFindingSeverity.critical,
              category: ReviewFindingCategory.security,
              effort: ReviewFindingEffort.quickWin,
              confidence: 0.99,
            ),
          );
        }

        if (_githubToken.hasMatch(text) && !_looksPlaceholder(text)) {
          emit(
            StaticDiffRuleFinding(
              ruleId: 'secret_github_token',
              filePath: path,
              lineNumber: line,
              headline: 'Remove hardcoded GitHub token.',
              explanation:
                  'This line contains a GitHub token literal. Use the server '
                  'credential store rather than committing tokens.',
              kind: ReviewNodeKind.bug,
              severity: ReviewFindingSeverity.critical,
              category: ReviewFindingCategory.security,
              effort: ReviewFindingEffort.quickWin,
              confidence: 0.98,
            ),
          );
        }

        if (isTestOrDoc) {
          continue;
        }

        if (_isServerDartLib(lowerPath) && _rawProcess.hasMatch(text)) {
          emit(
            StaticDiffRuleFinding(
              ruleId: 'server_raw_process',
              filePath: path,
              lineNumber: line,
              headline:
                  'Route process execution through ChildProcess instead of raw Process API.',
              explanation:
                  'Server code should spawn subprocesses through `ChildProcess` '
                  '(or the run tool launcher) to preserve sandbox boundaries and lifecycle tracking.',
              kind: ReviewNodeKind.bug,
              severity: ReviewFindingSeverity.major,
              category: ReviewFindingCategory.security,
              effort: ReviewFindingEffort.moderate,
              confidence: 0.92,
            ),
          );
        }

        if ((_isJsOrTs(lowerPath) || lowerPath.endsWith('.dart')) &&
            _unsafeHtmlOrEval.hasMatch(text)) {
          emit(
            StaticDiffRuleFinding(
              ruleId: 'unsafe_eval_or_html',
              filePath: path,
              lineNumber: line,
              headline: 'Avoid unsafe eval or unescaped HTML injection.',
              explanation:
                  'Dynamic code evaluation and unescaped HTML sinks create XSS '
                  'or injection exposure; use structured DOM rendering or explicit sanitization.',
              kind: ReviewNodeKind.bug,
              severity: ReviewFindingSeverity.major,
              category: ReviewFindingCategory.security,
              effort: ReviewFindingEffort.moderate,
              confidence: 0.85,
            ),
          );
        }

        if (lowerPath.endsWith('.dart') && _interpolatedSql.hasMatch(text)) {
          emit(
            StaticDiffRuleFinding(
              ruleId: 'interpolated_sql',
              filePath: path,
              lineNumber: line,
              headline:
                  'Use bound SQL parameters instead of string interpolation.',
              explanation:
                  'Interpolating Dart values into raw SQL strings risks SQL '
                  'injection and bypasses query plan caching; pass `Variable` parameters instead.',
              kind: ReviewNodeKind.bug,
              severity: ReviewFindingSeverity.major,
              category: ReviewFindingCategory.security,
              effort: ReviewFindingEffort.quickWin,
              confidence: 0.85,
            ),
          );
        }

        if (_isProdSource(lowerPath) && _debugArtifact.hasMatch(text)) {
          emit(
            StaticDiffRuleFinding(
              ruleId: 'debug_artifact',
              filePath: path,
              lineNumber: line,
              headline: 'Remove stray debug statement before merging.',
              explanation:
                  'Added production code contains `debugger;` or an '
                  'unstructured stdout log call; use the structured logger or remove it.',
              kind: ReviewNodeKind.recommendation,
              severity: ReviewFindingSeverity.minor,
              category: ReviewFindingCategory.maintainability,
              effort: ReviewFindingEffort.quickWin,
              confidence: 0.85,
            ),
          );
        }
      }
    }

    return findings;
  }

  static List<({int line, String text})> _addedLines(String patch) {
    final result = <({int line, String text})>[];
    var currentNew = 0;
    var inHunk = false;
    for (final raw in patch.split('\n')) {
      final hunk = _hunkHeader.firstMatch(raw);
      if (hunk != null) {
        currentNew = int.parse(hunk.group(1)!);
        inHunk = true;
        continue;
      }
      if (!inHunk) {
        continue;
      }
      if (raw.startsWith('+') && !raw.startsWith('+++')) {
        result.add((line: currentNew, text: raw.substring(1)));
        currentNew++;
      } else if (raw.startsWith('-') && !raw.startsWith('---')) {
        continue;
      } else if (raw.startsWith(r'\')) {
        continue;
      } else {
        currentNew++;
      }
    }
    return result;
  }

  static bool _isDocFile(String lowerPath) {
    final dot = lowerPath.lastIndexOf('.');
    return dot >= 0 && kDocExtensions.contains(lowerPath.substring(dot + 1));
  }

  static bool _looksPlaceholder(String text) {
    final lower = text.toLowerCase();
    return lower.contains('example') ||
        lower.contains('placeholder') ||
        lower.contains('dummy') ||
        lower.contains('xxxxx');
  }

  static bool _isServerDartLib(String lowerPath) =>
      lowerPath.endsWith('.dart') &&
      (lowerPath.contains('packages/cc_server_core/lib/') ||
          lowerPath.contains('packages/cc_infra/lib/') ||
          lowerPath.contains('packages/cc_host/lib/'));

  static bool _isJsOrTs(String lowerPath) =>
      lowerPath.endsWith('.js') ||
      lowerPath.endsWith('.jsx') ||
      lowerPath.endsWith('.ts') ||
      lowerPath.endsWith('.tsx');

  static bool _isProdSource(String lowerPath) =>
      (lowerPath.startsWith('lib/') ||
          lowerPath.contains('/lib/') ||
          lowerPath.contains('/src/')) &&
      (lowerPath.endsWith('.dart') || _isJsOrTs(lowerPath)) &&
      !lowerPath.contains('.g.dart') &&
      !lowerPath.contains('/generated/');
}
