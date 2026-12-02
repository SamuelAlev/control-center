import 'package:cc_domain/features/pr_review/domain/value_objects/change_path_heuristics.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';

/// Per-specialist effective gate values produced by `prReview.prepareContext`
/// and evaluated by `_prReviewSeed`'s `runWhen` conditions.
///
/// Values intentionally reuse [ReviewLevel.wireName] (`'light'`, `'balanced'`,
/// `'thorough'`) plus `'skip'` so `runWhen` lists remain compatible with
/// [ReviewLevel] tooling and demo fixtures.
class ReviewSpecialistRouting {
  /// Creates a [ReviewSpecialistRouting].
  const ReviewSpecialistRouting({
    required this.qaLevel,
    required this.architectLevel,
    required this.securityLevel,
    required this.perfLevel,
  });

  /// Effective level checked by `qa_review`.
  final String qaLevel;

  /// Effective level checked by `architect_review`.
  final String architectLevel;

  /// Effective level checked by `security_review`.
  final String securityLevel;

  /// Effective level checked by `perf_review`.
  final String perfLevel;

  /// State map entries written by `prReview.prepareContext`.
  Map<String, dynamic> toState() => {
    'qa_review_level': qaLevel,
    'architect_review_level': architectLevel,
    'security_review_level': securityLevel,
    'perf_review_level': perfLevel,
  };
}

const _securityFragments = [
  'crypto',
  'token',
  'oauth',
  'secret',
  'permission',
  'rbac',
  'jwt',
  'password',
  'credential',
  'sandbox',
  '.sql',
  'pubspec.lock',
  'package-lock.json',
  'cargo.lock',
  'go.sum',
];

const _perfFragments = [
  'dao',
  'query',
  'sql',
  'database',
  'cache',
  'index',
  'stream',
  'worker',
  'render',
  'layout',
  'scroll',
  'codec',
  'parser',
  'sync',
];

/// Computes path-aware specialist gates from [level] and [changedFiles].
///
/// - `light` stays fast: only `engineer_review` (ungated) runs.
/// - `thorough` runs every specialist.
/// - `balanced` runs QA + Architect for non-doc changes (skipping docs-only PRs)
///   and automatically activates Security / Performance specialists when
///   changed paths touch high-risk security or hot-path files.
ReviewSpecialistRouting computeReviewRouting({
  required ReviewLevel level,
  required List<String> changedFiles,
}) {
  if (level == ReviewLevel.light) {
    return const ReviewSpecialistRouting(
      qaLevel: 'light',
      architectLevel: 'light',
      securityLevel: 'light',
      perfLevel: 'light',
    );
  }
  if (level == ReviewLevel.thorough) {
    return const ReviewSpecialistRouting(
      qaLevel: 'thorough',
      architectLevel: 'thorough',
      securityLevel: 'thorough',
      perfLevel: 'thorough',
    );
  }

  final nonEmpty = changedFiles.where((f) => f.trim().isNotEmpty).toList();
  final docsOnly = nonEmpty.isNotEmpty && nonEmpty.every(_isDocOnlyFile);
  if (docsOnly) {
    return const ReviewSpecialistRouting(
      qaLevel: 'skip',
      architectLevel: 'skip',
      securityLevel: 'balanced',
      perfLevel: 'balanced',
    );
  }

  final touchesSecurity = nonEmpty.any((f) {
    if (isCriticalPath(f)) {
      return true;
    }
    final lower = f.toLowerCase();
    return _securityFragments.any(lower.contains);
  });
  final touchesPerf = nonEmpty.any((f) {
    final lower = f.toLowerCase();
    return _perfFragments.any(lower.contains);
  });

  return ReviewSpecialistRouting(
    qaLevel: 'balanced',
    architectLevel: 'balanced',
    securityLevel: touchesSecurity ? 'thorough' : 'balanced',
    perfLevel: touchesPerf ? 'thorough' : 'balanced',
  );
}

bool _isDocOnlyFile(String path) {
  final lower = path.toLowerCase();
  final dot = lower.lastIndexOf('.');
  if (dot < 0 || dot == lower.length - 1) {
    return false;
  }
  return kDocExtensions.contains(lower.substring(dot + 1));
}
