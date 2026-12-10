import 'package:cc_domain/features/governance/domain/services/artifact_announcement.dart';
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
///
/// The value is read back the way [encodeReviewCommentFingerprint] wrote it:
/// percent-decoded, with the zero-width space dropped that mention
/// neutralisation used to wedge after an `@` in a path before the marker
/// escaped it.
String? parseReviewCommentFingerprint(String body) {
  final match = RegExp(
    r'<!--\s*cc-review:[^>]*\bfingerprint=([^\s>]+)',
  ).firstMatch(body);
  final raw = match?.group(1)?.replaceAll('\u200B', '');
  if (raw == null || raw.isEmpty) {
    return null;
  }
  try {
    return Uri.decodeComponent(raw);
  } on ArgumentError {
    // Written before the marker was encoded, by a path with a bare `%`.
    return raw;
  }
}

/// [fingerprint] as it is written into a comment's marker. A fingerprint
/// carries the file path, and a path may hold what the marker cannot: a
/// space would end the value, `>` would end the comment, and an `@` would be
/// rewritten by mention neutralisation, so the comment would never match its
/// own finding again.
String encodeReviewCommentFingerprint(String fingerprint) =>
    fingerprint.replaceAllMapped(
      RegExp(r'[%\s@<>]|--'),
      (m) => [
        for (final unit in m[0]!.codeUnits)
          '%${unit.toRadixString(16).toUpperCase().padLeft(2, '0')}',
      ].join(),
    );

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

  /// The review event [verdict] asks for: `APPROVE` when it says ship,
  /// `REQUEST_CHANGES` when it blocks on a finding (a critical one above the
  /// confidence threshold), and `COMMENT` for everything in between: a hold,
  /// or a block only a gated axis raised. Whether an approval may actually be
  /// sent is the publisher's call (a stale head, an agent's own pull request
  /// and a forge that refuses it all fall back to `COMMENT`).
  static String eventFor(ReviewVerdict verdict) => switch (verdict.overall) {
    ReviewVerdictOverall.ship => 'APPROVE',
    ReviewVerdictOverall.block when verdict.p0Count > 0 => 'REQUEST_CHANGES',
    ReviewVerdictOverall.block || ReviewVerdictOverall.hold => 'COMMENT',
  };

  /// Builds the plan, its event chosen by [eventFor]. [walkthrough] renders
  /// narrative at body top.
  /// [nitpickMessageIds]: findings the review level demoted. One with a line
  /// in the diff is still an inline comment (its label says how little it
  /// weighs); one without goes in the collapsed body group.
  /// [suppressedMessageIds]: findings matching a dismissal a person already
  /// made → the collapsed body group, never inline.
  /// [alreadyPublishedFingerprints]: fingerprints already posted on the
  /// PR, inline or in an earlier review's body — skipped, so a second
  /// publish says only what is new.
  /// [anchors]: off-diff findings move to body; default
  /// [DiffAnchorIndex.permissive] publishes all if no diff.
  /// [movedFiles]: files whose content changed after the commit the review
  /// read ([reviewedSha]). A finding there is no longer about the lines its
  /// numbers name, so it is listed without a line and its replacement lines
  /// are never committable.
  GitHubReviewPlan execute({
    required List<ReviewFindingDraft> findings,
    required ReviewVerdict verdict,
    ReviewWalkthroughSummary? walkthrough,
    Set<String> nitpickMessageIds = const {},
    Set<String> suppressedMessageIds = const {},
    Set<String> alreadyPublishedFingerprints = const {},
    DiffAnchorIndex anchors = DiffAnchorIndex.permissive,
    Set<String> movedFiles = const {},
    String? reviewedSha,
  }) {
    final inline = <GitHubInlineComment>[];
    final outsideDiff = <ReviewFindingDraft>[];
    final moved = <ReviewFindingDraft>[];
    final nitpicks = <ReviewFindingDraft>[];
    var alreadyPosted = 0;

    for (final finding in findings) {
      final id = finding.messageId;
      final nitpick = id != null && nitpickMessageIds.contains(id);
      final fp = fingerprintOf(finding);
      if (alreadyPublishedFingerprints.contains(fp)) {
        alreadyPosted++;
        continue;
      }
      // Matched a rule a person already dismissed: said once, quietly, never
      // pinned to their code again.
      if (id != null && suppressedMessageIds.contains(id)) {
        nitpicks.add(finding);
        continue;
      }
      final anchor = finding.payload.anchor;
      final path = anchor.filePath;
      final line = anchor.lineNumber;
      if (path != null && line != null && movedFiles.contains(path)) {
        (nitpick ? nitpicks : moved).add(finding);
        continue;
      }
      final placement = path == null || line == null
          ? null
          : anchors.place(path, line, lineEnd: anchor.lineEnd);
      if (path == null || placement == null) {
        // A nitpick with no line stays in the quiet group; anything weightier
        // is shown in the open.
        (nitpick ? nitpicks : outsideDiff).add(finding);
        continue;
      }
      inline.add(_toInlineComment(finding, path, placement, fp));
    }

    return GitHubReviewPlan(
      event: eventFor(verdict),
      body: _renderBody(
        verdict: verdict,
        findings: findings,
        inlineCount: inline.length,
        alreadyPostedCount: alreadyPosted,
        outsideDiff: outsideDiff,
        moved: moved,
        reviewedSha: reviewedSha,
        nitpicks: nitpicks,
        walkthrough: walkthrough,
      ),
      inlineComments: inline,
      bodyFindingCount: outsideDiff.length + moved.length + nitpicks.length,
    );
  }

  /// One finding as the inline comment a publish would post for it, marker
  /// included, for posting on exactly the lines the finding names. The same
  /// text and the same marker as a published review, so a later publish
  /// recognises the comment and does not post the finding a second time.
  String renderInlineComment(ReviewFindingDraft finding) => _renderFindingBody(
    finding,
    fingerprint: fingerprintOf(finding),
    committable: true,
  );

  GitHubInlineComment _toInlineComment(
    ReviewFindingDraft finding,
    String path,
    DiffAnchorPlacement placement,
    String fingerprint,
  ) {
    final anchor = finding.payload.anchor;
    final wantedStart = anchor.lineNumber!;
    final wantedEnd = anchor.lineEnd != null && anchor.lineEnd! > wantedStart
        ? anchor.lineEnd!
        : wantedStart;
    final placedStart = placement.startLine ?? placement.line;
    // The reviewer's span reached past the hunk and was cut to fit. The
    // comment says which lines it is really about, and its suggestion stops
    // being committable: GitHub would apply it to the lines the comment sits
    // on, which are no longer the lines it was written to replace.
    final cut = placedStart != wantedStart || placement.line != wantedEnd;
    return GitHubInlineComment(
      path: path,
      // GitHub anchors a multi-line comment with `line` = end, `start_line` =
      // start.
      line: placement.line,
      startLine: placement.startLine,
      body: _renderFindingBody(
        finding,
        fingerprint: fingerprint,
        committable: !cut,
        coversNote: cut,
      ),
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
  ///
  /// [fingerprint] is null for a finding rendered into the review body, which
  /// is never read back. [committable] is whether the reviewer's replacement
  /// lines may render as a GitHub suggestion: only on an inline comment that
  /// sits on exactly the lines they replace. [coversNote] names the lines the
  /// finding is about when the comment could not be anchored to all of them.
  String _renderFindingBody(
    ReviewFindingDraft finding, {
    required String? fingerprint,
    required bool committable,
    bool coversNote = false,
  }) {
    final p = finding.payload;
    final conf = (p.confidence * 100).round();
    final buf = StringBuffer()
      ..writeln(_labelLine(p))
      ..writeln()
      ..writeln(finding.content.trim());
    if (coversNote) {
      buf
        ..writeln()
        ..writeln('_Covers ${_lineSpan(p)}._');
    }

    final fix = p.fixDiff;
    if (fix != null) {
      buf
        ..writeln()
        ..writeln('<details>')
        ..writeln('<summary>Proposed fix</summary>')
        ..writeln()
        ..writeln(_fenced(_clampBlock(_stripFence(fix)), info: 'diff'))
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
        ..writeln(
          _fenced(
            '$kAiAgentPromptGuardPreamble\n\n'
            '${_promptLocation(p)}${_clampBlock(prompt.trim())}',
          ),
        )
        ..writeln()
        ..writeln('</details>');
    }

    // The committable suggestion goes LAST, after the collapsed blocks, so the
    // comment reads as prose first and a patch second. GitHub renders it with
    // a "Commit suggestion" button, which is why it is only ever the
    // reviewer's own exact replacement lines and never something we derived.
    final suggestion = p.fixSuggestion;
    if (suggestion != null && committable) {
      buf
        ..writeln()
        ..writeln(_fenced(_stripFence(suggestion), info: 'suggestion'));
    } else if (suggestion != null) {
      buf
        ..writeln()
        ..writeln('<details>')
        ..writeln('<summary>Replacement for ${_lineSpan(p)}</summary>')
        ..writeln()
        ..writeln(_fenced(_clampBlock(_stripFence(suggestion))))
        ..writeln()
        ..writeln('</details>');
    }

    if (fingerprint == null) {
      buf
        ..writeln()
        ..writeln('$conf% confidence');
      return buf.toString().trimRight();
    }
    buf
      ..writeln()
      ..writeln('$conf% confidence')
      // Machine-readable, invisible to a reader. Recorded so the review's own
      // history can be mined later for how well-calibrated these scores are —
      // which is the only way to tune the gate on evidence rather than taste.
      ..writeln(
        '<!-- cc-review: confidence=${p.confidence.toStringAsFixed(2)}'
        '${p.category != null ? ' category=${p.category!.wireName}' : ''}'
        ' severity=${p.effectiveSeverity.wireName}'
        ' fingerprint=${encodeReviewCommentFingerprint(fingerprint)} -->',
      );
    return buf.toString().trimRight();
  }

  /// "line 12" or "lines 12-20", from the anchor the reviewer filed.
  String _lineSpan(ReviewNodePayload p) {
    final start = p.anchor.lineNumber;
    final end = p.anchor.lineEnd;
    if (start == null) {
      return 'the file';
    }
    return end != null && end > start ? 'lines $start-$end' : 'line $start';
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
    return parts.join(' | ');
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

  /// [content] inside a code fence longer than any run of backticks it
  /// holds. A reviewer's patch or prompt may quote a fenced block of its own;
  /// inside a three-backtick fence that closes ours early, and everything
  /// after it (the rest of the comment, its marker) spills out as raw text.
  static String _fenced(String content, {String info = ''}) {
    var longest = 0;
    for (final run in RegExp('`+').allMatches(content)) {
      final length = run.end - run.start;
      if (length > longest) {
        longest = length;
      }
    }
    final fence = '`' * (longest >= 3 ? longest + 1 : 3);
    return '$fence$info\n$content\n$fence';
  }

  /// A collapsed block is supporting material. One long enough to push the
  /// comment toward the forge's size limit is cut, and says so.
  static const int _maxBlockChars = 8000;

  static String _clampBlock(String content) => content.length <= _maxBlockChars
      ? content
      : '${content.substring(0, _maxBlockChars)}\n… (cut; the rest is in the '
            'review in Control Center)';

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

  /// The review's own body: what a reader sees in the PR timeline above the
  /// inline comments.
  ///
  /// It carries what the inline comments cannot (the verdict, the counts, the
  /// findings that have no line in the diff) and nothing they already say. A
  /// listing of the findings posted directly below it is the same review
  /// twice, and the second copy is the one that trains a reader to skim.
  String _renderBody({
    required ReviewVerdict verdict,
    required List<ReviewFindingDraft> findings,
    required int inlineCount,
    required int alreadyPostedCount,
    required List<ReviewFindingDraft> outsideDiff,
    required List<ReviewFindingDraft> moved,
    required String? reviewedSha,
    required List<ReviewFindingDraft> nitpicks,
    ReviewWalkthroughSummary? walkthrough,
  }) {
    // A review that found nothing is one line.
    //
    // Only when the verdict actually clears, though: a hold or a block with no
    // findings comes from a failing gate, and "no issues found" over the top of
    // a blocked pull request is the one shortening that would be a lie.
    if (findings.isEmpty && verdict.overall == ReviewVerdictOverall.ship) {
      return '**No issues found.**';
    }

    final buf = StringBuffer()
      ..writeln(_renderVerdictLine(verdict, findings))
      ..writeln()
      ..writeln(_verdictReason(verdict));

    final headline = walkthrough == null ? '' : _headline(walkthrough);
    if (headline.isNotEmpty) {
      buf
        ..writeln()
        ..writeln(headline);
    }

    final inlineNote =
        '$inlineCount ${_plural(inlineCount, 'comment is', 'comments are')} '
        'posted inline on the diff.';
    final earlierNote =
        '$alreadyPostedCount still-open '
        '${_plural(alreadyPostedCount, 'finding was', 'findings were')} '
        'already posted by an earlier review.';
    final placed = <String>[
      if (inlineCount > 0) inlineNote,
      if (alreadyPostedCount > 0) earlierNote,
    ];
    if (placed.isNotEmpty) {
      buf
        ..writeln()
        ..writeln(placed.join(' '));
    }

    final head = buf.toString().trimRight();
    final narrative = walkthrough == null
        ? ''
        : _renderWalkthroughDetail(walkthrough);

    // The forge refuses a body past its size limit outright, and the refusal
    // reads like a bad anchor. Give up the least valuable part first: the
    // walkthrough, then each finding's supporting blocks, then all of each
    // finding but its first line. A finding listed here appears nowhere else
    // on the pull request, so its headline is the last thing to go.
    String assemble({required bool withNarrative, required int? compact}) {
      final out = StringBuffer(head);
      if (moved.isNotEmpty) {
        final sha = reviewedSha == null || reviewedSha.isEmpty
            ? 'this review'
            : 'this review read `${_shortSha(reviewedSha)}`';
        _writeFindingGroup(
          out,
          title: 'On code changed since $sha (${moved.length})',
          findings: moved,
          open: true,
          compact: compact,
        );
      }
      if (outsideDiff.isNotEmpty) {
        // In full, not as a one-line teaser: this is the only place these
        // findings appear on the pull request.
        _writeFindingGroup(
          out,
          title: 'Outside the diff (${outsideDiff.length})',
          findings: outsideDiff,
          // Open: nothing else on the page shows them.
          open: true,
          compact: compact,
        );
      }
      if (nitpicks.isNotEmpty) {
        // Collapsed, counted, and carrying each finding in full — the review
        // level decides what is worth interrupting a reader with, not what is
        // worth telling them.
        _writeFindingGroup(
          out,
          title: 'Nitpicks (${nitpicks.length})',
          findings: nitpicks,
          open: false,
          compact: compact,
        );
      }
      if (withNarrative && narrative.isNotEmpty) {
        out
          ..writeln()
          ..writeln()
          ..writeln('<details>')
          ..writeln('<summary>Walkthrough</summary>')
          ..writeln()
          ..writeln(narrative)
          ..writeln()
          ..writeln('</details>');
      }
      return out.toString().trimRight();
    }

    for (final (withNarrative, compact) in const <(bool, int?)>[
      (true, null),
      (false, null),
      (false, 1200),
      (false, 160),
    ]) {
      final body = assemble(withNarrative: withNarrative, compact: compact);
      if (body.length <= maxBodyChars) {
        return body;
      }
    }
    return '$head\n\n_This review is too long to post in full. Every finding '
        'is in the review in Control Center._';
  }

  /// The most a review body may hold. GitHub refuses a body past 65,536
  /// characters; the margin keeps a full body clear of it.
  static const int maxBodyChars = 60000;

  static String _shortSha(String sha) =>
      sha.length <= 7 ? sha : sha.substring(0, 7);

  void _writeFindingGroup(
    StringBuffer buf, {
    required String title,
    required List<ReviewFindingDraft> findings,
    required bool open,
    required int? compact,
  }) {
    final sorted = [...findings]
      ..sort((a, b) {
        final bySeverity = a.payload.effectiveSeverity.index.compareTo(
          b.payload.effectiveSeverity.index,
        );
        return bySeverity != 0
            ? bySeverity
            : (a.payload.anchor.filePath ?? '').compareTo(
                b.payload.anchor.filePath ?? '',
              );
      });
    buf
      ..writeln()
      ..writeln()
      ..writeln(open ? '<details open>' : '<details>')
      ..writeln('<summary>$title</summary>');
    for (final finding in sorted) {
      final p = finding.payload;
      final path = p.anchor.filePath;
      final start = p.anchor.lineNumber;
      final end = p.anchor.lineEnd;
      final where = path == null
          ? 'General'
          : '`$path${start == null ? '' : ':$start'}'
                '${start != null && end != null && end > start ? '-$end' : ''}`';
      buf
        ..writeln()
        ..writeln('#### $where')
        ..writeln()
        ..writeln(
          compact != null
              ? '${_labelLine(p)}\n\n${_clipped(finding.content, compact)}'
              : _renderFindingBody(
                  finding,
                  fingerprint: null,
                  committable: false,
                ),
        );
    }
    buf
      ..writeln()
      ..writeln('</details>');
  }

  /// The first [max] characters of [content], cut at its first line when
  /// even that is too much to keep.
  static String _clipped(String content, int max) {
    final text = content.trim();
    if (text.length <= max) {
      return text;
    }
    final firstLine = text.split('\n').first.trim();
    final kept = firstLine.length <= max
        ? (max >= 1000 ? text.substring(0, max).trimRight() : firstLine)
        : firstLine.substring(0, max).trimRight();
    return '$kept…';
  }

  static String _plural(int n, String one, String many) => n == 1 ? one : many;

  /// What the pull request does, or empty when the summary does not say.
  ///
  /// A review finalized from a lead reviewer that published its report as an
  /// artifact stored the announcement line as its headline; that line says
  /// nothing about the change and is not shown.
  String _headline(ReviewWalkthroughSummary w) {
    final headline = w.headline.trim();
    return isArtifactAnnouncement(headline) ? '' : headline;
  }

  String _renderWalkthrough(ReviewWalkthroughSummary w) {
    final buf = StringBuffer()..writeln('## Summary');
    final headline = _headline(w);
    if (headline.isNotEmpty) {
      buf
        ..writeln()
        ..writeln(headline);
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
    final detail = _renderWalkthroughAreas(w);
    if (detail.isNotEmpty) {
      buf
        ..writeln()
        ..writeln(detail);
    }
    return buf.toString().trimRight();
  }

  /// The per-area narrative and the risks. An area the summary gave no
  /// narrative for (it only lists files) is skipped: a bare title is noise.
  String _renderWalkthroughAreas(ReviewWalkthroughSummary w) {
    final buf = StringBuffer();
    for (final area in w.areas) {
      if (area.bullets.isEmpty) {
        continue;
      }
      buf
        ..writeln('**${area.title}**')
        ..writeln();
      for (final bullet in area.bullets) {
        buf.writeln('- $bullet');
      }
      buf.writeln();
    }
    if (w.riskNotes.isNotEmpty) {
      buf
        ..writeln('**Risks**')
        ..writeln();
      for (final risk in w.riskNotes) {
        buf.writeln('- $risk');
      }
    }
    return buf.toString().trimRight();
  }

  /// What the review body folds away under "Walkthrough": the narrative, and
  /// the effort estimate only alongside one. Empty when there is no narrative,
  /// so a review never carries a fold that opens onto a single number.
  String _renderWalkthroughDetail(ReviewWalkthroughSummary w) {
    final areas = _renderWalkthroughAreas(w);
    if (areas.isEmpty) {
      return '';
    }
    final effort = w.effortScore == null
        ? ''
        : '**Estimated review effort** — ${w.effortScore}/5'
              '${w.effortMinutes != null ? ' · ~${w.effortMinutes} min' : ''}'
              '\n\n';
    return '$effort$areas';
  }

  static String _verdictTag(ReviewVerdictOverall overall) => switch (overall) {
    ReviewVerdictOverall.ship => '✅ Ship',
    ReviewVerdictOverall.hold => '⏸️ Hold',
    ReviewVerdictOverall.block => '⛔ Block',
  };

  /// Why the verdict is what it is, in the vocabulary the rest of the review
  /// uses.
  ///
  /// Written here rather than taken from [ReviewVerdict.explanation]: that
  /// text speaks the app's P0-P3 scale, and it describes the findings alone,
  /// so a verdict a failing check escalated reads "Hold" above "Ready to
  /// ship".
  String _verdictReason(ReviewVerdict v) {
    final failed = [
      for (final r in v.axisResults)
        if (r.gated && r.verdict == ReviewAxisVerdict.fail) r.axis.name,
    ];
    final pending = [
      for (final r in v.axisResults)
        if (r.gated &&
            r.verdict != ReviewAxisVerdict.fail &&
            !r.verdict.clearsGate)
          r.axis.name,
    ];
    String checks(List<String> names) => names.map((n) => '`$n`').join(', ');
    switch (v.overall) {
      case ReviewVerdictOverall.block:
        if (v.p0Count > 0) {
          return 'At least one critical finding should be fixed before this '
              'merges.';
        }
        return failed.isEmpty
            ? 'A required check failed.'
            : 'A required check failed: ${checks(failed)}.';
      case ReviewVerdictOverall.hold:
        if (v.p0Count > 0 || v.p1Count > 0) {
          return 'There are findings worth addressing before this merges.';
        }
        final open = [...failed, ...pending];
        return open.isEmpty
            ? 'A required check has not cleared yet.'
            : 'No critical or major findings, but a required check has not '
                  'cleared: ${checks(open)}.';
      case ReviewVerdictOverall.ship:
        return 'No critical or major findings; nothing here blocks merging.';
    }
  }

  /// The verdict and what was found, on one line: `**⏸️ Hold** · 7 findings ·
  /// 🟡 6 minor · 🔵 1 trivial`. Counted from the findings being published,
  /// by the severity each one is labelled with, so the line can never disagree
  /// with the comments under it.
  String _renderVerdictLine(
    ReviewVerdict v,
    List<ReviewFindingDraft> findings,
  ) {
    final bySeverity = <ReviewFindingSeverity, int>{};
    for (final f in findings) {
      bySeverity.update(
        f.payload.effectiveSeverity,
        (n) => n + 1,
        ifAbsent: () => 1,
      );
    }
    String severityCount(ReviewFindingSeverity s, int n) {
      final label = _severityLabel(s).split(' ');
      return '${label.first} $n ${label.last.toLowerCase()}';
    }

    final parts = <String>[
      '**${_verdictTag(v.overall)}**',
      if (findings.isEmpty)
        'no findings'
      else
        '${findings.length} ${_plural(findings.length, 'finding', 'findings')}',
      for (final s in ReviewFindingSeverity.values)
        if (bySeverity[s] case final n?) severityCount(s, n),
    ];
    return parts.join(' · ');
  }

  /// The heading of the living summary comment, which has no findings of its
  /// own to count from and so reports the verdict's counts.
  String _renderVerdictBanner(ReviewVerdict v) =>
      '## ${_verdictTag(v.overall)}\n\n${_verdictReason(v)}\n\n'
      '**Counts** — Critical: ${v.p0Count} · Major: ${v.p1Count} · '
      'Minor: ${v.p2Count} · Trivial: ${v.p3Count}';
}
