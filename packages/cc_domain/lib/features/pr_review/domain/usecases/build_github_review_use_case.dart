import 'package:cc_domain/features/pr_review/domain/services/diff_anchor_index.dart';
import 'package:cc_domain/features/pr_review/domain/services/finding_fingerprint.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/github_review_plan.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_axis.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_verdict.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_walkthrough_summary.dart';

/// HTML comment marker identifying the single living PR review summary comment.
const String kReviewSummaryCommentMarker = '<!-- cc-review-summary -->';

/// Extracts the `fingerprint=<fp>` value embedded inside a Control Center
/// `<!-- cc-review: ... -->` metadata marker, or null if absent.
String? parseReviewCommentFingerprint(String body) {
  final match = RegExp(
    r'<!--\s*cc-review:[^>]*\bfingerprint=([^\s>]+)',
  ).firstMatch(body);
  return match?.group(1);
}

/// A review finding ready to be turned into GitHub output: its structured
/// [payload] (kind / priority / confidence / anchor) plus the human-readable
/// [content] the reviewer wrote.
class ReviewFindingDraft {
  /// Creates a [ReviewFindingDraft].
  const ReviewFindingDraft({
    required this.payload,
    required this.content,
    this.messageId,
  });

  /// Structured metadata for the finding.
  final ReviewNodePayload payload;

  /// Markdown body the reviewer authored.
  final String content;

  /// The `review_node` message this finding came from, when known.
  ///
  /// Carried so the publisher can match the finalizer's demotion set: the two
  /// surfaces must collapse the same findings, and matching on rendered text
  /// is how they would drift apart.
  final String? messageId;
}

/// Maps the workspace's structured review findings + the per-PR [ReviewVerdict]
/// into a [GitHubReviewPlan]: an event, a summary body and line-anchored
/// inline comments.
///
/// Pure (no I/O) so the mapping — anchoring, event selection, body rendering —
/// is unit-testable in isolation. The data-layer publisher takes the resulting
/// plan and submits it to GitHub.
class BuildGitHubReviewUseCase {
  /// Creates a [BuildGitHubReviewUseCase].
  const BuildGitHubReviewUseCase({
    FindingFingerprinter? fingerprinter,
  }) : _fingerprinter = fingerprinter ?? const FindingFingerprinter();

  final FindingFingerprinter _fingerprinter;

  /// Footer appended to every inline comment so the source is unambiguous.
  static const String inlineFooter = '— Control Center AI review';

  /// Computes the stable fingerprint for [finding].
  String fingerprintOf(ReviewFindingDraft finding) {
    final p = finding.payload;
    final headline = finding.content.trim().split('\n').first;
    return _fingerprinter.fingerprintOf(
      filePath: p.anchor.filePath,
      kind: p.kind,
      title: headline,
      ruleId: p.ruleId ?? '',
    );
  }

  /// Builds the plan. A clean verdict is a `COMMENT`, never an approval: the
  /// review is the AI's. [walkthrough] renders narrative at body top.
  /// [nitpickMessageIds]: demoted findings → collapsed body group, not inline.
  /// [alreadyPublishedFingerprints]: fingerprints already posted inline on the
  /// PR — skipped so incremental re-reviews do not repost active inline
  /// comments.
  /// [anchors]: off-diff findings move to body; default
  /// [DiffAnchorIndex.permissive] publishes all if no diff.
  GitHubReviewPlan execute({
    required List<ReviewFindingDraft> findings,
    required ReviewVerdict verdict,
    ReviewWalkthroughSummary? walkthrough,
    Set<String> nitpickMessageIds = const {},
    Set<String> alreadyPublishedFingerprints = const {},
    DiffAnchorIndex anchors = DiffAnchorIndex.permissive,
  }) {
    final inline = <GitHubInlineComment>[];
    final unanchored = <ReviewFindingDraft>[];
    final nitpicks = <ReviewFindingDraft>[];
    final promoted = <ReviewFindingDraft>[];

    for (final finding in findings) {
      final id = finding.messageId;
      if (id != null && nitpickMessageIds.contains(id)) {
        nitpicks.add(finding);
        continue;
      }
      promoted.add(finding);
      final anchor = finding.payload.anchor;
      final placeable =
          anchor.filePath != null &&
          anchor.lineNumber != null &&
          anchors.admits(
            anchor.filePath!,
            anchor.lineNumber,
            lineEnd: anchor.lineEnd,
          );
      if (placeable) {
        final fp = fingerprintOf(finding);
        if (!alreadyPublishedFingerprints.contains(fp)) {
          inline.add(
            _toInlineComment(finding, anchor.filePath!, anchor.lineNumber!, fp),
          );
        }
      } else {
        unanchored.add(finding);
      }
    }

    return GitHubReviewPlan(
      event: _eventFor(verdict.overall),
      body: _renderBody(
        verdict: verdict,
        unanchored: unanchored,
        findings: promoted,
        nitpicks: nitpicks,
        walkthrough: walkthrough,
      ),
      inlineComments: inline,
    );
  }

