// Measuring a review against what is known about a change.
//
// A review's quality cannot be read off its output: a long list of findings
// and a short one look equally confident. What can be measured is a review of
// a change whose problems are already known. A [ReviewEvalCase] records them
// (the ones a review must find, the ones that are fair to report, the ones
// that are wrong), a [ReviewTrace] records what a review did (every finding
// with what became of it, and which changed files the reviewers opened), and
// [scoreReview] puts the two together: what was found, what was missed and,
// for each miss, where in the pipeline it was lost.

/// How a known problem is labelled in a case.
enum ReviewEvalLabel {
  /// A real problem a competent review is expected to find. Missing it counts
  /// against the review.
  must,

  /// A real problem that is fair to report. Finding it is credited; missing
  /// it is not held against the review.
  valid,

  /// A claim that is wrong. Reporting it counts against the review.
  invalid;

  /// Parses a wire name, or null when unrecognized.
  static ReviewEvalLabel? fromName(String? name) {
    for (final l in values) {
      if (l.name == name) {
        return l;
      }
    }
    return null;
  }
}

/// Which half of a case set a case belongs to.
///
/// Prompts are tuned on one half and checked on the other, so a change that
/// only fits the cases it was written against shows up as a gap between the
/// two.
enum ReviewEvalSplit {
  /// Cases prompts may be tuned against.
  tune,

  /// Cases held back to check a change that was tuned elsewhere.
  check;

  /// Parses a wire name, defaulting to [tune].
  static ReviewEvalSplit fromName(String? name) =>
      name == check.name ? check : tune;
}

/// One thing known about a change: a problem at a place, and its label.
class ReviewEvalExpectation {
  /// Creates a [ReviewEvalExpectation].
  const ReviewEvalExpectation({
    required this.id,
    required this.label,
    required this.description,
    this.filePath,
    this.lineStart,
    this.lineEnd,
    this.foundBy,
    this.judgedBy,
  });

  /// Stable id within the case.
  final String id;

  /// What is known about it.
  final ReviewEvalLabel label;

  /// The problem, in a sentence.
  final String description;

  /// The file it is in, or null when it has no place.
  final String? filePath;

  /// Its first line.
  final int? lineStart;

  /// Its last line.
  final int? lineEnd;

  /// Where the problem came from: a later fix commit, a human review, a
  /// review tool's run.
  final String? foundBy;

  /// Who decided the label.
  final String? judgedBy;

  /// Reads an expectation, or null when [json] has no id, label or
  /// description.
  static ReviewEvalExpectation? fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    final label = ReviewEvalLabel.fromName(json['label'] as String?);
    final description = json['description'];
    if (id is! String || label == null || description is! String) {
      return null;
    }
    return ReviewEvalExpectation(
      id: id,
      label: label,
      description: description,
      filePath: json['file'] as String?,
      lineStart: (json['line_start'] as num?)?.toInt(),
      lineEnd: (json['line_end'] as num?)?.toInt(),
      foundBy: json['found_by'] as String?,
      judgedBy: json['judged_by'] as String?,
    );
  }

  /// The wire form.
  Map<String, dynamic> toJson() => {
    'id': id,
    'label': label.name,
    'description': description,
    'file': ?filePath,
    'line_start': ?lineStart,
    'line_end': ?lineEnd,
    'found_by': ?foundBy,
    'judged_by': ?judgedBy,
  };
}

/// A change with what is known about it.
class ReviewEvalCase {
  /// Creates a [ReviewEvalCase].
  const ReviewEvalCase({
    required this.id,
    required this.expectations,
    this.repo,
    this.prNumber,
    this.headSha,
    this.split = ReviewEvalSplit.tune,
    this.notes,
  });

  /// Stable case id.
  final String id;

  /// `owner/name` of the repository, when the case is a real pull request.
  final String? repo;

  /// The pull request's number.
  final int? prNumber;

  /// The commit the expectations were written against.
  final String? headSha;

