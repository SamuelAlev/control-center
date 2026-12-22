// What a review read, as opposed to what it said.
//
// A review that filed nothing looks the same whether the reviewer read every
// changed file or stopped after the first. This computes the difference from
// the reviewers' own tool calls: which changed files each of them opened,
// which nobody opened, and which were opened and left without a finding. The
// gap review is briefed from it, and it is kept with the review so a missed
// problem can be traced to "nobody read that file".

import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';

/// What one reviewer's tool calls say it read.
class ReviewerReads {
  /// Creates a [ReviewerReads].
  const ReviewerReads({required this.reviewer, required this.toolInputs});

  /// Who the reviewer is: its `AgentPrincipal.id` (its conversation id).
  final String reviewer;

  /// Every string argument of the reviewer's read and search calls: file
  /// paths, shell commands, queries.
  final List<String> toolInputs;
}

/// One finding the first reviewers filed, as the gap reviewer is told of it.
class CoverageFinding {
  /// Creates a [CoverageFinding].
  const CoverageFinding({
    required this.title,
    required this.severity,
    this.filePath,
    this.line,
  });

  /// The finding's first line.
  final String title;

  /// The finding's severity, by wire name.
  final String severity;

  /// The file it is anchored to, if any.
  final String? filePath;

  /// The line it is anchored to, if any.
  final int? line;
}

/// Why the gap review runs.
enum GapReviewReason {
  /// The first reviewers filed nothing. A clean verdict needs two independent
  /// reviews that agree.
  empty,

  /// The review was asked for at the thorough level.
  thorough,

  /// Changed files that hold code went unread.
  unread,

  /// It does not run.
  none;

  /// The stable name written to pipeline state.
  String get wireName => name;
}

/// What a review pass covered.
class ReviewCoverage {
  /// Creates a [ReviewCoverage].
  const ReviewCoverage({
    required this.reviewableFiles,
    required this.openedBy,
    required this.unread,
    required this.quiet,
    required this.findings,
  });

  /// The changed files a reviewer is expected to open: everything changed
  /// except lockfiles, generated files and binary assets.
  final List<String> reviewableFiles;

  /// The reviewable changed files each reviewer opened, by reviewer.
  final Map<String, List<String>> openedBy;

  /// The reviewable changed files no reviewer opened.
  final List<String> unread;

  /// The reviewable changed files that were opened and have no finding.
  final List<String> quiet;

  /// What the first reviewers filed.
  final List<CoverageFinding> findings;

  /// Whether the gap review runs at [level], and why.
  ///
  /// An empty review is checked again at every level: reporting a change
  /// clean on one model's say-so is the costliest thing a review can get
  /// wrong, and the second review of a clean change is short. Otherwise the
  /// extra pass is what the thorough level pays for, and a balanced review
  /// takes it only when there is a named gap to close.
  GapReviewReason gapReviewReason(ReviewLevel level) {
    if (findings.isEmpty) {
      return GapReviewReason.empty;
    }
    if (level == ReviewLevel.thorough) {
      return GapReviewReason.thorough;
    }
    if (level == ReviewLevel.balanced && unread.isNotEmpty) {
      return GapReviewReason.unread;
    }
    return GapReviewReason.none;
  }

  /// The coverage as stored with the review.
  Map<String, dynamic> toJson() => {
    'reviewable_files': reviewableFiles.length,
    'opened_by': {for (final e in openedBy.entries) e.key: e.value},
    'unread': unread,
    'quiet': quiet,
    'findings': findings.length,
  };

  /// What the gap reviewer is told about the first review.
  String renderGapBrief() {
    final buf = StringBuffer();
    if (findings.isEmpty) {
      buf.writeln(
        '## What the first review found\n'
        'Nothing. No finding was filed.',
      );
    } else {
      buf.writeln('## What the first review found (kept; do not file again)');
      for (final f in findings.take(_maxBriefFindings)) {
        final where = f.filePath == null
            ? ''
            : ' (`${f.filePath}${f.line == null ? '' : ':${f.line}'}`)';
        buf.writeln('- [${f.severity}] ${f.title}$where');
      }
      final more = findings.length - _maxBriefFindings;
      if (more > 0) {
        buf.writeln('- and $more more, less severe');
      }
    }
    if (unread.isNotEmpty) {
      buf
        ..writeln()
        ..writeln(
          '## Changed files no reviewer opened\n'
          'Start with these. Nobody has read them.',
        );
      _writeFiles(buf, unread);
    }
    if (quiet.isNotEmpty) {
      buf
        ..writeln()
        ..writeln(
          '## Changed files with no finding\n'
          'A reviewer opened these and filed nothing on them. That is not '
          'the same as checked and found clean.',
        );
      _writeFiles(buf, quiet);
    }
    return buf.toString().trimRight();
  }