  GitHubInlineComment _toInlineComment(
    ReviewFindingDraft finding,
    String path,
    int lineNumber,
    String fingerprint,
  ) {
    final anchor = finding.payload.anchor;
    final isRange = anchor.lineEnd != null && anchor.lineEnd! > lineNumber;
    return GitHubInlineComment(
      path: path,
      // GitHub anchors a multi-line comment with `line` = end, `start_line` =
      // start.
      line: isRange ? anchor.lineEnd! : lineNumber,
      startLine: isRange ? lineNumber : null,
      body: _renderFindingBody(finding, fingerprint: fingerprint),
    );
  }

  /// One finding, rendered for GitHub.
  ///
  /// The shape is deliberate. A triage line first (what it is about, how much
  /// it matters, what it costs) so a reader can decide in one glance whether to
  /// read on; then the reviewer's own prose, whose first line is the imperative
  /// title; then the optional fix and agent prompt, both collapsed, because a
  /// diff and a paragraph of instructions inline would bury the sentence that
  /// explains why any of it is needed.
  String _renderFindingBody(
    ReviewFindingDraft finding, {
    required String fingerprint,
  }) {
    final p = finding.payload;
    final conf = (p.confidence * 100).round();
    final buf = StringBuffer()
      ..writeln(_labelLine(p))
      ..writeln()
      ..writeln(finding.content.trim());

    final fix = p.fixDiff;
    if (fix != null) {
      buf
        ..writeln()
        ..writeln('<details>')
        ..writeln('<summary>Proposed fix</summary>')
        ..writeln()
        ..writeln('```diff')
        ..writeln(_stripFence(fix))
        ..writeln('```')
        ..writeln()
        ..writeln('</details>');
    }

    final prompt = p.aiPrompt;
    if (prompt != null) {
      buf
        ..writeln()
        ..writeln('<details>')
        ..writeln('<summary>Prompt for AI agents</summary>')
        ..writeln()
        ..writeln('```')
        ..writeln(kAiAgentPromptGuardPreamble)
        ..writeln()
        ..writeln(_promptLocation(p))
        ..writeln(prompt.trim())
        ..writeln('```')
        ..writeln()
        ..writeln('</details>');
    }

    // The committable suggestion goes LAST, after the collapsed blocks, so the
    // comment reads as prose first and a patch second. GitHub renders it with
    // a "Commit suggestion" button, which is why it is only ever the
    // reviewer's own exact replacement lines and never something we derived.
    final suggestion = p.fixSuggestion;
    if (suggestion != null) {
      buf
        ..writeln()
        ..writeln('```suggestion')
        ..writeln(_stripFence(suggestion))
        ..writeln('```');
    }

    buf
      ..writeln()
      ..writeln('$conf% confidence · $inlineFooter')
      // Machine-readable, invisible to a reader. Recorded so the review's own
      // history can be mined later for how well-calibrated these scores are —
      // which is the only way to tune the gate on evidence rather than taste.
      ..writeln(
        '<!-- cc-review: confidence=${p.confidence.toStringAsFixed(2)}'
        '${p.category != null ? ' category=${p.category!.wireName}' : ''}'
        ' severity=${p.effectiveSeverity.wireName}'
        ' fingerprint=$fingerprint -->',
      );
    return buf.toString().trimRight();
  }

