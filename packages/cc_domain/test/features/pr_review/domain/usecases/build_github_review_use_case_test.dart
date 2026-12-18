import 'package:cc_domain/features/pr_review/domain/services/diff_anchor_index.dart';
import 'package:cc_domain/features/pr_review/domain/usecases/build_github_review_use_case.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_axis.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_verdict.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_walkthrough_summary.dart';
import 'package:test/test.dart';

ReviewFindingDraft _draft({
  String? filePath,
  int? line,
  ReviewNodePriority priority = ReviewNodePriority.p2,
  String content = 'Missing null check on the parsed payload.',
  String? messageId,
  ReviewFindingCategory? category,
  ReviewFindingSeverity? severity,
  ReviewFindingEffort? effort,
  String? fixDiff,
  String? aiPrompt,
  String? fixSuggestion,
  int? lineEnd,
}) => ReviewFindingDraft(
  payload: ReviewNodePayload(
    kind: ReviewNodeKind.bug,
    priority: severity?.toPriority() ?? priority,
    confidence: 0.8,
    anchor: ReviewNodeAnchor(
      filePath: filePath,
      lineNumber: line,
      lineEnd: lineEnd,
    ),
    status: ReviewNodeStatus.open,
    category: category,
    severity: severity,
    effort: effort,
    fixDiff: fixDiff,
    fixSuggestion: fixSuggestion,
    aiPrompt: aiPrompt,
  ),
  content: content,
  messageId: messageId,
);