  static const int _maxBriefFindings = 40;
  static const int _maxBriefFiles = 40;

  static void _writeFiles(StringBuffer buf, List<String> files) {
    for (final f in files.take(_maxBriefFiles)) {
      buf.writeln('- `$f`');
    }
    final more = files.length - _maxBriefFiles;
    if (more > 0) {
      buf.writeln('- and $more more');
    }
  }
}

/// Computes what [reads] covered of [changedFiles], given what was filed.
ReviewCoverage computeReviewCoverage({
  required List<String> changedFiles,
  required List<ReviewerReads> reads,
  required List<CoverageFinding> findings,
}) {
  final reviewable = [
    for (final f in changedFiles)
      if (isReviewableChangedFile(f)) f,
  ];
  final openedBy = <String, List<String>>{};
  final openedByAnyone = <String>{};
  for (final r in reads) {
    final opened = [
      for (final f in reviewable)
        if (r.toolInputs.any((input) => _names(input, f))) f,
    ];
    if (opened.isNotEmpty) {
      openedBy[r.reviewer] = {...?openedBy[r.reviewer], ...opened}.toList();
      openedByAnyone.addAll(opened);
    }
  }
  final withFinding = {
    for (final f in findings)
      if (f.filePath != null) f.filePath!,
  };
  return ReviewCoverage(
    reviewableFiles: reviewable,
    openedBy: openedBy,
    unread: [
      for (final f in reviewable)
        if (!openedByAnyone.contains(f)) f,
    ],
    quiet: [
      for (final f in reviewable)
        if (openedByAnyone.contains(f) && !withFinding.contains(f)) f,
    ],
    findings: findings,
  );
}

/// Whether [input] (a path argument, a shell command, a query) names [file].
///
/// The path has to stand on its own: `lib/a.dart` is not named by
/// `lib/a.dart.bak` or `mylib/a.dart`. An absolute path that ends in the
/// file's path names it, which is how a harness that reads by absolute path
/// is counted.
bool _names(String input, String file) {
  var from = 0;
  while (true) {
    final at = input.indexOf(file, from);
    if (at < 0) {
      return false;
    }
    final before = at == 0 ? '' : input[at - 1];
    final end = at + file.length;
    final after = end >= input.length ? '' : input[end];
    final startsClean =
        before.isEmpty || !_pathChar.hasMatch(before) || before == '/';
    final endsClean =
        after.isEmpty || !_pathChar.hasMatch(after) || after == ':';
    if (startsClean && endsClean) {
      return true;
    }
    from = at + 1;
  }
}

final RegExp _pathChar = RegExp(r'[A-Za-z0-9_.\-/]');

/// Whether a reviewer is expected to open the changed file at [path].
///
/// Lockfiles, generated code and binary assets change with nearly every pull
/// request and are read by nobody; counting them as unread would make every
/// review look incomplete.
bool isReviewableChangedFile(String path) {
  final lower = path.toLowerCase();
  final name = lower.substring(lower.lastIndexOf('/') + 1);
  if (_lockfiles.contains(name)) {
    return false;
  }
  if (_generatedSuffixes.any(lower.endsWith)) {
    return false;
  }
  if (_generatedSegments.any(lower.contains)) {
    return false;
  }
  final dot = name.lastIndexOf('.');
  final ext = dot < 0 ? '' : name.substring(dot + 1);
  return !_binaryExtensions.contains(ext);
}

const _lockfiles = {
  'pubspec.lock',
  'package-lock.json',
  'pnpm-lock.yaml',
  'yarn.lock',
  'bun.lockb',
  'bun.lock',
  'cargo.lock',
  'poetry.lock',
  'uv.lock',
  'gemfile.lock',
  'composer.lock',
  'go.sum',
  'podfile.lock',
  'packages.lock.json',
  'flake.lock',
};

const _generatedSuffixes = [
  '.g.dart',
  '.freezed.dart',
  '.gr.dart',
  '.mocks.dart',
  '.pb.dart',
  '.pb.go',
  '_pb2.py',
  '.min.js',
  '.min.css',
  '.map',
  '.snap',
  '.generated.ts',
  '.generated.cs',
];

const _generatedSegments = [
  '/node_modules/',
  '/vendor/',
  '/dist/',
  '/build/',
  '/__snapshots__/',
  '/__generated__/',
];

const _binaryExtensions = {
  'png',
  'jpg',
  'jpeg',
  'gif',
  'webp',
  'avif',
  'ico',
  'icns',
  'bmp',
  'svg',
  'pdf',
  'woff',
  'woff2',
  'ttf',
  'otf',
  'eot',
  'mp3',
  'mp4',
  'mov',
  'wav',
  'ogg',
  'webm',
  'zip',
  'gz',
  'tar',
  'jar',
  'bin',
  'so',
  'dylib',
  'dll',
  'exe',
  'wasm',
  'onnx',
};
