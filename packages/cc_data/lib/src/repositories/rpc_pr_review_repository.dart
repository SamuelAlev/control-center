import 'dart:async';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/features/pr_review/domain/entities/check_run.dart';
import 'package:cc_domain/features/pr_review/domain/entities/commit_status.dart';
import 'package:cc_domain/features/pr_review/domain/entities/issue_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/job_run_detail.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_comment_hidden_reason.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_commit.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_label.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_review_submission.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_reviewer.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_stack.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_timeline_event.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_domain/features/pr_review/domain/entities/reaction_group.dart';
import 'package:cc_domain/features/pr_review/domain/entities/workflow_graph.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_domain/features/pr_review/domain/sources/pr_diff_source.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/image_diff_resolution.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/pending_review_comment.dart';
import 'package:cc_rpc/cc_rpc.dart';

/// Defers heavy patch decoding until the next event loop turn without leaving
/// cancellation queued behind that decode. The index-only variants map inline.
Stream<T> _mapAfterPaint<T>(
  Stream<Map<String, dynamic>> source,
  T Function(Map<String, dynamic>) decode, {
  required bool defer,
}) {
  if (!defer) {
    return source.map(decode);
  }
  late final StreamController<T> controller;
  StreamSubscription<Map<String, dynamic>>? subscription;
  Timer? pending;
  controller = StreamController<T>(
    onListen: () {
      subscription = source.listen(
        (data) {
          subscription!.pause();
          pending = Timer(Duration.zero, () {
            pending = null;
            if (!controller.isClosed) {
              try {
                controller.add(decode(data));
              } catch (error, stack) {
                controller.addError(error, stack);
              }
            }
            subscription?.resume();
          });
        },
        onError: controller.addError,
        onDone: controller.close,
      );
    },
    onCancel: () async {
      pending?.cancel();
      await subscription?.cancel();
    },
  );
  return controller.stream;
}

/// A [PrReviewRepository] backed by the RPC client — the thin-client data path.
///
/// The PR-review surface is per-`(owner, repo)`, unlike the workspace-scoped
/// CRUD verticals: the host binds the workspace per session, but the GitHub
/// coordinates (`owner`/`repo`) travel in every op/watch's args because a
/// workspace reviews PRs across several repos. Implements the domain interface
/// over the host's `pr_review.*` ops + `pr_review.watch*` subscriptions, mapping
/// the PR wire DTOs back to domain entities. The host owns the SWR disk cache,
/// GitHub auth and draft persistence; this client never touches a database and
/// never holds a token — it resolves the repository from the bound workspace's
/// linked repo server-side, so a foreign `(owner, repo)` is rejected there.
class RpcPrReviewRepository implements PrReviewRepository {
  /// Creates an [RpcPrReviewRepository] over the RPC client for `(owner, repo)`.
  ///
  /// [workspaceId] is the workspace this repository is scoped to; the host
  /// resolves the repository against THAT workspace's linked repos.
  RpcPrReviewRepository(
    this._client, {
    required this.workspaceId,
    required this._owner,
    required this._repo,
  });

  final RemoteRpcClient _client;

  /// The workspace this repository was resolved for. Sent explicitly with
  /// every op/watch: the client's default `workspace_id` injection tracks the
  /// ACTIVE workspace and a repo-scoped repository (a sidebar association's
  /// PR, resolved for the association's own workspace) must not have its
  /// coordinates re-paired with whichever workspace happens to be active when
  /// the request goes out — that mispairing is a guaranteed
  /// "repository is not linked to this workspace" rejection.
  final String workspaceId;
  final String _owner;
  final String _repo;

  Map<String, dynamic> _coords([Map<String, dynamic> extra = const {}]) => {
    'workspace_id': workspaceId,
    'owner': _owner,
    'repo': _repo,
    ...extra,
  };

  // ---- DTO → entity mapping ----

  static PrUser _prUserFromDto(PrUserDto d) =>
      PrUser(login: d.login, avatarUrl: d.avatarUrl, name: d.name);

  static PrUser? _userFromDto(PrUserDto? d) =>
      d == null ? null : _prUserFromDto(d);

  static ReactionGroup _reactionFromDto(ReactionGroupDto d) => ReactionGroup(
    content: d.content,
    emoji: ReactionGroup.emojiForContent(d.content),
    count: d.count,
    userReacted: d.userReacted,
    usernames: d.usernames,
  );

  static List<ReactionGroup> _reactionsFromDto(List<ReactionGroupDto> dtos) =>
      dtos.map(_reactionFromDto).toList();