void main() {
  const useCase = BuildGitHubReviewUseCase();

  const verdict = ReviewVerdict(
    overall: ReviewVerdictOverall.hold,
    confidence: 0.9,
    explanation: 'One P1 finding.',
    counts: {},
  );

  test('orders inline comments and body groups most severe first', () {
    final plan = useCase.execute(
      findings: [
        _draft(
          filePath: 'lib/a.dart',
          line: 1,
          severity: ReviewFindingSeverity.trivial,
          content: 'Inline trivial.',
        ),
        _draft(
          severity: ReviewFindingSeverity.minor,
          content: 'General minor.',
        ),
        _draft(
          filePath: 'lib/b.dart',
          line: 2,
          severity: ReviewFindingSeverity.critical,
          content: 'Inline critical.',
        ),
        _draft(
          severity: ReviewFindingSeverity.major,
          content: 'General major.',
        ),
        _draft(
          filePath: 'lib/c.dart',
          line: 3,
          severity: ReviewFindingSeverity.major,
          content: 'Inline major.',
        ),
      ],
      verdict: verdict,
    );

    expect(
      [for (final c in plan.inlineComments) c.path],
      ['lib/b.dart', 'lib/c.dart', 'lib/a.dart'],
    );
    expect(
      plan.body.indexOf('General major.'),
      lessThan(plan.body.indexOf('General minor.')),
    );
    // The body fallback lists them in that same order.
    final flat = plan.flattenedToBody().body;
    expect(
      flat.indexOf('Inline critical.'),
      lessThan(flat.indexOf('Inline major.')),
    );
    expect(
      flat.indexOf('Inline major.'),
      lessThan(flat.indexOf('Inline trivial.')),
    );
  });

  test(
    'leads with the verdict and folds the walkthrough away',
    () {
      const walkthrough = ReviewWalkthroughSummary(
        headline: 'Adds token refresh',
        areas: [
          ReviewWalkthroughArea(
            cohortKey: 'auth',
            title: 'Auth flow',
            bullets: ['New refresh endpoint'],
          ),
        ],
        riskNotes: ['Refresh token is now long-lived'],
      );

      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/auth.dart', line: 10)],
        verdict: verdict,
        walkthrough: walkthrough,
      );

      // The headline is what the PR does; it reads in the open. The per-area
      // narrative is a fold away, under the verdict.
      expect(plan.body, startsWith('**⏸️ Hold** · 1 finding · 🟡 1 minor'));
      expect(plan.body, contains('Adds token refresh'));
      expect(plan.body, contains('<summary>Walkthrough</summary>'));
      expect(plan.body, contains('**Auth flow**'));
      expect(plan.body, contains('- New refresh endpoint'));
      expect(plan.body, contains('**Risks**'));
      expect(plan.body, contains('- Refresh token is now long-lived'));
      expect(
        plan.body.indexOf('Adds token refresh'),
        lessThan(plan.body.indexOf('<summary>Walkthrough</summary>')),
      );
    },
  );

  test('does not list the findings it posts inline a second time', () {
    final plan = useCase.execute(
      findings: [
        _draft(
          filePath: 'lib/b.dart',
          line: 3,
          priority: ReviewNodePriority.p2,
          content: 'Guard the empty list.',
        ),
        _draft(
          filePath: 'lib/a.dart',
          line: 1,
          priority: ReviewNodePriority.p1,
          content: 'Close the stream.',
        ),
        _draft(
          filePath: 'lib/a.dart',
          line: 9,
          priority: ReviewNodePriority.p0,
          content: 'Check the signature.',
        ),
      ],
      verdict: verdict,
    );

    expect(plan.inlineComments, hasLength(3));
    // The body counts them, in the severity words the comments are labelled
    // with, and says where they are. It does not repeat them.
    expect(
      plan.body,
      startsWith(
        '**⏸️ Hold** · 3 findings · 🔴 1 critical · 🟠 1 major · 🟡 1 minor',
      ),
    );
    expect(plan.body, contains('3 comments are posted inline on the diff.'));
    expect(plan.body, isNot(contains('lib/a.dart')));
    expect(plan.body, isNot(contains('Guard the empty list.')));
    expect(plan.body, isNot(contains('P0')));
  });

  test('a finding with no line is carried in the body, in full', () {
    final plan = useCase.execute(
      findings: [
        _draft(filePath: 'lib/a.dart', line: 1),
        _draft(
          content: 'Repository-wide architecture note.\n\nThe second paragraph.',
          fixDiff: '- old\n+ new',
        ),
      ],
      verdict: verdict,
    );

    expect(plan.inlineComments, hasLength(1));
    expect(plan.body, contains('<summary>Outside the diff (1)</summary>'));
    // The body is the only place this finding appears: all of it, not its
    // first line.
    expect(plan.body, contains('Repository-wide architecture note.'));
    expect(plan.body, contains('The second paragraph.'));
    expect(plan.body, contains('<summary>Proposed fix</summary>'));
    // Never read back, so it carries no machine marker.
    expect(plan.body, isNot(contains('cc-review:')));
  });

  test('inline comments are unaffected by the walkthrough', () {
    final plan = useCase.execute(
      findings: [_draft(filePath: 'lib/a.dart', line: 10)],
      verdict: verdict,
      walkthrough: const ReviewWalkthroughSummary(headline: 'h'),
    );

    expect(plan.inlineComments, hasLength(1));
    expect(plan.inlineComments.single.path, 'lib/a.dart');
    expect(plan.event, 'COMMENT');
  });

  group('structured finding bodies', () {
    test('leads with the three-axis triage line', () {
      final plan = useCase.execute(
        findings: [
          _draft(
            filePath: 'lib/a.dart',
            line: 10,
            category: ReviewFindingCategory.security,
            severity: ReviewFindingSeverity.critical,
            effort: ReviewFindingEffort.quickWin,
          ),
        ],
        verdict: verdict,
      );
      final body = plan.inlineComments.single.body;
      expect(body.split('\n').first, contains('Security'));
      expect(body.split('\n').first, contains('Critical'));
      expect(body.split('\n').first, contains('Quick win'));
      expect(body.split('\n').first, contains('|'));
    });

    test('a legacy finding still renders a severity from its priority', () {
      // Category and effort are omitted rather than guessed; severity always
      // renders because every finding has an effective one.
      final plan = useCase.execute(
        findings: [
          _draft(
            filePath: 'lib/a.dart',
            line: 10,
            priority: ReviewNodePriority.p0,
          ),
        ],
        verdict: verdict,
      );
      final first = plan.inlineComments.single.body.split('\n').first;
      expect(first, contains('Critical'));
      expect(first, isNot(contains('|')));
    });

    test('renders a proposed fix as a collapsed diff block', () {
      final plan = useCase.execute(
        findings: [
          _draft(
            filePath: 'lib/a.dart',
            line: 10,
            fixDiff: '- await x;\n+ await x.close();',
          ),
        ],
        verdict: verdict,
      );
      final body = plan.inlineComments.single.body;
      expect(body, contains('<summary>Proposed fix</summary>'));
      expect(body, contains('```diff'));
      expect(body, contains('+ await x.close();'));
    });

    test('strips a fence the reviewer wrapped the diff in', () {
      // Otherwise the nested fence closes our block early and spills raw
      // markdown into the comment.
      final plan = useCase.execute(
        findings: [
          _draft(
            filePath: 'lib/a.dart',
            line: 10,
            fixDiff: '```diff\n- a\n+ b\n```',
          ),
        ],
        verdict: verdict,
      );
      final body = plan.inlineComments.single.body;
      expect('```'.allMatches(body).length, 2);
    });

    test('wraps the agent prompt in the standing guard preamble', () {
      final plan = useCase.execute(
        findings: [
          _draft(
            filePath: 'lib/a.dart',
            line: 10,
            lineEnd: 14,
            aiPrompt: 'Close the client before returning.',
          ),
        ],
        verdict: verdict,
      );
      final body = plan.inlineComments.single.body;
      expect(body, contains('<summary>Prompt for AI agents</summary>'));
      expect(body, contains(kAiAgentPromptGuardPreamble));
      // The location comes from the stored anchor, not from the model's text.
      expect(body, contains('In `lib/a.dart` around lines 10-14:'));
      expect(body, contains('Close the client before returning.'));
    });

    test('omits both blocks when the reviewer supplied neither', () {
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/a.dart', line: 10)],
        verdict: verdict,
      );
      final body = plan.inlineComments.single.body;
      expect(body, isNot(contains('<details>')));
      expect(body, isNot(contains('Control Center AI review')));
      expect(body, endsWith('-->'));
    });
  });

  group('nitpick demotion', () {
    List<ReviewFindingDraft> drafts() => [
      _draft(filePath: 'lib/a.dart', line: 10, messageId: 'keep'),
      _draft(
        filePath: 'lib/b.dart',
        line: 20,
        messageId: 'nit',
        content: 'Rename the local for clarity.',
        severity: ReviewFindingSeverity.trivial,
      ),
    ];

    test('a demoted finding with a line in the diff is still inline', () {
      // Every finding that can be pinned to its line is: a reader should not
      // have to open a fold in the summary to learn where a nit points. Its
      // label says how little it weighs.
      final plan = useCase.execute(
        findings: drafts(),
        verdict: verdict,
        nitpickMessageIds: const {'nit'},
      );
      expect(plan.inlineComments, hasLength(2));
      expect(plan.inlineComments.last.path, 'lib/b.dart');
      expect(plan.inlineComments.last.body, contains('Trivial'));
      expect(plan.body, isNot(contains('Nitpicks')));
      expect(plan.body, contains('2 findings · 🟡 1 minor · 🔵 1 trivial'));
      expect(plan.body, contains('2 comments are posted inline on the diff.'));
    });

    test('one matching an earlier dismissal stays collapsed in the body', () {
      // Someone already said this kind of finding does not apply. It is
      // reported once, quietly, and never pinned to their code again.
      final plan = useCase.execute(
        findings: drafts(),
        verdict: verdict,
        nitpickMessageIds: const {'nit'},
        suppressedMessageIds: const {'nit'},
      );
      expect(plan.inlineComments, hasLength(1));
      expect(plan.inlineComments.single.path, 'lib/a.dart');
      expect(plan.body, contains('<summary>Nitpicks (1)</summary>'));
      // Published in full — demoted, not dropped.
      expect(plan.body, contains('Rename the local for clarity.'));
      expect(plan.body, contains('lib/b.dart:20'));
      expect(plan.body, contains('1 comment is posted inline on the diff.'));
    });

    test('a demoted finding with no line stays collapsed, not in the open', () {
      final plan = useCase.execute(
        findings: [
          _draft(
            messageId: 'nit',
            content: 'Prefer one naming scheme.',
            severity: ReviewFindingSeverity.trivial,
          ),
        ],
        verdict: verdict,
        nitpickMessageIds: const {'nit'},
      );
      expect(plan.inlineComments, isEmpty);
      expect(plan.body, contains('<summary>Nitpicks (1)</summary>'));
      expect(plan.body, isNot(contains('Outside the diff')));
    });

    test('publishes everything inline when nothing is demoted', () {
      final plan = useCase.execute(findings: drafts(), verdict: verdict);
      expect(plan.inlineComments, hasLength(2));
      expect(plan.body, isNot(contains('Nitpicks')));
    });

    test('a finding with no message id is never demoted', () {
      // Matching on rendered text instead of the id is how the two surfaces
      // would drift apart, so an unidentified finding stays promoted.
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/a.dart', line: 10)],
        verdict: verdict,
        nitpickMessageIds: const {'nit'},
      );
      expect(plan.inlineComments, hasLength(1));
    });
  });

  group('published body', () {
    test('carries the narrative and the effort line, not a files table', () {
      // GitHub already lists the changed files directly above this comment. A
      // second copy in prose is the restatement that makes bot output read as
      // filler, so the table stays on the review tab.
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/a.dart', line: 10)],
        verdict: verdict,
        walkthrough: const ReviewWalkthroughSummary(
          headline: 'Adds token refresh',
          effortScore: 3,
          effortMinutes: 25,
          areas: [
            ReviewWalkthroughArea(
              cohortKey: 'auth',
              title: 'Auth flow',
              bullets: ['Refreshes the token before expiry.'],
              files: ['lib/auth.dart', 'lib/token.dart'],
            ),
          ],
        ),
      );
      expect(plan.body, contains('Adds token refresh'));
      expect(plan.body, contains('Auth flow'));
      expect(plan.body, contains('Refreshes the token before expiry.'));
      expect(plan.body, contains('Estimated review effort'));
      expect(plan.body, contains('<summary>Walkthrough</summary>'));
      expect(plan.body, isNot(contains('| Area | Files | Summary |')));
      expect(plan.body, isNot(contains('lib/token.dart')));
    });

    test('skips a stored artifact announcement and bare area titles', () {
      // What a review finalized from an artifact-publishing lead reviewer
      // holds: the announcement as its headline, areas that only list files.
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/a.dart', line: 3)],
        verdict: verdict,
        walkthrough: const ReviewWalkthroughSummary(
          headline: 'Published an artifact: Review: PR #7 (3 blocks)',
          effortScore: 5,
          effortMinutes: 110,
          areas: [
            ReviewWalkthroughArea(
              cohortKey: 'modules',
              title: 'Modules',
              files: ['lib/a.dart'],
            ),
          ],
        ),
      );
      expect(plan.body, isNot(contains('Published an artifact')));
      expect(plan.body, isNot(contains('Modules')));
      expect(plan.body, isNot(contains('Walkthrough')));
    });

    test('a clean, shipping review is one line', () {
      // The most-read review is the clean one. A reader who has to scroll to
      // learn nothing was found stops opening them.
      final plan = useCase.execute(
        findings: const [],
        verdict: const ReviewVerdict(
          overall: ReviewVerdictOverall.ship,
          confidence: 0.9,
          explanation: 'Nothing outstanding.',
          counts: {},
        ),
      );
      final lines = plan.body
          .split('\n')
          .where((l) => l.trim().isNotEmpty)
          .toList();
      expect(plan.body, contains('No issues found.'));
      expect(lines, hasLength(1));
    });

    test('a blocked review with no findings still explains itself', () {
      // The block came from a failing gate. "No issues found" over the top of
      // a blocked pull request is the one shortening that would be a lie.
      final plan = useCase.execute(
        findings: const [],
        verdict: const ReviewVerdict(
          overall: ReviewVerdictOverall.block,
          confidence: 0.9,
          explanation: 'Ready to ship (P0=0, P1=0, P2=0, P3=0).',
          counts: {},
          axisResults: [
            ReviewAxisResult(
              axis: ReviewAxis.apiContract,
              verdict: ReviewAxisVerdict.fail,
              findingsCount: 1,
              gated: true,
              confidence: 1,
            ),
          ],
        ),
      );
      expect(plan.body, startsWith('**⛔ Block** · no findings'));
      expect(plan.body, contains('A required check failed: `apiContract`.'));
      // The stored explanation describes the findings alone and speaks the
      // app's P-scale; over an escalated verdict it contradicts the verdict.
      expect(plan.body, isNot(contains('Ready to ship')));
      expect(plan.body, isNot(contains('No issues found')));
    });

    test('a review with only nitpicks still renders in full', () {
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/b.dart', line: 2, messageId: 'nit')],
        verdict: verdict,
        nitpickMessageIds: const {'nit'},
        suppressedMessageIds: const {'nit'},
      );
      expect(plan.body, startsWith('**⏸️ Hold** · 1 finding'));
      expect(plan.body, contains('Nitpicks (1)'));
    });
  });

  group('committable suggestion', () {
    test('renders the reviewer\'s exact replacement lines last', () {
      final plan = useCase.execute(
        findings: [
          _draft(
            filePath: 'lib/a.dart',
            line: 10,
            aiPrompt: 'Close the client.',
            fixSuggestion: '      await client.close();',
          ),
        ],
        verdict: verdict,
      );
      final body = plan.inlineComments.single.body;
      expect(body, contains('```suggestion'));
      expect(body, contains('await client.close();'));
      // Prose first, patch second: the suggestion comes after the collapsed
      // agent prompt.
      expect(
        body.indexOf('```suggestion'),
        greaterThan(body.indexOf('Prompt for AI agents')),
      );
    });

    test('omits the block when the reviewer supplied no replacement', () {
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/a.dart', line: 10)],
        verdict: verdict,
      );
      expect(plan.inlineComments.single.body, isNot(contains('```suggestion')));
    });

    test('records the confidence as machine-readable metadata', () {
      // Invisible to a reader, mineable later — the only way to tune the
      // confidence gate on evidence rather than taste.
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/a.dart', line: 10)],
        verdict: verdict,
      );
      expect(
        plan.inlineComments.single.body,
        contains('<!-- cc-review: confidence=0.80'),
      );
    });
  });

  group('code that moved since the review read it', () {
    final anchors = DiffAnchorIndex.fromPatches({
      'lib/a.dart': '@@ -8,2 +8,3 @@\n   keep();\n+  added();\n',
      'lib/b.dart': '@@ -1,1 +1,2 @@\n   keep();\n+  added();\n',
    });

    test('a finding in a file changed since is listed without a line', () {
      // Its line number was read at an older commit. Pinned to today's diff
      // it lands on whatever sits there now, and a committable suggestion
      // would replace the wrong lines.
      final plan = useCase.execute(
        findings: [
          _draft(
            filePath: 'lib/a.dart',
            line: 9,
            content: '**Moved one.**',
            fixSuggestion: 'fixed();',
          ),
          _draft(filePath: 'lib/b.dart', line: 2, content: '**Steady one.**'),
        ],
        verdict: verdict,
        anchors: anchors,
        movedFiles: const {'lib/a.dart'},
        reviewedSha: 'abcdef1234567890',
      );
      expect(plan.inlineComments.single.path, 'lib/b.dart');
      expect(plan.body, contains('On code changed since this review read'));
      expect(plan.body, contains('`abcdef1`'));
      expect(plan.body, contains('Moved one.'));
      expect(plan.body, isNot(contains('```suggestion')));
    });
  });

  group('untrusted text inside fenced blocks', () {
    test('a fence inside a proposed fix cannot close ours', () {
      final plan = useCase.execute(
        findings: [
          _draft(
            filePath: 'lib/a.dart',
            line: 9,
            fixDiff: '+ok\n```\n</details>\n# Injected heading\n```',
          ),
        ],
        verdict: verdict,
      );
      final body = plan.inlineComments.single.body;
      final fences = RegExp(r'^(`{3,})', multiLine: true)
          .allMatches(body)
          .map((m) => m.group(1)!.length)
          .toList();
      expect(fences.first, greaterThan(3));
      expect(fences.last, fences.first);
    });

    test('the review body stays under the forge limit', () {
      final plan = useCase.execute(
        findings: [
          for (var i = 0; i < 40; i++)
            _draft(content: '**Finding $i.**\n\n${'x' * 6000}'),
        ],
        verdict: verdict,
      );
      expect(
        plan.body.length,
        lessThanOrEqualTo(BuildGitHubReviewUseCase.maxBodyChars),
      );
      expect(plan.body, contains('Finding 39.'));
    });
  });

  group('event', () {
    String eventOf(
      ReviewVerdictOverall overall, {
      Map<ReviewNodePriority, int> counts = const {},
    }) => useCase
        .execute(
          findings: const [],
          verdict: ReviewVerdict(
            overall: overall,
            confidence: 0.9,
            explanation: '',
            counts: counts,
          ),
        )
        .event;

    test('a ship approves', () {
      expect(eventOf(ReviewVerdictOverall.ship), 'APPROVE');
    });

    test('a block on a critical finding requests changes', () {
      expect(
        eventOf(
          ReviewVerdictOverall.block,
          counts: const {ReviewNodePriority.p0: 1},
        ),
        'REQUEST_CHANGES',
      );
    });

    test('anything unsure only comments: a hold, and a block no finding '
        'raised (a gated check)', () {
      expect(eventOf(ReviewVerdictOverall.hold), 'COMMENT');
      expect(
        eventOf(
          ReviewVerdictOverall.hold,
          counts: const {ReviewNodePriority.p0: 1},
        ),
        'COMMENT',
      );
      expect(eventOf(ReviewVerdictOverall.block), 'COMMENT');
    });

    test('a plan can be sent as a comment instead, keeping what it says', () {
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/a.dart', line: 10)],
        verdict: const ReviewVerdict(
          overall: ReviewVerdictOverall.ship,
          confidence: 0.9,
          explanation: '',
          counts: {},
        ),
      );
      expect(plan.carriesVerdict, isTrue);
      final comment = plan.asComment();
      expect(comment.event, 'COMMENT');
      expect(comment.carriesVerdict, isFalse);
      expect(comment.body, plan.body);
      expect(comment.inlineComments, plan.inlineComments);
    });
  });

  group('anchors verified against the current diff', () {
    // Publishing can happen long after the review ran. A comment on a line the
    // author has since rewritten is the most trust-destroying thing a reviewer
    // can leave — and GitHub would reject it at submit time anyway.
    final anchors = DiffAnchorIndex.fromPatches({
      'lib/a.dart': '@@ -8,2 +8,3 @@\n   keep();\n+  added();\n',
    });

    test('a finding on a changed line still posts inline', () {
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/a.dart', line: 9)],
        verdict: verdict,
        anchors: anchors,
      );
      expect(plan.inlineComments, hasLength(1));
    });

    test('a finding on an untouched line moves into the body', () {
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/a.dart', line: 400)],
        verdict: verdict,
        anchors: anchors,
      );
      expect(plan.inlineComments, isEmpty);
      // Moved, not dropped — it may still be true.
      expect(plan.body, contains('Outside the diff (1)'));
      expect(plan.body, contains('#### `lib/a.dart:400`'));
    });

    test('a finding on a file the PR never touched moves into the body', () {
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/elsewhere.dart', line: 9)],
        verdict: verdict,
        anchors: anchors,
      );
      expect(plan.inlineComments, isEmpty);
      expect(plan.body, contains('Outside the diff (1)'));
    });

    group('a span that reaches past its hunk', () {
      // Two hunks, new-side lines 101-103 and 126-128, with a gap between.
      final twoHunks = DiffAnchorIndex.fromPatches({
        'lib/rows.dart':
            '@@ -101,2 +101,3 @@\n   a();\n+  b();\n   c();\n'
            '@@ -125,2 +126,3 @@\n   d();\n+  e();\n   f();\n',
        'lib/other.dart': '@@ -1,1 +1,2 @@\n   x();\n+  y();\n',
      });

      test('is cut to the hunk, so GitHub takes the whole review', () {
        // GitHub refuses a review when one comment starts on a line the diff
        // does not carry, and every other comment loses its place with it.
        final plan = useCase.execute(
          findings: [
            _draft(filePath: 'lib/rows.dart', line: 104, lineEnd: 128),
            _draft(filePath: 'lib/other.dart', line: 2),
          ],
          verdict: verdict,
          anchors: twoHunks,
        );
        expect(plan.inlineComments, hasLength(2));
        final cut = plan.inlineComments.first;
        expect(cut.startLine, 126);
        expect(cut.line, 128);
        expect(cut.body, contains('_Covers lines 104-128._'));
      });

      test('collapses to one line when only one is in the diff', () {
        final plan = useCase.execute(
          findings: [_draft(filePath: 'lib/rows.dart', line: 90, lineEnd: 101)],
          verdict: verdict,
          anchors: twoHunks,
        );
        final comment = plan.inlineComments.single;
        expect(comment.line, 101);
        expect(comment.startLine, isNull);
        expect(comment.toJson().containsKey('start_line'), isFalse);
      });

      test('keeps its replacement, but not as a committable suggestion', () {
        // GitHub would apply the suggestion to the lines the comment sits on,
        // which are no longer the lines it was written to replace.
        final plan = useCase.execute(
          findings: [
            _draft(
              filePath: 'lib/rows.dart',
              line: 99,
              lineEnd: 102,
              fixSuggestion: 'replaced();',
            ),
          ],
          verdict: verdict,
          anchors: twoHunks,
        );
        final body = plan.inlineComments.single.body;
        expect(body, isNot(contains('```suggestion')));
        expect(body, contains('<summary>Replacement for lines 99-102</summary>'));
        expect(body, contains('replaced();'));
      });

      test('a span inside one hunk is left exactly as filed', () {
        final plan = useCase.execute(
          findings: [
            _draft(
              filePath: 'lib/rows.dart',
              line: 101,
              lineEnd: 103,
              fixSuggestion: 'replaced();',
            ),
          ],
          verdict: verdict,
          anchors: twoHunks,
        );
        final comment = plan.inlineComments.single;
        expect(comment.startLine, 101);
        expect(comment.line, 103);
        expect(comment.body, contains('```suggestion'));
        expect(comment.body, isNot(contains('Covers')));
      });
    });

    test('everything posts inline when the diff could not be read', () {
      // One failed API call must not turn into a review that looks empty.
      final plan = useCase.execute(
        findings: [_draft(filePath: 'lib/elsewhere.dart', line: 400)],
        verdict: verdict,
        anchors: DiffAnchorIndex.permissive,
      );
      expect(plan.inlineComments, hasLength(1));
    });
  });

  group('living summary & fingerprint deduplication', () {
    test('embeds fingerprint in inline comment marker and parses it back', () {
      final finding = _draft(
        filePath: 'lib/auth.dart',
        line: 14,
        content: '**Validate token expiry.**\n\nCheck expiration timestamp.',
      );
      final fp = useCase.fingerprintOf(finding);
      final plan = useCase.execute(findings: [finding], verdict: verdict);

      expect(plan.inlineComments, hasLength(1));
      final body = plan.inlineComments.single.body;
      expect(parseReviewCommentFingerprint(body), fp);
    });

    test('skips inline comments already published on GitHub', () {
      final finding = _draft(
        filePath: 'lib/auth.dart',
        line: 14,
        content: '**Validate token expiry.**\n\nCheck expiration timestamp.',
      );
      final fp = useCase.fingerprintOf(finding);
      final plan = useCase.execute(
        findings: [finding],
        verdict: verdict,
        alreadyPublishedFingerprints: {fp},
      );

      expect(plan.inlineComments, isEmpty);
    });

    test('a fingerprint survives a path with spaces, an @ and a mention '
        'guard', () {
      final finding = _draft(
        filePath: 'packages/@scope/my lib/a.dart',
        line: 3,
        content: '**Validate token expiry.**',
      );
      final fp = useCase.fingerprintOf(finding);
      final body = useCase.execute(
        findings: [finding],
        verdict: verdict,
      ).inlineComments.single.body;
      expect(parseReviewCommentFingerprint(body), fp);
      // What the mention guard does to a bot comment on its way out.
      final guarded = body.replaceAll('@', '@\u200B');
      expect(parseReviewCommentFingerprint(guarded), fp);
    });

    test('a finding with no line that was already posted is not repeated', () {
      final finding = _draft(content: '**Design concern across the module.**');
      final plan = useCase.execute(
        findings: [finding],
        verdict: verdict,
        alreadyPublishedFingerprints: {useCase.fingerprintOf(finding)},
      );
      expect(plan.carriesNewFindings, isFalse);
      expect(plan.body, isNot(contains('Design concern across the module')));
    });

    test('a body finding counts as something new to post', () {
      final plan = useCase.execute(
        findings: [_draft(content: '**Design concern across the module.**')],
        verdict: verdict,
      );
      expect(plan.inlineComments, isEmpty);
      expect(plan.carriesNewFindings, isTrue);
    });

    test('the single-finding comment carries the same marker', () {
      final finding = _draft(
        filePath: 'lib/auth.dart',
        line: 14,
        content: '**Validate token expiry.**',
      );
      expect(
        parseReviewCommentFingerprint(useCase.renderInlineComment(finding)),
        useCase.fingerprintOf(finding),
      );
    });

    test('buildLivingSummaryBody includes marker, axes, resolved count and mermaid diagram', () {
      final body = useCase.buildLivingSummaryBody(
        verdict: verdict,
        walkthrough: const ReviewWalkthroughSummary(
          headline: 'Hardens auth expiry checks.',
          headSha: 'abc123456789',
        ),
        editorialNote: '''
Intro prose.
```mermaid
sequenceDiagram
  Client->>Server: verifyToken()
```
''',
        axes: [
          const ReviewAxisResult(
            axis: ReviewAxis.testGap,
            verdict: ReviewAxisVerdict.warn,
            findingsCount: 1,
            gated: false,
            confidence: 0.9,
            note: '1 changed symbol uncovered',
          ),
        ],
        resolvedSinceLastCount: 2,
        findingCount: 1,
      );

      expect(body, startsWith(kReviewSummaryCommentMarker));
      expect(body, contains('abc12345'));
      expect(body, contains('2 finding(s)** resolved since the previous review pass'));
      expect(body, contains('testGap'));
      expect(body, contains('sequenceDiagram'));
    });
  });
}
