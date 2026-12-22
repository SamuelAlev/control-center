import 'dart:io';

import 'package:cc_domain/cc_domain.dart' show AgentBusRefusedException;
import 'package:cc_domain/core/domain/entities/review_space_association.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/repositories/agent_run_log_reader.dart';
import 'package:cc_domain/core/domain/repositories/review_space_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/services/slugify.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart'
    show AgentBusRefusal;
import 'package:cc_domain/features/pipelines/domain/ports/dispatch_reviewers_port.dart';
import 'package:cc_domain/features/pr_review/domain/prompts/review_briefs.dart';
import 'package:cc_domain/features/pr_review/domain/services/review_guidelines.dart';
import 'package:cc_domain/features/pr_review/domain/services/reviewer_matching_service.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/pr_review/repo_review_instructions.dart';
import 'package:path/path.dart' as p;

/// Reads a workspace's standing review guidelines.
///
/// [repoFullName] identifies the repository under review so the lookup can drop
/// guidelines scoped to a DIFFERENT repo. Unlike recall — where repo scope only
/// reorders results — a guideline is injected as a standing instruction, so
/// letting one repo's rule reach another repo's PR is a wrong review, not a
/// worse ranking.
typedef ReviewGuidelineLookup =
    Future<List<ReviewGuideline>> Function(
      String workspaceId, [
      String? repoFullName,
    ]);

/// Reads the repository-relative paths a PR changes.
typedef ReviewChangedFilesLookup =
    Future<List<String>> Function({
      required String workspaceId,
      required String repoFullName,
      required int prNumber,
    });

/// Refusal kind: no agent run asked for the reviewers, so there is no
/// conversation to start them in.
const String reviewersNeedRunKind = 'reviewers_need_run';

/// Refusal kind: the calling run's conversation is not in the review space.
const String reviewersOtherSpaceKind = 'reviewers_other_space';

/// Why no reviewer could start: [kind] is one of the `reviewers*Kind`
/// constants.
class _Refused implements Exception {
  const _Refused(this.kind, this.message);

  final String kind;
  final String message;
}

/// Implementation of [DispatchReviewersPort]: starts one read-only child
/// conversation per requested review role, under the conversation of the
/// run that asked (`dispatch_reviewers`), titled with the role.
///
/// Each role resolves to its brief ([ReviewerMatchingService.briefFor]): the
/// brief's prompt is the child's instructions, its skills are the child's,
/// and the task names the pull request, the checkout and what to file. The
/// children run in the background on the caller's run settings; the
/// sub-agent service queues those past the parent's running limit.
class DispatchReviewersService implements DispatchReviewersPort {
  /// Creates a [DispatchReviewersService].
  DispatchReviewersService({
    required this._subAgents,
    required this._runs,
    required this._reviewSpaces,
    required this._workspaces,
    required WorkspaceFilesystemPort filesystemPort,
    ReviewerMatchingService? matching,
    required this._changedFilesLookup,
    this._guidelineLookup,
  }) : _fs = filesystemPort,
       _matching = matching ?? const ReviewerMatchingService();

  final SubAgentPort _subAgents;
  final AgentRunLogReader _runs;
  final ReviewSpaceRepository _reviewSpaces;
  final WorkspaceRepository _workspaces;
  final WorkspaceFilesystemPort _fs;

  /// Reads the workspace's standing review guidelines. Null → only a
  /// repository's own `REVIEW.md` contributes.
  final ReviewGuidelineLookup? _guidelineLookup;

  /// Reads a PR's changed files, so path-scoped guidelines can be filtered to
  /// the ones this change actually touches, and so the head's `REVIEW.md` is
  /// applied only when the change leaves it alone.
  final ReviewChangedFilesLookup _changedFilesLookup;
  final ReviewerMatchingService _matching;
  static const _guidelineResolver = ReviewGuidelineResolver();

  /// The largest `REVIEW.md` worth putting in a prompt.
  ///
  /// A repository that keeps its whole style guide there would otherwise
  /// crowd out the diff itself, which is the thing being reviewed.
  static const _maxRepoInstructionBytes = 8 * 1024;