  /// Which half of the set this case is in.
  final ReviewEvalSplit split;

  /// Anything a person labelling or reading the case should know.
  final String? notes;

  /// What is known about the change.
  final List<ReviewEvalExpectation> expectations;

  /// Reads a case. Throws [FormatException] when it has no id.
  static ReviewEvalCase fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    if (id is! String || id.isEmpty) {
      throw const FormatException('a review case needs an "id"');
    }
    return ReviewEvalCase(
      id: id,
      repo: json['repo'] as String?,
      prNumber: (json['pr_number'] as num?)?.toInt(),
      headSha: json['head_sha'] as String?,
      split: ReviewEvalSplit.fromName(json['split'] as String?),
      notes: json['notes'] as String?,
      expectations: [
        for (final raw in (json['expectations'] as List? ?? const []))
          if (raw is Map)
            ?ReviewEvalExpectation.fromJson(raw.cast<String, dynamic>()),
      ],
    );
  }

  /// The wire form.
  Map<String, dynamic> toJson() => {
    'id': id,
    'repo': ?repo,
    'pr_number': ?prNumber,
    'head_sha': ?headSha,
    'split': split.name,
    'notes': ?notes,
    'expectations': [for (final e in expectations) e.toJson()],
  };
}

/// What became of a finding by the time its review was finalized.
enum ReviewTraceOutcome {
  /// Open and shown up front.
  reported,

  /// Open, and folded into the collapsed group by the review level.
  demoted,

  /// Dismissed by a verifier agent.
  dismissedByVerifier,

  /// Dismissed by a person.
  dismissedByPerson,

  /// Collapsed onto another finding as a duplicate.
  duplicate,

  /// Marked fixed.
  resolved;

  /// Parses a wire name, defaulting to [reported].
  static ReviewTraceOutcome fromName(String? name) {
    for (final o in values) {
      if (o.name == name) {
        return o;
      }
    }
    return reported;
  }

  /// Whether a reader of the review is shown the finding.
  bool get surfaced => this == reported || this == demoted;
}

/// One finding of a review, with what became of it.
class ReviewTraceFinding {
  /// Creates a [ReviewTraceFinding].
  const ReviewTraceFinding({
    required this.id,
    required this.text,
    required this.outcome,
    required this.severity,
    required this.confidence,
    this.filePath,
    this.line,
    this.lineEnd,
    this.reviewer,
  });

  /// The finding's message id.
  final String id;

  /// The finding's body.
  final String text;

  /// What became of it.
  final ReviewTraceOutcome outcome;

  /// Its severity, by wire name.
  final String severity;

  /// The reviewer's confidence.
  final double confidence;

  /// The file it is anchored to.
  final String? filePath;

  /// Its first line.
  final int? line;

  /// Its last line.
  final int? lineEnd;

  /// The agent that filed it.
  final String? reviewer;

  /// Reads a finding, or null when [json] has no id.
  static ReviewTraceFinding? fromJson(Map<String, dynamic> json) {
    final id = json['id'];
    if (id is! String) {
      return null;
    }
    return ReviewTraceFinding(
      id: id,
      text: json['text'] as String? ?? '',
      outcome: ReviewTraceOutcome.fromName(json['outcome'] as String?),
      severity: json['severity'] as String? ?? '',
      confidence: (json['confidence'] as num?)?.toDouble() ?? 0,
      filePath: json['file'] as String?,
      line: (json['line'] as num?)?.toInt(),
      lineEnd: (json['line_end'] as num?)?.toInt(),
      reviewer: json['reviewer'] as String?,
    );
  }

  /// The wire form.
  Map<String, dynamic> toJson() => {
    'id': id,
    'text': text,
    'outcome': outcome.name,
    'severity': severity,
    'confidence': confidence,
    'file': ?filePath,
    'line': ?line,
    'line_end': ?lineEnd,
    'reviewer': ?reviewer,
  };
}