  /// Renders the single living PR summary comment maintained via edits across
  /// pushes (prefixed by [kReviewSummaryCommentMarker]).
  String buildLivingSummaryBody({
    required ReviewVerdict verdict,
    ReviewWalkthroughSummary? walkthrough,
    String? editorialNote,
    List<ReviewAxisResult> axes = const [],
    int resolvedSinceLastCount = 0,
    int findingCount = 0,
  }) {
    final buf = StringBuffer()
      ..writeln(kReviewSummaryCommentMarker)
      ..writeln(_renderVerdictBanner(verdict));

    final headSha = walkthrough?.headSha;
    if (headSha != null && headSha.isNotEmpty) {
      final shortSha = headSha.length > 8 ? headSha.substring(0, 8) : headSha;
      buf
        ..writeln()
        ..writeln('**Reviewed commit** — `$shortSha`');
    }

    if (resolvedSinceLastCount > 0) {
      buf
        ..writeln()
        ..writeln(
          '✅ **$resolvedSinceLastCount finding(s)** resolved since the previous review pass.',
        );
    }

    if (axes.isNotEmpty) {
      buf
        ..writeln()
        ..writeln('### Deterministic checks');
      for (final a in axes) {
        final note = a.note.trim().isEmpty ? '' : ' — ${a.note.trim()}';
        buf.writeln(
          '- **${a.axis.name}**: `${a.verdict.name}` (${a.findingsCount} signal(s))$note',
        );
      }
    }

    if (walkthrough != null && !walkthrough.isAbsent) {
      buf
        ..writeln()
        ..writeln(_renderWalkthrough(walkthrough));
    }

    // Preserve any Mermaid sequenceDiagram block authored in the consolidated
    // walkthrough note so architecture flows render live on GitHub.
    final mermaid = _extractFirstMermaidBlock(editorialNote);
    if (mermaid != null) {
      buf
        ..writeln()
        ..writeln(mermaid);
    }

    if (findingCount == 0 && verdict.overall == ReviewVerdictOverall.ship) {
      buf
        ..writeln()
        ..writeln('**No open issues found.**');
    }

    buf
      ..writeln()
      ..writeln('_${inlineFooter}_');
    return buf.toString().trimRight();
  }

  String? _extractFirstMermaidBlock(String? markdown) {
    if (markdown == null || markdown.isEmpty) {
      return null;
    }
    final match = RegExp(
      r'```mermaid[\s\S]*?```',
      multiLine: true,
    ).firstMatch(markdown);
    return match?.group(0)?.trim();
  }

  /// The three-axis triage line. Severity always renders (every finding has
  /// one, falling back to the priority mapping); category and effort only when
  /// the reviewer supplied them.
  String _labelLine(ReviewNodePayload p) {
    final parts = <String>[
      if (p.category != null) _categoryLabel(p.category!),
      _severityLabel(p.effectiveSeverity),
      if (p.effort != null) _effortLabel(p.effort!),
    ];
    return parts.map((s) => '_${s}_').join(' | ');
  }

  /// Where the agent should look. Named separately from the reviewer's prompt
  /// so the file and line come from the anchor we stored rather than from
  /// whatever the model remembered to type.
  String _promptLocation(ReviewNodePayload p) {
    final path = p.anchor.filePath;
    if (path == null) {
      return '';
    }
    final start = p.anchor.lineNumber;
    final end = p.anchor.lineEnd;
    final where = start == null
        ? ''
        : (end != null && end > start
              ? ' around lines $start-$end'
              : ' around line $start');
    return 'In `$path`$where:\n';
  }

  /// Strips an outer code fence if the reviewer wrapped the diff in one — it
  /// is about to be placed inside a fence of ours, and a nested fence closes
  /// the block early and spills raw markdown into the comment.
  String _stripFence(String raw) {
    final lines = raw.trim().split('\n');
    if (lines.length >= 2 &&
        lines.first.trimLeft().startsWith('```') &&
        lines.last.trim() == '```') {
      return lines.sublist(1, lines.length - 1).join('\n');
    }
    return raw.trim();
  }