  /// Starts a reviewer for each entry of [reviewers] as a child conversation
  /// of the conversation of the run [startedByRunId], which must be a run of a conversation in
  /// [spaceId]. Otherwise nothing starts and every role is reported under
  /// `unmatched` with the refusal's `kind` ([reviewersNeedRunKind],
  /// [reviewersOtherSpaceKind]); a role the sub-agent service refuses is reported
  /// there the same way.
  ///
  /// [cohortBrief] is the deterministic review-area map (markdown) computed
  /// from the code graph before the fan-out: reviewers walk areas in impact
  /// order and stamp each finding with its `cohort_key` so the Review Hub
  /// routes findings into areas. Null sends the brief without an area map.
  /// [concurrency] is reported back; how many reviewers run at once is the
  /// agent bus's per-parent running limit.
  @override
  Future<Map<String, dynamic>> dispatch({
    required String spaceId,
    required String workspaceId,
    required List<Map<String, dynamic>> reviewers,
    required String? startedByRunId,
    int? concurrency,
    String? cohortBrief,
  }) async {
    final workspace = await _workspaces.getById(workspaceId);
    final effectiveConcurrency =
        concurrency ?? workspace?.reviewConcurrency ?? 3;
    final AgentCaller caller;
    try {
      caller = await _callerOf(workspaceId, spaceId, startedByRunId);
    } on _Refused catch (e) {
      return {
        'space_id': spaceId,
        'concurrency': effectiveConcurrency,
        'dispatched': const <Map<String, dynamic>>[],
        'unmatched': [
          for (final raw in reviewers)
            if (raw['role'] case final String role when role.trim().isNotEmpty)
              {
                'role': role.trim(),
                'scope': ?(raw['scope'] is String ? raw['scope'] : null),
                'kind': e.kind,
                'reason': e.message,
              },
        ],
      };
    }

    final assoc = await _reviewSpaces.watchBySpace(workspaceId, spaceId).first;
    final prNumber = assoc?.prNumber;
    final repoFullName = assoc?.repoFullName ?? '';
    final repoPath = await _resolveRepoPath(workspaceId, spaceId, repoFullName);
    final guidelines = await _resolveGuidelines(
      workspaceId: workspaceId,
      repoFullName: repoFullName,
      prNumber: prNumber,
      repoPath: repoPath,
    );

    final dispatched = <Map<String, dynamic>>[];
    final unmatched = <Map<String, dynamic>>[];
    for (final raw in reviewers) {
      final role = raw['role'];
      if (role is! String || role.trim().isEmpty) {
        continue;
      }
      final scope = raw['scope'] is String ? raw['scope'] as String : null;
      final override = raw['prompt_override'] is String
          ? raw['prompt_override'] as String
          : null;
      final brief = _matching.briefFor(role);
      final task =
          override ??
          _buildTask(
            role: brief.role,
            scope: scope,
            prNumber: prNumber,
            repoFullName: repoFullName,
            localRepoPath: repoPath,
            guidelines: guidelines,
            cohortBrief: cohortBrief,
          );
      try {
        final spawned = await _spawnTitled(
          caller,
          title: brief.role.trim(),
          task: task,
          instructions: brief.prompt,
          skills: brief.skills,
        );
        dispatched.add({
          'role': brief.role,
          'title': spawned.child.title,
          'conversation_id': spawned.child.id,
          'queued': spawned.queued,
        });
      } on AgentBusRefusedException catch (e) {
        unmatched.add({
          'role': brief.role,
          'scope': ?scope,
          'kind': e.code,
          'reason': e.message,
        });
      }
    }

    if (dispatched.isNotEmpty &&
        assoc != null &&
        assoc.status == ReviewSpaceStatus.requested) {
      await _reviewSpaces.updateStatus(
        workspaceId,
        assoc.id,
        ReviewSpaceStatus.inProgress,
      );
    }

    return {
      'space_id': spaceId,
      'concurrency': effectiveConcurrency,
      'dispatched': dispatched,
      'unmatched': unmatched,
    };
  }

  /// Spawns one read-only reviewer child titled [title]. The title is the
  /// server's choice, not a model's, so a title the caller's tree already
  /// uses moves on to "[title] 2", "[title] 3" … rather than refusing.
  Future<SpawnedAgent> _spawnTitled(
    AgentCaller caller, {
    required String title,
    required String task,
    required String? instructions,
    required List<String>? skills,
  }) async {
    for (var n = 1; ; n++) {
      try {
        return await _subAgents.spawn(
          caller,
          SpawnAgentRequest(
            title: n == 1 ? title : '$title $n',
            task: task,
            instructions: instructions,
            skills: skills,
            readOnly: true,
          ),
        );
      } on AgentBusRefusedException catch (e) {
        if (e.code != AgentBusRefusal.titleTakenKind || n >= _maxTitleTries) {
          rethrow;
        }
      }
    }
  }

  /// How many numbered titles a reviewer tries before the refusal stands.
  static const int _maxTitleTries = 20;

  /// The run that asks, as the child conversations' caller.
  Future<AgentCaller> _callerOf(
    String workspaceId,
    String spaceId,
    String? runId,
  ) async {
    if (runId == null) {
      throw const _Refused(
        reviewersNeedRunKind,
        'Reviewers start as child conversations of an agent run; no run '
        'asked.',
      );
    }
    final run = await _runs.getById(workspaceId, runId);
    final conversationId = run?.conversationId;
    if (run == null || conversationId == null) {
      throw const _Refused(
        reviewersNeedRunKind,
        'The run that asked for reviewers is not known.',
      );
    }
    if (run.spaceId != spaceId) {
      throw const _Refused(
        reviewersOtherSpaceKind,
        'Reviewers start in the asking run\'s own space; this space is '
        'another one.',
      );
    }
    return AgentCaller(
      workspaceId: workspaceId,
      conversationId: conversationId,
      runId: run.id,
      requestedByUserId: run.requestedByUserId,
    );
  }