/// What one finalized review pass did.
class ReviewTrace {
  /// Creates a [ReviewTrace].
  const ReviewTrace({
    required this.findings,
    required this.openedFiles,
    required this.unreadFiles,
    this.repo,
    this.prNumber,
    this.headSha,
    this.level,
    this.verdict,
    this.finalizedAt,
  });

  /// `owner/name` of the repository.
  final String? repo;

  /// The pull request's number.
  final int? prNumber;

  /// The commit the review read.
  final String? headSha;

  /// The review level, by wire name.
  final String? level;

  /// The verdict, by name.
  final String? verdict;

  /// When the pass was finalized (ISO-8601 UTC).
  final String? finalizedAt;

  /// Every finding filed, with what became of it.
  final List<ReviewTraceFinding> findings;

  /// The changed files at least one reviewer opened. Empty when coverage was
  /// not read (see [coverageKnown]).
  final List<String> openedFiles;

  /// The changed files no reviewer opened.
  final List<String> unreadFiles;

  /// Whether the trace says which files were read.
  bool get coverageKnown => openedFiles.isNotEmpty || unreadFiles.isNotEmpty;

  /// Reads a trace.
  static ReviewTrace fromJson(Map<String, dynamic> json) => ReviewTrace(
    repo: json['repo'] as String?,
    prNumber: (json['pr_number'] as num?)?.toInt(),
    headSha: json['head_sha'] as String?,
    level: json['level'] as String?,
    verdict: json['verdict'] as String?,
    finalizedAt: json['finalized_at'] as String?,
    findings: [
      for (final raw in (json['findings'] as List? ?? const []))
        if (raw is Map)
          ?ReviewTraceFinding.fromJson(raw.cast<String, dynamic>()),
    ],
    openedFiles: [
      for (final f in (json['opened_files'] as List? ?? const []))
        if (f is String) f,
    ],
    unreadFiles: [
      for (final f in (json['unread_files'] as List? ?? const []))
        if (f is String) f,
    ],
  );

  /// The wire form.
  Map<String, dynamic> toJson() => {
    'repo': ?repo,
    'pr_number': ?prNumber,
    'head_sha': ?headSha,
    'level': ?level,
    'verdict': ?verdict,
    'finalized_at': ?finalizedAt,
    'findings': [for (final f in findings) f.toJson()],
    'opened_files': openedFiles,
    'unread_files': unreadFiles,
  };
}

/// Where a known problem was lost.
enum ReviewMissStage {
  /// No reviewer opened the file.
  notRead,

  /// The file was read (or coverage is unknown) and nothing matching was
  /// filed.
  notFiled,

  /// A reviewer filed it and a verifier dismissed it.
  dismissedByVerifier,

  /// A reviewer filed it and a person dismissed it.
  dismissedByPerson,

  /// A reviewer filed it and it was collapsed onto a different finding.
  mergedAsDuplicate,
}

/// How one expectation fared.
class ReviewEvalMatch {
  /// Creates a [ReviewEvalMatch].
  const ReviewEvalMatch({
    required this.expectation,
    this.finding,
    this.missStage,
  });

  /// The known problem.
  final ReviewEvalExpectation expectation;

  /// The finding that matches it, surfaced or not. Null when nothing does.
  final ReviewTraceFinding? finding;

  /// Where it was lost, or null when a reader of the review is shown it.
  final ReviewMissStage? missStage;

  /// Whether a reader of the review is shown a finding for it.
  bool get surfaced => finding != null && missStage == null;
}

/// A review scored against a case.
class ReviewEvalScore {
  /// Creates a [ReviewEvalScore].
  const ReviewEvalScore({
    required this.caseId,
    required this.matches,
    required this.unlabeled,
  });

  /// The case's id.
  final String caseId;

  /// Every expectation with how it fared.
  final List<ReviewEvalMatch> matches;

  /// Surfaced findings that match no expectation. Not known to be right or
  /// wrong: each is a candidate for a new label, not a false positive.
  final List<ReviewTraceFinding> unlabeled;