  static String _categoryLabel(ReviewFindingCategory c) => switch (c) {
    ReviewFindingCategory.security => '🔒 Security',
    ReviewFindingCategory.stability => '🩺 Stability',
    ReviewFindingCategory.dataIntegrity => '🗄️ Data integrity',
    ReviewFindingCategory.correctness => '🎯 Correctness',
    ReviewFindingCategory.performance => '🚀 Performance',
    ReviewFindingCategory.maintainability => '📐 Maintainability',
  };

  // Shape as well as colour: the emoji differ from each other by more than
  // hue, so the severity survives a monochrome render and a colour-blind
  // reader.
  static String _severityLabel(ReviewFindingSeverity s) => switch (s) {
    ReviewFindingSeverity.critical => '🔴 Critical',
    ReviewFindingSeverity.major => '🟠 Major',
    ReviewFindingSeverity.minor => '🟡 Minor',
    ReviewFindingSeverity.trivial => '🔵 Trivial',
    ReviewFindingSeverity.info => '⚪ Info',
  };

  static String _effortLabel(ReviewFindingEffort e) => switch (e) {
    ReviewFindingEffort.quickWin => '⚡ Quick win',
    ReviewFindingEffort.moderate => '🔧 Moderate',
    ReviewFindingEffort.heavyLift => '🏗️ Heavy lift',
  };

  String _renderBody({
    required ReviewVerdict verdict,
    required List<ReviewFindingDraft> unanchored,
    required List<ReviewFindingDraft> findings,
    required List<ReviewFindingDraft> nitpicks,
    ReviewWalkthroughSummary? walkthrough,
  }) {
    // A review that found nothing is one line.
    //
    // This body is read in a PR timeline, not in the app. A reader who opens a
    // clean review and has to scroll a verdict banner and two empty sections
    // to learn nothing was found learns instead to stop opening them. The full
    // structure — walkthrough, area table, axes — stays on the review tab,
    // which is a reading surface and can afford it.
    //
    // Only when the verdict actually clears, though: a hold or a block with no
    // findings comes from a failing gate, and "no issues found" over the top of
    // a blocked pull request is the one shortening that would be a lie.
    if (findings.isEmpty &&
        nitpicks.isEmpty &&
        verdict.overall == ReviewVerdictOverall.ship) {
      return '**No issues found.**\n\n_${inlineFooter}_';
    }

    final buf = StringBuffer()..writeln(_renderVerdictBanner(verdict));
    if (walkthrough != null && !walkthrough.isAbsent) {
      buf
        ..writeln()
        ..writeln(_renderWalkthrough(walkthrough));
    }
    final byFile = _findingsByFile(findings);
    if (byFile.isNotEmpty) {
      buf
        ..writeln()
        ..writeln('## Findings by file (${findings.length})');
      final paths = byFile.keys.toList()..sort();
      for (final path in paths) {
        buf
          ..writeln()
          ..writeln('### `$path`')
          ..writeln();
        for (final finding in byFile[path]!) {
          buf.writeln(_renderFindingLine(finding));
        }
      }
    }
    if (unanchored.isNotEmpty) {
      buf
        ..writeln()
        ..writeln('## Findings not tied to a line (${unanchored.length})')
        ..writeln();
      for (final finding in unanchored) {
        buf.writeln(_renderFindingLine(finding));
      }
    }
    if (nitpicks.isNotEmpty) {
      // Collapsed, counted, and carrying each finding in full — the review
      // level decides what is worth interrupting a reader with, not what is
      // worth telling them.
      buf
        ..writeln()
        ..writeln('<details>')
        ..writeln('<summary>Nitpicks (${nitpicks.length})</summary>')
        ..writeln();
      for (final finding in nitpicks) {
        final path = finding.payload.anchor.filePath;
        final line = finding.payload.anchor.lineNumber;
        final where = path == null
            ? ''
            : ' `$path${line != null ? ':$line' : ''}`';
        buf
          ..writeln(
            '**${_severityLabel(finding.payload.effectiveSeverity)}**'
            '$where',
          )
          ..writeln()
          ..writeln(finding.content.trim())
          ..writeln();
      }
      buf.writeln('</details>');
    }
    buf
      ..writeln()
      ..writeln('_${inlineFooter}_');
    return buf.toString().trimRight();
  }