  /// Resolves the PR's isolated worktree inside the conversation workspace:
  /// `<convDir>/repos/<slug>` (the provisioner's layout — there is no
  /// singular `repo/` dir). Prefers the worktree matching [repoFullName]'s
  /// repo name; falls back to the only worktree when exactly one exists.
  Future<String?> _resolveRepoPath(
    String workspaceId,
    String spaceId,
    String repoFullName,
  ) async {
    try {
      final convDir = await _fs.spaceDir(workspaceId, spaceId);
      final reposDir = Directory(p.join(convDir, 'repos'));
      if (!reposDir.existsSync()) {
        return null;
      }
      final worktrees = reposDir
          .listSync(followLinks: false)
          .whereType<Directory>()
          .toList();
      if (worktrees.isEmpty) {
        return null;
      }
      final repoName = repoFullName.contains('/')
          ? repoFullName.split('/').last
          : repoFullName;
      final slug = slugify(repoName);
      for (final dir in worktrees) {
        if (slug.isNotEmpty && p.basename(dir.path) == slug) {
          return dir.path;
        }
      }
      if (worktrees.length == 1) {
        return worktrees.single.path;
      }
    } catch (e) {
      CcInfraLog.warning(
        'dispatch_reviewers: repo path resolve failed for $spaceId: $e',
      );
    }
    return null;
  }

  /// Resolves the guideline section of the brief: the repository's own
  /// `REVIEW.md` plus the workspace guidelines whose glob this PR touches.
  ///
  /// Best-effort in every direction. A missing `REVIEW.md`, an unreadable
  /// worktree or an unavailable memory store all degrade to "no guidelines" —
  /// none of them is a reason to refuse to review a pull request.
  Future<String> _resolveGuidelines({
    required String workspaceId,
    required String repoFullName,
    required int? prNumber,
    required String? repoPath,
  }) async {
    // For a pull request, null unless the lookup answered: whether it changes
    // REVIEW.md is then unknown, and the head's copy is not applied.
    List<String>? changedFiles;
    if (prNumber != null && repoFullName.isEmpty) {
      CcInfraLog.warning(
        'dispatchReviewers: pull request #$prNumber names no repository, so '
        'REVIEW.md is not applied',
      );
    } else if (prNumber != null) {
      try {
        changedFiles = await _changedFilesLookup(
          workspaceId: workspaceId,
          repoFullName: repoFullName,
          prNumber: prNumber,
        );
      } on Object catch (e) {
        CcInfraLog.warning(
          'dispatchReviewers: could not list the files of $repoFullName'
          '#$prNumber, so REVIEW.md is not applied: $e',
        );
      }
    }

    final repoInstructions = await repoReviewInstructions(
      repoPath: repoPath,
      forPullRequest: prNumber != null,
      changedFiles: changedFiles,
      maxBytes: _maxRepoInstructionBytes,
    );

    var guidelines = <ReviewGuideline>[];
    final lookup = _guidelineLookup;
    if (lookup != null) {
      try {
        guidelines = await lookup(
          workspaceId,
          repoFullName.isEmpty ? null : repoFullName,
        );
      } on Object catch (_) {
        guidelines = const [];
      }
    }

    if (guidelines.isNotEmpty) {
      guidelines = _guidelineResolver.applicable(
        all: guidelines,
        changedFiles: changedFiles ?? const [],
      );
    }

    return _guidelineResolver.render(
      guidelines: guidelines,
      repoInstructions: repoInstructions,
    );
  }

  String _buildTask({
    required String role,
    required String? scope,
    required int? prNumber,
    required String repoFullName,
    required String? localRepoPath,
    String? cohortBrief,
    String? guidelines,
  }) {
    final prRef = prNumber != null
        ? 'PR #$prNumber in $repoFullName'
        : 'the PR in $repoFullName';
    final scopeNote = scope != null
        ? '\nScope filter: $scope — focus your review on files matching this glob.\n'
        : '';
    final repoSection = localRepoPath != null
        ? '\nThe repository is cloned at $localRepoPath with the PR branch '
              'already checked out.\n'
        : '';
    final cohortSection = cohortBrief == null || cohortBrief.trim().isEmpty
        ? ''
        : '\n$cohortBrief\n';
    final guidelineSection = guidelines == null || guidelines.trim().isEmpty
        ? ''
        : '\n$guidelines\n';
    return 'You have been assigned as the "$role" reviewer for $prRef.'
        '$scopeNote$repoSection$cohortSection$guidelineSection\n'
        '$reviewUntrustedInputNotice\n\n'
        'Review the change the way your review instructions describe: learn '
        'the system, read the whole change (`git diff`, `git show`), trace '
        'each changed symbol to its callers with `code_callers` / '
        '`code_impact`, then go through the checks for your role.\n'
        'File EVERY finding with `add_review_node`, with `file_path` and '
        '`line_number`, a `severity` and a confidence in `[0, 1]`. The '
        'review nodes are the review: a finding that exists only in your '
        'reply reaches nobody.';
  }
}