  static PullRequest _pullRequestFromDto(PullRequestDto d) => PullRequest(
    id: d.id,
    number: d.number,
    title: d.title,
    body: d.body,
    state: PrStateExtension.fromString(d.state),
    isDraft: d.isDraft,
    author: _userFromDto(d.author),
    createdAt: d.createdAt == null ? null : DateTime.tryParse(d.createdAt!),
    updatedAt: d.updatedAt == null ? null : DateTime.tryParse(d.updatedAt!),
    repoFullName: d.repoFullName,
    htmlUrl: d.htmlUrl,
    externalId: d.externalId,
    headSha: d.headSha,
    baseRef: d.baseRef,
    baseSha: d.baseSha,
    headRef: d.headRef,
    requestedReviewers: d.requestedReviewers.map(_prUserFromDto).toList(),
    requestedTeamSlugs: d.requestedTeamSlugs,
    assignees: d.assignees.map(_prUserFromDto).toList(),
    labels: [
      for (final l in d.labels)
        if (l.name.isNotEmpty)
          PrLabel(name: l.name, color: l.color, description: l.description),
    ],
    mergedAt: d.mergedAt == null ? null : DateTime.tryParse(d.mergedAt!),
    reviewedByMe: d.reviewedByMe,
    reactions: _reactionsFromDto(d.reactions),
    bodyHtml: d.bodyHtml,
    changedFiles: d.changedFiles,
    commitsCount: d.commitsCount,
    additions: d.additions,
    deletions: d.deletions,
    commentsCount: d.commentsCount,
    checksStatus: _prChecksStatusByName[d.checksStatus] ?? PrChecksStatus.none,
    mergeableState:
        _prMergeableStateByName[d.mergeableState] ?? PrMergeableState.unknown,
    reviewDecision: PrReviewDecision.fromString(d.reviewDecision),
  );

  static PrFile _fileFromDto(PrFileDto d) => PrFile(
    filename: d.filename,
    status: PrFileStatusExtension.fromString(d.status),
    additions: d.additions,
    deletions: d.deletions,
    patch: d.patch,
    previousFilename: d.previousFilename,
    viewerViewedState: PrFileViewedStateExtension.fromWireName(
      d.viewerViewedState,
    ),
  );

  static PrCommit _commitFromDto(PrCommitDto d) => PrCommit(
    sha: d.sha,
    message: d.message,
    author: _userFromDto(d.author),
    date: d.date == null ? null : DateTime.tryParse(d.date!),
  );

  static PrReviewSubmissionState _reviewStateFromName(String name) =>
      _prReviewSubmissionStateByName[name] ?? PrReviewSubmissionState.commented;

  static PrReviewSubmission _reviewFromDto(PrReviewSubmissionDto d) =>
      PrReviewSubmission(
        id: d.id,
        state: _reviewStateFromName(d.state),
        author: _userFromDto(d.author),
        body: d.body,
        bodyHtml: d.bodyHtml,
        hiddenReason: PrCommentHiddenReason.fromName(d.hiddenReason),
        submittedAt: d.submittedAt == null
            ? null
            : DateTime.tryParse(d.submittedAt!),
        reactions: _reactionsFromDto(d.reactions),
      );

  static PrTimelineEvent _timelineEventFromDto(PrTimelineEventDto d) =>
      PrTimelineEvent(
        kind:
            _prTimelineEventKindByName[d.kind] ??
            PrTimelineEventKind.reviewRequested,
        actor: _userFromDto(d.actor),
        reviewerName: d.reviewerName,
        reviewerIsTeam: d.reviewerIsTeam,
        reviewerAvatarUrl: d.reviewerAvatarUrl,
        label: d.label == null || d.label!.name.isEmpty
            ? null
            : PrLabel(
                name: d.label!.name,
                color: d.label!.color,
                description: d.label!.description,
              ),
        createdAt: d.createdAt == null ? null : DateTime.tryParse(d.createdAt!),
      );

  static PrCodeReviewComment _reviewCommentFromDto(PrCodeReviewCommentDto d) =>
      PrCodeReviewComment(
        id: d.id,
        body: d.body,
        bodyHtml: d.bodyHtml,
        hiddenReason: PrCommentHiddenReason.fromName(d.hiddenReason),
        user: _userFromDto(d.user),
        path: d.path,
        position: d.position,
        createdAt: d.createdAt == null ? null : DateTime.tryParse(d.createdAt!),
        side: d.side,
        inReplyToId: d.inReplyToId,
        reviewId: d.reviewId,
        startLine: d.startLine,
        diffHunk: d.diffHunk,
        line: d.line,
        originalLine: d.originalLine,
        threadId: d.threadId,
        isResolved: d.isResolved,
        isFileLevel: d.isFileLevel,
        isOutdated: d.isOutdated,
        reactions: _reactionsFromDto(d.reactions),
      );