  /// Groups the findings by anchored file (findings without a file are the
  /// caller's `unanchored` bucket and never appear here).
  Map<String, List<ReviewFindingDraft>> _findingsByFile(
    List<ReviewFindingDraft> findings,
  ) {
    final byFile = <String, List<ReviewFindingDraft>>{};
    for (final finding in findings) {
      final path = finding.payload.anchor.filePath;
      if (path == null) {
        continue;
      }
      byFile.putIfAbsent(path, () => []).add(finding);
    }
    // Most severe first inside each file (p0 has the lowest enum index).
    for (final list in byFile.values) {
      list.sort(
        (a, b) => a.payload.priority.index.compareTo(b.payload.priority.index),
      );
    }
    return byFile;
  }

  String _renderFindingLine(ReviewFindingDraft finding) {
    final p = finding.payload;
    final conf = (p.confidence * 100).round();
    final fileNote = p.anchor.filePath != null
        ? ' (`${p.anchor.filePath}`)'
        : '';
    final summary = finding.content.trim().split('\n').first;
    // Severity, not the P-tag: the published review speaks ONE vocabulary
    // throughout (banner, listing, inline label), and P0-P3 is the app's
    // internal verdict scale that means nothing to a reader on GitHub.
    return '- **${_severityLabel(p.effectiveSeverity)} · ${p.kind.name}** '
        '($conf%)$fileNote — $summary';
  }

  String _renderWalkthrough(ReviewWalkthroughSummary w) {
    final buf = StringBuffer()..writeln('## Summary');
    if (w.headline.isNotEmpty) {
      buf
        ..writeln()
        ..writeln(w.headline);
    }
    if (w.effortScore != null) {
      buf
        ..writeln()
        ..writeln(
          '**Estimated review effort** — ${w.effortScore}'
          '${w.effortMinutes != null ? ' · ~${w.effortMinutes} min' : ''}',
        );
    }
    // Deliberately NO files-by-concern table here. GitHub already shows the
    // changed files directly above this comment, in a view built for it; a
    // second copy in prose is the kind of restatement that makes a bot's
    // output feel like filler. The table stays on the review tab, where the
    // reader has no file list of their own.
    for (final area in w.areas) {
      buf
        ..writeln()
        ..writeln('**${area.title}**')
        ..writeln();
      for (final bullet in area.bullets) {
        buf.writeln('- $bullet');
      }
    }
    if (w.riskNotes.isNotEmpty) {
      buf
        ..writeln()
        ..writeln('**Risks**')
        ..writeln();
      for (final risk in w.riskNotes) {
        buf.writeln('- $risk');
      }
    }
    return buf.toString().trimRight();
  }

  String _renderVerdictBanner(ReviewVerdict v) {
    final pct = (v.confidence * 100).round();
    final tag = switch (v.overall) {
      ReviewVerdictOverall.ship => '✅ Ship',
      ReviewVerdictOverall.hold => '⏸️ Hold',
      ReviewVerdictOverall.block => '⛔ Block',
    };
    final explanation = v.explanation.trim().isEmpty
        ? ''
        : '\n\n${v.explanation.trim()}';
    // Named by severity rather than P0-P3 for the same reason the finding
    // lines are: this document is read on GitHub, where the app's internal
    // priority scale is undefined jargon. The numbers are the same counts.
    return '## Verdict: $tag ($pct% confidence)$explanation\n\n'
        '**Counts** — Critical: ${v.p0Count} · Major: ${v.p1Count} · '
        'Minor: ${v.p2Count} · Trivial: ${v.p3Count}';
  }

  String _eventFor(ReviewVerdictOverall overall) => switch (overall) {
    ReviewVerdictOverall.block => 'REQUEST_CHANGES',
    ReviewVerdictOverall.hold || ReviewVerdictOverall.ship => 'COMMENT',
  };
}