  Iterable<ReviewEvalMatch> _of(ReviewEvalLabel label) =>
      matches.where((m) => m.expectation.label == label);

  /// How many `must` problems the case has.
  int get mustTotal => _of(ReviewEvalLabel.must).length;

  /// How many of them a reader is shown.
  int get mustFound =>
      _of(ReviewEvalLabel.must).where((m) => m.surfaced).length;

  /// How many `valid` problems a reader is shown.
  int get validFound =>
      _of(ReviewEvalLabel.valid).where((m) => m.surfaced).length;

  /// How many known-wrong claims a reader is shown.
  int get invalidReported =>
      _of(ReviewEvalLabel.invalid).where((m) => m.surfaced).length;

  /// The share of `must` problems found, or null when the case has none.
  double? get mustRecall => mustTotal == 0 ? null : mustFound / mustTotal;

  /// Of the surfaced findings with a known label, the share that are right.
  /// Null when none has one. Unlabeled findings are left out of both sides:
  /// counting them as wrong punishes a review for finding what the case's
  /// author did not.
  double? get labelledPrecision {
    final right = mustFound + validFound;
    final judged = right + invalidReported;
    return judged == 0 ? null : right / judged;
  }

  /// The `must` problems a reader is not shown, with where each was lost.
  List<ReviewEvalMatch> get misses => [
    for (final m in _of(ReviewEvalLabel.must))
      if (!m.surfaced) m,
  ];

  /// The wire form.
  Map<String, dynamic> toJson() => {
    'case': caseId,
    'must_total': mustTotal,
    'must_found': mustFound,
    'must_recall': ?mustRecall,
    'valid_found': validFound,
    'invalid_reported': invalidReported,
    'labelled_precision': ?labelledPrecision,
    'unlabeled': unlabeled.length,
    'misses': [
      for (final m in misses)
        {
          'expectation': m.expectation.id,
          'stage': m.missStage?.name,
          'finding': ?m.finding?.id,
        },
    ],
  };
}

/// How far apart a finding's lines and an expectation's may be and still be
/// the same place.
const int kReviewEvalLineSlack = 8;

/// The word overlap at which a finding with no usable line is taken to be
/// about the same problem as an expectation in the same file.
const double kReviewEvalTextThreshold = 0.34;

/// Scores [trace] against [evalCase].
///
/// A finding matches an expectation when it is in the same file and either
/// its lines fall within [kReviewEvalLineSlack] of the expectation's or its
/// text shares enough words with the description. An expectation with no
/// file is matched on text alone. Each finding is given to at most one
/// expectation, the best match first, and a surfaced finding is preferred
/// to one that was dismissed or merged away.
ReviewEvalScore scoreReview({
  required ReviewEvalCase evalCase,
  required ReviewTrace trace,
}) {
  final candidates = <({int e, int f, double score})>[];
  for (var e = 0; e < evalCase.expectations.length; e++) {
    for (var f = 0; f < trace.findings.length; f++) {
      final score = _matchScore(evalCase.expectations[e], trace.findings[f]);
      if (score > 0) {
        candidates.add((
          e: e,
          f: f,
          // A finding the reader is shown wins a tie with one that was lost.
          score: score + (trace.findings[f].outcome.surfaced ? 0.001 : 0),
        ));
      }
    }
  }
  candidates.sort((a, b) => b.score.compareTo(a.score));
  final findingOf = <int, int>{};
  final taken = <int>{};
  for (final c in candidates) {
    if (findingOf.containsKey(c.e) || taken.contains(c.f)) {
      continue;
    }
    findingOf[c.e] = c.f;
    taken.add(c.f);
  }

  final matches = <ReviewEvalMatch>[];
  for (var e = 0; e < evalCase.expectations.length; e++) {
    final expectation = evalCase.expectations[e];
    final f = findingOf[e];
    if (f == null) {
      final path = expectation.filePath;
      matches.add(
        ReviewEvalMatch(
          expectation: expectation,
          missStage: path != null && trace.unreadFiles.contains(path)
              ? ReviewMissStage.notRead
              : ReviewMissStage.notFiled,
        ),
      );
      continue;
    }
    final finding = trace.findings[f];
    matches.add(
      ReviewEvalMatch(
        expectation: expectation,
        finding: finding,
        missStage: switch (finding.outcome) {
          ReviewTraceOutcome.reported ||
          ReviewTraceOutcome.demoted ||
          // Reported, and then fixed: the review did its job.
          ReviewTraceOutcome.resolved => null,
          ReviewTraceOutcome.dismissedByVerifier =>
            ReviewMissStage.dismissedByVerifier,
          ReviewTraceOutcome.dismissedByPerson =>
            ReviewMissStage.dismissedByPerson,
          ReviewTraceOutcome.duplicate => ReviewMissStage.mergedAsDuplicate,
        },
      ),
    );
  }
  return ReviewEvalScore(
    caseId: evalCase.id,
    matches: matches,
    unlabeled: [
      for (var f = 0; f < trace.findings.length; f++)
        if (!taken.contains(f) && trace.findings[f].outcome.surfaced)
          trace.findings[f],
    ],
  );
}