  static IssueComment _issueCommentFromDto(IssueCommentDto d) => IssueComment(
    id: d.id,
    body: d.body,
    bodyHtml: d.bodyHtml,
    hiddenReason: PrCommentHiddenReason.fromName(d.hiddenReason),
    user: _userFromDto(d.user),
    createdAt: d.createdAt == null ? null : DateTime.tryParse(d.createdAt!),
    reactions: _reactionsFromDto(d.reactions),
  );

  static CheckRun _checkRunFromDto(CheckRunDto d) => CheckRun(
    name: d.name,
    status: CheckRunStatusExtension.fromString(d.status),
    conclusion: d.conclusion == null
        ? null
        : CheckRunConclusionExtension.fromString(d.conclusion!),
    htmlUrl: d.htmlUrl,
    startedAt: d.startedAt == null ? null : DateTime.tryParse(d.startedAt!),
    completedAt: d.completedAt == null
        ? null
        : DateTime.tryParse(d.completedAt!),
    output: d.output,
    workflowName: d.workflowName,
    checkSuiteId: d.checkSuiteId,
    jobId: d.jobId,
    workflowRunId: d.workflowRunId,
  );

  static JobRunStep _jobRunStepFromDto(JobRunStepDto d) => JobRunStep(
    number: d.number,
    name: d.name,
    status: CheckRunStatusExtension.fromString(d.status),
    conclusion: d.conclusion == null
        ? null
        : CheckRunConclusionExtension.fromString(d.conclusion!),
    startedAt: d.startedAt == null ? null : DateTime.tryParse(d.startedAt!),
    completedAt: d.completedAt == null
        ? null
        : DateTime.tryParse(d.completedAt!),
  );

  static JobRunDetail _jobRunDetailFromDto(JobRunDetailDto d) => JobRunDetail(
    jobId: d.jobId,
    status: CheckRunStatusExtension.fromString(d.status),
    conclusion: d.conclusion == null
        ? null
        : CheckRunConclusionExtension.fromString(d.conclusion!),
    htmlUrl: d.htmlUrl,
    steps: d.steps.map(_jobRunStepFromDto).toList(growable: false),
    logs: d.logs,
    logsTruncated: d.logsTruncated,
  );

  static CommitStatus _commitStatusFromDto(CommitStatusDto d) => CommitStatus(
    context: d.context,
    state: CommitStatusStateExtension.fromString(d.state),
    targetUrl: d.targetUrl,
    description: d.description,
    updatedAt: d.updatedAt == null ? null : DateTime.tryParse(d.updatedAt!),
  );

  static PrReviewer _reviewerFromDto(PrReviewerDto d) {
    final state = _reviewStateFromName(d.state);
    if (d.kind == 'team') {
      return PrTeamReviewer(
        name: d.name,
        slug: d.slug,
        avatarUrl: d.avatarUrl,
        isCodeOwner: d.isCodeOwner,
        awaitsReady: d.awaitsReady,
        state: state,
        reviews: [
          for (final review in d.reviews)
            if (_userFromDto(review.user) case final user?)
              PrTeamMemberReview(
                user: user,
                state: _reviewStateFromName(review.state),
              ),
        ],
      );
    }
    return PrUserReviewer(
      user: _userFromDto(d.user) ?? const PrUser(login: '', avatarUrl: ''),
      isBot: d.isBot,
      isCodeOwner: d.isCodeOwner,
      awaitsReady: d.awaitsReady,
      state: state,
    );
  }

  static PrReviewerCandidate _candidateFromDto(PrReviewerCandidateDto d) =>
      PrReviewerCandidate(
        kind: d.kind == 'team' ? ReviewerKind.team : ReviewerKind.user,
        key: d.key,
        label: d.label,
        avatarUrl: d.avatarUrl,
      );

  // ---- Watches ----

  @override
  Stream<PullRequest?> watchPullRequest(int prNumber) => _client
      .subscribe('pr_review.watchPullRequest', _coords({'pr_number': prNumber}))
      .map((data) {
        final pr = data['pull_request'];
        return pr is Map
            ? _pullRequestFromDto(
                PullRequestDto.fromJson(pr.cast<String, dynamic>()),
              )
            : null;
      });

  @override
  Stream<String> watchDiff(int prNumber) => _client
      .subscribe('pr_review.watchDiff', _coords({'pr_number': prNumber}))
      .map((data) => data['diff'] as String? ?? '');

  @override
  Stream<List<PrFile>> watchFiles(int prNumber, {bool includePatches = true}) =>
      _mapAfterPaint(
        _client.subscribe(
          'pr_review.watchFiles',
          _coords({
            'pr_number': prNumber,
            if (!includePatches) 'include_patches': false,
          }),
        ),
        _filesFromData,
        defer: includePatches,
      );

  /// The same subscription as [watchFiles] with patches, read as loads so
  /// the server's `truncated` (the forge capped its listing) survives.
  @override
  Stream<PrFilesLoad> watchFilesLoad(int prNumber) => _mapAfterPaint(
    _client.subscribe('pr_review.watchFiles', _coords({'pr_number': prNumber})),
    (data) => PrFilesLoad(
      files: _filesFromData(data),
      isComplete: true,
      truncated: data['truncated'] == true,
    ),
    defer: true,
  );

  @override
  Stream<String> watchFileContent(String path, String ref) => _client
      .subscribe(
        'pr_review.watchFileContent',
        _coords({'path': path, 'ref': ref}),
      )
      .map((data) => data['content'] as String? ?? '');

  @override
  Future<ImageDiffResolution> resolveImageDiff({
    required String path,
    String? previousPath,
    required String baseRef,
    required String headRef,
    required PrFileStatus status,
  }) async {
    final data = await _client.call(
      'pr_review.resolveImageDiff',
      _coords({
        'path': path,
        if (previousPath != null && previousPath.isNotEmpty)
          'previous_path': previousPath,
        'base_ref': baseRef,
        'head_ref': headRef,
        'status': status.name,
      }),
    );
    return ImageDiffResolution.fromJson(data);
  }