double _matchScore(ReviewEvalExpectation e, ReviewTraceFinding f) {
  final text = reviewEvalTextSimilarity(e.description, f.text);
  final path = e.filePath;
  if (path == null) {
    return text >= kReviewEvalTextThreshold ? text : 0;
  }
  if (f.filePath != path) {
    return 0;
  }
  final start = e.lineStart;
  final line = f.line;
  if (start != null && line != null) {
    final eEnd = e.lineEnd ?? start;
    final fEnd = f.lineEnd ?? line;
    final near =
        line <= eEnd + kReviewEvalLineSlack &&
        fEnd >= start - kReviewEvalLineSlack;
    if (near) {
      return 1 + text;
    }
  }
  return text >= kReviewEvalTextThreshold ? text : 0;
}

/// The share of the smaller text's distinct words the two texts have in
/// common, in `[0, 1]`. Short words and markup are left out.
double reviewEvalTextSimilarity(String a, String b) {
  final wa = _words(a);
  final wb = _words(b);
  if (wa.isEmpty || wb.isEmpty) {
    return 0;
  }
  final common = wa.intersection(wb).length;
  final smaller = wa.length < wb.length ? wa.length : wb.length;
  return common / smaller;
}

Set<String> _words(String s) => {
  for (final w in s.toLowerCase().split(RegExp('[^a-z0-9_]+')))
    if (w.length > 3 && !_stopWords.contains(w)) w,
};

const _stopWords = {
  'this',
  'that',
  'with',
  'from',
  'when',
  'then',
  'does',
  'into',
  'which',
  'should',
  'would',
  'could',
  'will',
  'have',
  'been',
  'there',
  'their',
  'because',
  'instead',
  'before',
  'after',
};

/// A case to label, made from a finished review: every finding becomes an
/// expectation marked `valid`, for a person to change to `must` or `invalid`
/// and to add what the review missed.
ReviewEvalCase reviewCaseFromTrace(ReviewTrace trace, {required String id}) {
  var n = 0;
  return ReviewEvalCase(
    id: id,
    repo: trace.repo,
    prNumber: trace.prNumber,
    headSha: trace.headSha,
    notes:
        'Made from a review trace. Every label below is a placeholder: set '
        'each to must, valid or invalid, fill in judged_by, and add the '
        'problems the review did not find.',
    expectations: [
      for (final f in trace.findings)
        if (f.outcome != ReviewTraceOutcome.duplicate)
          ReviewEvalExpectation(
            id: 'e${++n}',
            label: ReviewEvalLabel.valid,
            description: f.text.trim().split('\n').first.replaceAll('**', ''),
            filePath: f.filePath,
            lineStart: f.line,
            lineEnd: f.lineEnd,
            foundBy: 'review (${f.outcome.name})',
          ),
    ],
  );
}