  @override
  Stream<List<PrCommit>> watchCommits(int prNumber) => _client
      .subscribe('pr_review.watchCommits', _coords({'pr_number': prNumber}))
      .map(
        (data) => ((data['commits'] as List?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map(
              (c) => _commitFromDto(
                PrCommitDto.fromJson(c.cast<String, dynamic>()),
              ),
            )
            .toList(),
      );

  @override
  Stream<List<PrFile>> watchCommitFiles(String sha) => _client
      .subscribe('pr_review.watchCommitFiles', _coords({'sha': sha}))
      .map(_filesFromData);

  @override
  Stream<List<PrReviewSubmission>> watchReviews(int prNumber) => _client
      .subscribe('pr_review.watchReviews', _coords({'pr_number': prNumber}))
      .map(
        (data) => ((data['reviews'] as List?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map(
              (r) => _reviewFromDto(
                PrReviewSubmissionDto.fromJson(r.cast<String, dynamic>()),
              ),
            )
            .toList(),
      );

  @override
  Stream<List<PrCodeReviewComment>> watchReviewComments(
    int prNumber, {
    bool includeHunks = true,
  }) => _mapAfterPaint(
    _client.subscribe(
      'pr_review.watchReviewComments',
      _coords({
        'pr_number': prNumber,
        if (!includeHunks) 'include_hunks': false,
      }),
    ),
    (data) => ((data['comments'] as List?) ?? const [])
        .whereType<Map<Object?, Object?>>()
        .map(
          (c) => _reviewCommentFromDto(
            PrCodeReviewCommentDto.fromJson(c.cast<String, dynamic>()),
          ),
        )
        .toList(),
    defer: includeHunks,
  );

  @override
  Stream<List<IssueComment>> watchIssueComments(int prNumber) => _client
      .subscribe(
        'pr_review.watchIssueComments',
        _coords({'pr_number': prNumber}),
      )
      .map(
        (data) => ((data['comments'] as List?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map(
              (c) => _issueCommentFromDto(
                IssueCommentDto.fromJson(c.cast<String, dynamic>()),
              ),
            )
            .toList(),
      );

  @override
  Stream<List<PrTimelineEvent>> watchTimelineEvents(int prNumber) => _client
      .subscribe(
        'pr_review.watchTimelineEvents',
        _coords({'pr_number': prNumber}),
      )
      .map(
        (data) => ((data['events'] as List?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map(
              (e) => _timelineEventFromDto(
                PrTimelineEventDto.fromJson(e.cast<String, dynamic>()),
              ),
            )
            .toList(),
      );

  @override
  Stream<List<CheckRun>> watchCheckRuns(int prNumber) => _client
      .subscribe('pr_review.watchCheckRuns', _coords({'pr_number': prNumber}))
      .map(
        (data) => ((data['check_runs'] as List?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map(
              (c) => _checkRunFromDto(
                CheckRunDto.fromJson(c.cast<String, dynamic>()),
              ),
            )
            .toList(),
      );

  @override
  Future<JobRunDetail?> getJobRunDetail(int jobId) async {
    final data = await _client.call(
      'pr_review.getJobRunDetail',
      _coords({'job_id': jobId}),
    );
    final raw = data['job'];
    if (raw is! Map) {
      return null;
    }
    return _jobRunDetailFromDto(
      JobRunDetailDto.fromJson(raw.cast<String, dynamic>()),
    );
  }

  @override
  Future<void> rerunCheck({required int prNumber, required int jobId}) =>
      _client.call(
        'pr_review.rerunCheck',
        _coords({'pr_number': prNumber, 'job_id': jobId}),
      );

  /// Cached-first job steps/logs for the Actions accordion. The caller keeps
  /// polling with [getJobRunDetail] while the job is running.
  Stream<JobRunDetail?> watchJobRunDetail(int jobId) => _client
      .watchCall('pr_review.getJobRunDetail', _coords({'job_id': jobId}))
      .map((data) {
        final raw = data['job'];
        return raw is Map
            ? _jobRunDetailFromDto(
                JobRunDetailDto.fromJson(raw.cast<String, dynamic>()),
              )
            : null;
      });

  @override
  Future<WorkflowGraph?> getWorkflowGraph(int workflowRunId) async {
    final data = await _client.call(
      'pr_review.getWorkflowGraph',
      _coords({'run_id': workflowRunId}),
    );
    final raw = data['graph'];
    if (raw is! Map) {
      return null;
    }
    final d = WorkflowGraphDto.fromJson(raw.cast<String, dynamic>());
    return WorkflowGraph(
      name: d.name,
      jobs: d.jobs
          .map((j) => WorkflowJobNode(id: j.id, name: j.name, needs: j.needs))
          .toList(growable: false),
    );
  }

  @override
  Stream<List<CommitStatus>> watchCommitStatuses(int prNumber) => _client
      .subscribe(
        'pr_review.watchCommitStatuses',
        _coords({'pr_number': prNumber}),
      )
      .map(
        (data) => ((data['statuses'] as List?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map(
              (s) => _commitStatusFromDto(
                CommitStatusDto.fromJson(s.cast<String, dynamic>()),
              ),
            )
            .toList(),
      );

  @override
  Stream<List<PrReviewer>> watchReviewers(int prNumber) => _client
      .subscribe('pr_review.watchReviewers', _coords({'pr_number': prNumber}))
      .map(
        (data) => ((data['reviewers'] as List?) ?? const [])
            .whereType<Map<Object?, Object?>>()
            .map(
              (r) => _reviewerFromDto(
                PrReviewerDto.fromJson(r.cast<String, dynamic>()),
              ),
            )
            .toList(),
      );

  // ---- Reads ----

  @override
  Future<String?> getDraft(int prNumber) async {
    final data = await _client.call(
      'pr_review.getDraft',
      _coords({'pr_number': prNumber}),
    );
    return data['draft'] as String?;
  }

  @override
  Future<List<PrUser>> listAssignableUsers() async {
    final data = await _client.call('pr_review.listAssignableUsers', _coords());
    return ((data['users'] as List?) ?? const [])
        .whereType<Map<Object?, Object?>>()
        .map((u) => PrUserDto.fromJson(u.cast<String, dynamic>()))
        .map(_prUserFromDto)
        .toList();
  }

  @override
  Future<List<PrReviewerCandidate>> listRequestableReviewers() async {
    final data = await _client.call(
      'pr_review.listRequestableReviewers',
      _coords(),
    );
    return ((data['candidates'] as List?) ?? const [])
        .whereType<Map<Object?, Object?>>()
        .map(
          (c) => _candidateFromDto(
            PrReviewerCandidateDto.fromJson(c.cast<String, dynamic>()),
          ),
        )
        .toList();
  }

  @override
  Future<List<PrUser>> listSuggestedReviewers(int prNumber) async {
    final data = await _client.call(
      'pr_review.suggestedReviewers',
      _coords({'pr_number': prNumber}),
    );
    return ((data['users'] as List?) ?? const [])
        .whereType<Map<Object?, Object?>>()
        .map((u) => PrUserDto.fromJson(u.cast<String, dynamic>()))
        .map(_prUserFromDto)
        .toList();
  }

  // ---- Mutations ----

  @override
  Future<void> invalidatePullRequest(int prNumber) => _client.call(
    'pr_review.invalidatePullRequest',
    _coords({'pr_number': prNumber}),
  );

  @override
  Future<void> invalidateDiff(int prNumber) => _client.call(
    'pr_review.invalidateDiff',
    _coords({'pr_number': prNumber}),
  );

  @override
  Future<void> markFileAsViewed({
    required int prNumber,
    required String externalId,
    required String path,
    required bool viewed,
  }) => _client.call(
    'pr_review.markFileAsViewed',
    _coords({
      'pr_number': prNumber,
      'external_id': externalId,
      'path': path,
      'viewed': viewed,
    }),
  );

  @override
  Future<Map<String, dynamic>> postReviewComment({
    required int prNumber,
    required String commitSha,
    required String path,
    required int line,
    required String side,
    required String body,
    int? startLine,
    String? startSide,
  }) async {
    final data = await _client.call(
      'pr_review.postReviewComment',
      _coords({
        'pr_number': prNumber,
        'commit_sha': commitSha,
        'path': path,
        'line': line,
        'side': side,
        'body': body,
        'start_line': ?startLine,
        'start_side': ?startSide,
      }),
    );
    final result = data['result'];
    return result is Map ? result.cast<String, dynamic>() : <String, dynamic>{};
  }

  @override
  Future<Map<String, dynamic>> postFileComment({
    required int prNumber,
    required String commitSha,
    required String path,
    required String body,
  }) async {
    final data = await _client.call(
      'pr_review.postFileComment',
      _coords({
        'pr_number': prNumber,
        'commit_sha': commitSha,
        'path': path,
        'body': body,
      }),
    );
    final result = data['result'];
    return result is Map ? result.cast<String, dynamic>() : <String, dynamic>{};
  }

  @override
  Future<void> replyToReviewComment({
    required int prNumber,
    required int parentCommentId,
    required String body,
  }) => _client.call(
    'pr_review.replyToReviewComment',
    _coords({
      'pr_number': prNumber,
      'parent_comment_id': parentCommentId,
      'body': body,
    }),
  );

  @override
  Future<void> upsertDraft(int prNumber, String text) => _client.call(
    'pr_review.upsertDraft',
    _coords({'pr_number': prNumber, 'text': text}),
  );

  @override
  Future<void> clearDraft(int prNumber) =>
      _client.call('pr_review.clearDraft', _coords({'pr_number': prNumber}));

  @override
  Future<String> uploadContent(
    String path,
    String base64Content,
    String message,
  ) async {
    final data = await _client.call(
      'pr_review.uploadContent',
      _coords({
        'path': path,
        'base64_content': base64Content,
        'message': message,
      }),
    );
    return data['url'] as String? ?? '';
  }

  @override
  Future<void> toggleReviewCommentReaction({
    required int commentId,
    required int prNumber,
    required String content,
    required bool add,
    String? currentUserLogin,
  }) => _client.call(
    'pr_review.toggleReviewCommentReaction',
    _coords({
      'comment_id': commentId,
      'pr_number': prNumber,
      'content': content,
      'add': add,
      'current_user_login': ?currentUserLogin,
    }),
  );

  @override
  Future<void> toggleIssueCommentReaction({
    required int commentId,
    required int prNumber,
    required String content,
    required bool add,
    String? currentUserLogin,
  }) => _client.call(
    'pr_review.toggleIssueCommentReaction',
    _coords({
      'comment_id': commentId,
      'pr_number': prNumber,
      'content': content,
      'add': add,
      'current_user_login': ?currentUserLogin,
    }),
  );

  @override
  Future<void> togglePullRequestReaction({
    required int prNumber,
    required String content,
    required bool add,
    String? currentUserLogin,
  }) => _client.call(
    'pr_review.togglePullRequestReaction',
    _coords({
      'pr_number': prNumber,
      'content': content,
      'add': add,
      'current_user_login': ?currentUserLogin,
    }),
  );

  @override
  Future<void> toggleReviewReaction({
    required int reviewId,
    required int prNumber,
    required String content,
    required bool add,
    String? currentUserLogin,
  }) => _client.call(
    'pr_review.toggleReviewReaction',
    _coords({
      'review_id': reviewId,
      'pr_number': prNumber,
      'content': content,
      'add': add,
      'current_user_login': ?currentUserLogin,
    }),
  );

  @override
  Future<void> submitReview({
    required int prNumber,
    required String event,
    String? body,
    List<PendingReviewComment> comments = const [],
  }) => _client.call(
    'pr_review.submitReview',
    _coords({
      'pr_number': prNumber,
      'event': event,
      'body': ?body,
      if (comments.isNotEmpty)
        'comments': [for (final c in comments) c.toWire()],
    }),
  );

  @override
  Future<void> setReviewThreadResolved({
    required int prNumber,
    required String threadId,
    required bool resolved,
  }) => _client.call(
    'pr_review.setReviewThreadResolved',
    _coords({
      'pr_number': prNumber,
      'thread_id': threadId,
      'resolved': resolved,
    }),
  );

  @override
  Future<PrMergeOutcome> mergePullRequest({
    required int prNumber,
    required String mergeMethod,
    String? commitTitle,
    String? commitMessage,
    String? idempotencyKey,
  }) async {
    final data = await _client.call(
      'pr_review.mergePullRequest',
      _coords({
        'pr_number': prNumber,
        'merge_method': mergeMethod,
        'commit_title': ?commitTitle,
        'commit_message': ?commitMessage,
      }),
      idempotencyKey: idempotencyKey,
    );
    final result = data['result'];
    final json = result is Map
        ? result.cast<String, dynamic>()
        : const <String, dynamic>{};
    return PrMergeOutcome(
      merged: json['merged'] as bool? ?? false,
      message: json['message'] as String? ?? '',
      sha: json['sha'] as String?,
    );
  }

  @override
  Future<void> closePullRequest({required int prNumber}) => _client.call(
    'pr_review.closePullRequest',
    _coords({'pr_number': prNumber}),
  );

  @override
  Future<void> setPullRequestDraft({
    required int prNumber,
    required bool draft,
  }) => _client.call(
    'pr_review.setPullRequestDraft',
    _coords({'pr_number': prNumber, 'draft': draft}),
  );

  // ── PR stacks (GitHub stacks REST API via the host) ──

  static PrStack _stackFromDto(PrStackDto d) => PrStack(
    id: d.id,
    number: d.number,
    externalId: d.externalId,
    url: d.url,
    baseRef: d.baseRef,
    open: d.open,
    createdAt: d.createdAt == null ? null : DateTime.tryParse(d.createdAt!),
    pullRequests: [
      for (final e in d.pullRequests)
        PrStackEntry(
          number: e.number,
          state: PrStackEntryState.fromString(e.state),
          isDraft: e.isDraft,
          headRef: e.headRef,
          headSha: e.headSha,
          mergedAt: e.mergedAt == null ? null : DateTime.tryParse(e.mergedAt!),
        ),
    ],
  );

  static PrStack? _optionalStack(Map<String, dynamic> data) {
    final raw = data['stack'];
    return raw is Map
        ? _stackFromDto(PrStackDto.fromJson(raw.cast<String, dynamic>()))
        : null;
  }

  @override
  Future<List<PrStack>> listStacks({int? prNumber}) async {
    final data = await _client.call(
      'pr_review.listStacks',
      _coords({'pr_number': ?prNumber}),
    );
    return [
      for (final raw in (data['stacks'] as List?) ?? const [])
        if (raw is Map)
          _stackFromDto(PrStackDto.fromJson(raw.cast<String, dynamic>())),
    ];
  }

  @override
  Future<PrStack> createStack({required List<int> prNumbers}) async {
    final data = await _client.call(
      'pr_review.createStack',
      _coords({'pull_requests': prNumbers}),
    );
    final stack = _optionalStack(data);
    if (stack == null) {
      throw StateError('pr_review.createStack returned no stack');
    }
    return stack;
  }

  @override
  Future<PrStack?> addToStack({
    required int stackNumber,
    required List<int> prNumbers,
  }) async {
    final data = await _client.call(
      'pr_review.addToStack',
      _coords({'stack_number': stackNumber, 'pull_requests': prNumbers}),
    );
    return _optionalStack(data);
  }

  @override
  Future<PrStack?> unstack({required int stackNumber}) async {
    final data = await _client.call(
      'pr_review.unstack',
      _coords({'stack_number': stackNumber}),
    );
    return _optionalStack(data);
  }

  @override
  Future<void> updatePullRequest({
    required int prNumber,
    String? title,
    String? body,
  }) => _client.call(
    'pr_review.updatePullRequest',
    _coords({'pr_number': prNumber, 'title': ?title, 'body': ?body}),
  );

  @override
  Future<void> postIssueComment({
    required int prNumber,
    required String body,
  }) => _client.call(
    'pr_review.postIssueComment',
    _coords({'pr_number': prNumber, 'body': body}),
  );

  @override
  Future<void> updateIssueComment({
    required int prNumber,
    required int commentId,
    required String body,
  }) => _client.call(
    'pr_review.updateIssueComment',
    _coords({'pr_number': prNumber, 'comment_id': commentId, 'body': body}),
  );

  @override
  Future<void> deleteIssueComment({
    required int prNumber,
    required int commentId,
  }) => _client.call(
    'pr_review.deleteIssueComment',
    _coords({'pr_number': prNumber, 'comment_id': commentId}),
  );

  @override
  Future<void> updateReviewComment({
    required int prNumber,
    required int commentId,
    required String body,
  }) => _client.call(
    'pr_review.updateReviewComment',
    _coords({'pr_number': prNumber, 'comment_id': commentId, 'body': body}),
  );

  @override
  Future<void> deleteReviewComment({
    required int prNumber,
    required int commentId,
  }) => _client.call(
    'pr_review.deleteReviewComment',
    _coords({'pr_number': prNumber, 'comment_id': commentId}),
  );

  @override
  Future<void> addAssignees({
    required int prNumber,
    required List<String> logins,
  }) => _client.call(
    'pr_review.addAssignees',
    _coords({'pr_number': prNumber, 'logins': logins}),
  );

  @override
  Future<void> removeAssignees({
    required int prNumber,
    required List<String> logins,
  }) => _client.call(
    'pr_review.removeAssignees',
    _coords({'pr_number': prNumber, 'logins': logins}),
  );

  @override
  Future<List<PrLabel>> listLabels() async {
    final data = await _client.call('pr_review.listLabels', _coords());
    return ((data['labels'] as List?) ?? const [])
        .whereType<Map<Object?, Object?>>()
        .map((row) => PrLabelDto.fromJson(row.cast<String, dynamic>()))
        .map(
          (label) => PrLabel(
            name: label.name,
            color: label.color,
            description: label.description,
          ),
        )
        .toList();
  }

  @override
  Future<void> addLabels({
    required int prNumber,
    required List<String> names,
  }) => _client.call(
    'pr_review.addLabels',
    _coords({'pr_number': prNumber, 'names': names}),
  );

  @override
  Future<void> removeLabels({
    required int prNumber,
    required List<String> names,
  }) => _client.call(
    'pr_review.removeLabels',
    _coords({'pr_number': prNumber, 'names': names}),
  );

  @override
  Future<void> requestReviewers({
    required int prNumber,
    List<String> userLogins = const [],
    List<String> teamSlugs = const [],
  }) => _client.call(
    'pr_review.requestReviewers',
    _coords({
      'pr_number': prNumber,
      'user_logins': userLogins,
      'team_slugs': teamSlugs,
    }),
  );

  @override
  Future<void> removeRequestedReviewers({
    required int prNumber,
    List<String> userLogins = const [],
    List<String> teamSlugs = const [],
  }) => _client.call(
    'pr_review.removeRequestedReviewers',
    _coords({
      'pr_number': prNumber,
      'user_logins': userLogins,
      'team_slugs': teamSlugs,
    }),
  );

  // ---- Reference previews ----
  // Not part of [PrReviewRepository] — the `#`-reference chip providers call
  // these directly over the same client.

  /// Fetches the lightweight PR preview for [number] in this repo, or null.
  Future<PrPreviewDto?> prPreview(int number) async {
    final data = await _client.call(
      'pr_review.prPreview',
      _coords({'number': number}),
    );
    final preview = data['preview'];
    return preview is Map
        ? PrPreviewDto.fromJson(preview.cast<String, dynamic>())
        : null;
  }

  /// Fetches the lightweight commit preview for [sha] in this repo, or null.
  Future<CommitPreviewDto?> commitPreview(String sha) async {
    final data = await _client.call(
      'pr_review.commitPreview',
      _coords({'sha': sha}),
    );
    final preview = data['preview'];
    return preview is Map
        ? CommitPreviewDto.fromJson(preview.cast<String, dynamic>())
        : null;
  }

  List<PrFile> _filesFromData(Map<String, dynamic> data) =>
      ((data['files'] as List?) ?? const [])
          .whereType<Map<Object?, Object?>>()
          .map(
            (f) => _fileFromDto(PrFileDto.fromJson(f.cast<String, dynamic>())),
          )
          .toList();
}

// Enum name→value lookups, built ONCE.
//
// `EnumType.values.asNameMap()` ALLOCATES A NEW MAP on every call, and
// these run per field per row per emission — the delta path re-maps a whole
// table on every frame, so a single ticket change built four fresh maps per
// ticket in the workspace.
final Map<String, PrChecksStatus> _prChecksStatusByName = PrChecksStatus.values
    .asNameMap();
final Map<String, PrMergeableState> _prMergeableStateByName = PrMergeableState
    .values
    .asNameMap();
final Map<String, PrReviewSubmissionState> _prReviewSubmissionStateByName =
    PrReviewSubmissionState.values.asNameMap();
final Map<String, PrTimelineEventKind> _prTimelineEventKindByName =
    PrTimelineEventKind.values.asNameMap();
