import 'package:cc_connect_core/cc_connect_core.dart'
    show
        GitHubReviewCommentInput,
        GitHubReviewCommentOutcome,
        GitHubReviewCommentStatus,
        connectMaxReviewCommentBodyLength;
import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/ports/forge_credential_port.dart'
    show ForgeConnectionView;
import 'package:cc_domain/core/domain/repositories/user_repository.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/domain/value_objects/repo_grant_level.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_file.dart';
import 'package:cc_domain/features/pr_review/domain/ports/forge_pr_client.dart';
import 'package:cc_domain/features/pr_review/domain/ports/review_finding_status_port.dart';
import 'package:cc_domain/features/pr_review/domain/providers/forge_capabilities.dart';
import 'package:cc_domain/features/pr_review/domain/repositories/pr_review_repository.dart';
import 'package:cc_domain/features/pr_review/domain/services/mention_matcher.dart'
    show neutralizeMentions;
import 'package:cc_domain/features/pr_review/domain/usecases/build_github_review_use_case.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/pending_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/pr_review_cache_kinds.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_harness/cc_harness.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart'
    show kNeedsSignInCode, kRepoReplacedCode;

import 'package:cc_server_core/src/catalog/catalog_wire.dart';

/// Posts a batch of inline pull-request review comments through Connect when
/// the workspace routes GitHub through Connect, returning `null` otherwise.
typedef ConnectReviewCommentPoster =
    Future<List<GitHubReviewCommentOutcome>?> Function({
      required String workspaceId,
      required Repo repo,
      required String userId,
      required int prNumber,
      required String commitSha,
      required List<GitHubReviewCommentInput> comments,
    });

/// Builds the `pr_review.*` RepoOps (review CRUD, stacks, previews).
///
/// Every op carries `owner`/`repo` and resolves the repository via the
/// workspace-linked repo gate. The builder accepts the closures that the
/// catalog's `buildRemoteRpcCatalog` defines locally.
List<RepoOp> buildPrReviewOps({
  required Future<PrReviewRepository> Function(
    String workspaceId,
    String owner,
    String repo, {
    required String userId,
  })
  resolvePrReviewRepository,
  Future<({Repo repo, ForgePrClient client})?> Function(
    String workspaceId,
    String owner,
    String repo, {
    required String userId,
  })?
  resolveReviewBotClient,
  ConnectReviewCommentPoster? postConnectReviewComments,
  required ({String owner, String repo}) Function(Map<String, dynamic> args)
  requireRepoCoords,
  required Future<Map<String, dynamic>?> Function({
    required String workspaceId,
    required String kind,
    required String key,
    required Future<Map<String, dynamic>?> Function() fetch,
  })
  previewSwr,
  required Future<void> Function(
    String workspaceId,
    String spaceId,
    String userId,
  )
  assertSpaceOwned,
  required MessagingRepository messagingRepository,
  PrPreviewFetcher? fetchPrPreview,
  CommitPreviewFetcher? fetchCommitPreview,
  UserRepository? userRepository,
  ReviewFindingStatusPort? reviewFindingStatus,
  // The bound workspace's linked repos: which repository `owner`/`repo`
  // names, for the grant gate of an op that writes to it.
  required Future<List<Repo>> Function(String workspaceId) linkedRepos,
  // Whether a person holds their own forge sign-in. Null fails closed.
  required ForgeConnectionView? forgeConnections,
}) => [
  RepoOp(
    name: 'pr_review.getDraft',
    kind: RepoOpKind.read,
    requiredArgs: ['owner', 'repo', 'pr_number'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final draft = await repo.getDraft((ctx.args['pr_number'] as num).toInt());
      return {'draft': draft};
    },
  ),
  RepoOp(
    name: 'pr_review.upsertDraft',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'text'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.upsertDraft(
        (ctx.args['pr_number'] as num).toInt(),
        ctx.args['text'] as String,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.clearDraft',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.clearDraft((ctx.args['pr_number'] as num).toInt());
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.listAssignableUsers',
    kind: RepoOpKind.read,
    requiredArgs: ['owner', 'repo'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final users = await repo.listAssignableUsers();
      return {'users': users.map(prUserToWire).toList()};
    },
  ),
  RepoOp(
    name: 'pr_review.listRequestableReviewers',
    kind: RepoOpKind.read,
    requiredArgs: ['owner', 'repo'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final candidates = await repo.listRequestableReviewers();
      return {'candidates': candidates.map(prReviewerCandidateToWire).toList()};
    },
  ),
  RepoOp(
    name: 'pr_review.suggestedReviewers',
    kind: RepoOpKind.read,
    requiredArgs: ['owner', 'repo', 'pr_number'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final users = await repo.listSuggestedReviewers(
        (ctx.args['pr_number'] as num).toInt(),
      );
      return {'users': users.map(prUserToWire).toList()};
    },
  ),
  RepoOp(
    name: 'pr_review.getJobRunDetail',
    kind: RepoOpKind.read,
    requiredArgs: ['owner', 'repo', 'job_id'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final job = await repo.getJobRunDetail(
        (ctx.args['job_id'] as num).toInt(),
      );
      return {'job': ?(job == null ? null : jobRunDetailToWire(job))};
    },
  ),
  RepoOp(
    name: 'pr_review.getWorkflowGraph',
    kind: RepoOpKind.read,
    requiredArgs: ['owner', 'repo', 'run_id'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final graph = await repo.getWorkflowGraph(
        (ctx.args['run_id'] as num).toInt(),
      );
      return {'graph': ?(graph == null ? null : workflowGraphToWire(graph))};
    },
  ),
  // A person re-runs one failed CI job of a pull request, on their own
  // sign-in and never anyone else's. The dispatcher's grant gate asks for the
  // write grant (and forge read) on the repository the coordinates name; the
  // repository then checks the job is a re-runnable job of the PR's head.
  RepoOp(
    name: 'pr_review.rerunCheck',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'job_id'],
    repoAccess: RepoGrantLevel.write,
    repoAccessVia: (ctx) async => [
      for (final r in await _linkedByCoords(ctx, linkedRepos)) r.id,
    ],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final prNumber = ctx.args['pr_number'];
      final jobId = ctx.args['job_id'];
      if (prNumber is! num || jobId is! num) {
        throw const ValidationException(
          'Missing or invalid argument: pr_number/job_id',
        );
      }
      final workspaceId = ctx.workspaceId!;
      final linked = (await _linkedByCoords(ctx, linkedRepos)).first;
      if (!capabilitiesOf(linked.forge).ciRerun) {
        throw ForgeUnsupportedError(
          linked.forge,
          ForgeCapability.ciRerun.name,
        );
      }
      // The person's own sign-in or nothing: without it the request would go
      // out with no credential, so it is refused here, offering the sign-in.
      final connections = forgeConnections;
      if (connections == null) {
        throw const AuthException(
          'This server cannot confirm your sign-in, so checks cannot be '
          're-run.',
        );
      }
      final connection = await connections.connection(
        linked.forge,
        userId: ctx.userId,
        workspaceId: workspaceId,
      );
      if (!connection.isUsable) {
        throw NeedsSignInException(
          linked.forge.wire,
          'Sign in to ${linked.forge.displayName} to re-run checks.',
        );
      }
      final repo = await resolvePrReviewRepository(
        workspaceId,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.rerunCheck(prNumber: prNumber.toInt(), jobId: jobId.toInt());
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.resolveImageDiff',
    kind: RepoOpKind.read,
    requiredArgs: ['owner', 'repo', 'path', 'base_ref', 'head_ref', 'status'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final previous = ctx.args['previous_path'];
      final result = await repo.resolveImageDiff(
        path: ctx.args['path'] as String,
        previousPath: previous is String && previous.isNotEmpty
            ? previous
            : null,
        baseRef: ctx.args['base_ref'] as String,
        headRef: ctx.args['head_ref'] as String,
        status: PrFileStatusExtension.fromString(
          ctx.args['status'] as String? ?? 'modified',
        ),
      );
      return result.toJson();
    },
  ),
  RepoOp(
    name: 'pr_review.invalidatePullRequest',
    kind: RepoOpKind.mutate,
    // Cache-bust, not a state change — the next read refetches.
    audited: false,
    requiredArgs: ['owner', 'repo', 'pr_number'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.invalidatePullRequest((ctx.args['pr_number'] as num).toInt());
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.invalidateDiff',
    kind: RepoOpKind.mutate,
    // Cache-bust, not a state change — the next read refetches.
    audited: false,
    requiredArgs: ['owner', 'repo', 'pr_number'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.invalidateDiff((ctx.args['pr_number'] as num).toInt());
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.markFileAsViewed',
    kind: RepoOpKind.mutate,
    requiredArgs: [
      'owner',
      'repo',
      'pr_number',
      'external_id',
      'path',
      'viewed',
    ],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.markFileAsViewed(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        externalId: ctx.args['external_id'] as String,
        path: ctx.args['path'] as String,
        viewed: ctx.args['viewed'] as bool,
      );
      return {'ok': true};
    },
  ),
  // Posts agent-authored review findings as inline PR comments through the
  // workspace's bot/App identity bounded by `ctx.userId` (installation token
  // on own Apps and listed Connect installs, `connectBotOrPerson` fallback on
  // unlisted Connect installs, automation token on GitLab/Bitbucket), with
  // mentions neutralized.
  // Bodies read from stored `review_node` messages (not the client).
  //
  // Unanchored findings counted, never dropped. Anchors outside the diff
  // get their own bucket (GitHub 422; not retryable as `failed`).
  // Classified from GitHub's post verdict — no pre-fetch of the PR file list.
  RepoOp(
    name: 'pr_review.commentFindings',
    kind: RepoOpKind.mutate,
    actionClasses: const {ActionClass.prPublish},
    requiredArgs: [
      'workspace_id',
      'space_id',
      'owner',
      'repo',
      'pr_number',
      'commit_sha',
      'message_ids',
    ],
    handler: (ctx) async {
      final workspaceId = ctx.workspaceId!;
      final spaceId = ctx.args['space_id'] as String;
      await assertSpaceOwned(workspaceId, spaceId, ctx.userId);
      final c = requireRepoCoords(ctx.args);
      final prNumber = (ctx.args['pr_number'] as num).toInt();
      final commitSha = ctx.args['commit_sha'] as String;
      final wanted = <String>{
        for (final id in (ctx.args['message_ids'] as List? ?? const []))
          if (id is String && id.isNotEmpty) id,
      };
      if (wanted.isEmpty) {
        return {'posted': 0, 'skipped': 0, 'outOfDiff': 0, 'failed': 0};
      }

      // Resolve before reading findings so an unauthorized or unsigned-in
      // caller fails immediately with a typed error (e.g. `needs_sign_in`).
      final bot = resolveReviewBotClient == null
          ? null
          : await resolveReviewBotClient(
              workspaceId,
              c.owner,
              c.repo,
              userId: ctx.userId,
            );
      final fallbackRepo = bot == null
          ? await resolvePrReviewRepository(
              workspaceId,
              c.owner,
              c.repo,
              userId: ctx.userId,
            )
          : null;

      // Space-wide, NOT the standing conversation: each reviewer files its
      // findings into its own stream, so gathering from one conversation
      // matched none of the selected ids and reported "posted 0, skipped 0,
      // failed 0" — a silent no-op that looked like a successful post of
      // nothing. Same rule the GitHub publisher already follows.
      final messages = await messagingRepository.getSpaceMessages(
        workspaceId,
        spaceId,
      );

      var posted = 0;
      var skipped = 0;
      var outOfDiff = 0;
      final outOfDiffPaths = <String>{};
      final errors = <String>[];
      final anchored =
          <({String path, int line, int? startLine, String rawBody})>[];

      for (final m in messages) {
        if (m.messageType != MessageType.reviewNode || !wanted.contains(m.id)) {
          continue;
        }
        final payload = ReviewNodePayload.fromMetadata(m.metadata);
        final path = payload?.anchor.filePath;
        final line = payload?.anchor.lineNumber;
        if (payload == null ||
            payload.isDuplicate ||
            path == null ||
            line == null ||
            line <= 0 ||
            m.content.trim().isEmpty) {
          skipped++;
          continue;
        }
        final rawEnd = payload.anchor.lineEnd;
        final endLine = rawEnd != null && rawEnd > line ? rawEnd : line;
        final startLine = rawEnd != null && rawEnd > line ? line : null;
        anchored.add((
          path: path,
          line: endLine,
          startLine: startLine,
          rawBody: const BuildGitHubReviewUseCase().renderInlineComment(
            ReviewFindingDraft(
              payload: payload,
              content: m.content,
              messageId: m.id,
            ),
          ),
        ));
      }

      if (anchored.isNotEmpty &&
          bot != null &&
          bot.repo.forge == ForgeHost.github &&
          postConnectReviewComments != null) {
        final inputs = [
          for (final item in anchored)
            GitHubReviewCommentInput(
              path: item.path,
              line: item.line,
              startLine: item.startLine,
              startSide: item.startLine == null ? null : 'RIGHT',
              body: item.rawBody.length > connectMaxReviewCommentBodyLength
                  ? item.rawBody.substring(0, connectMaxReviewCommentBodyLength)
                  : item.rawBody,
            ),
        ];
        final connectOutcomes = await postConnectReviewComments(
          workspaceId: workspaceId,
          repo: bot.repo,
          userId: ctx.userId,
          prNumber: prNumber,
          commitSha: commitSha,
          comments: inputs,
        );
        if (connectOutcomes != null) {
          for (final outcome in connectOutcomes) {
            if (outcome.index < 0 || outcome.index >= anchored.length) {
              continue;
            }
            switch (outcome.status) {
              case GitHubReviewCommentStatus.posted:
                posted++;
              case GitHubReviewCommentStatus.outOfDiff:
                outOfDiff++;
                outOfDiffPaths.add(anchored[outcome.index].path);
              case GitHubReviewCommentStatus.failed:
                errors.add('GitHub rejected comment on ${anchored[outcome.index].path}');
            }
          }
          if (posted > 0) {
            final repo = await resolvePrReviewRepository(
              workspaceId,
              c.owner,
              c.repo,
              userId: ctx.userId,
            );
            await repo.invalidatePullRequest(prNumber);
          }
          return {
            'posted': posted,
            'skipped': skipped,
            'outOfDiff': outOfDiff,
            'failed': errors.length,
            if (outOfDiffPaths.isNotEmpty)
              'outOfDiffPaths': outOfDiffPaths.toList(),
            if (errors.isNotEmpty) 'errors': errors,
          };
        }
      }

      for (final item in anchored) {
        final body = neutralizeMentions(item.rawBody);
        try {
          if (bot != null) {
            await bot.client.postReviewComment(
              prNumber: prNumber,
              commitSha: commitSha,
              path: item.path,
              line: item.line,
              side: 'RIGHT',
              body: body,
              startLine: item.startLine,
            );
          } else {
            await fallbackRepo!.postReviewComment(
              prNumber: prNumber,
              commitSha: commitSha,
              path: item.path,
              line: item.line,
              side: 'RIGHT',
              body: body,
              startLine: item.startLine,
            );
          }
          posted++;
        } on NeedsSignInException {
          rethrow;
        } on NetworkException catch (e) {
          if (e.code == kNeedsSignInCode || e.code == kRepoReplacedCode) {
            rethrow;
          }
          if (isOutOfDiffAnchorRejection(e)) {
            outOfDiff++;
            outOfDiffPaths.add(item.path);
          } else {
            errors.add('$e');
          }
        } on Object catch (e) {
          if (isOutOfDiffAnchorRejection(e)) {
            outOfDiff++;
            outOfDiffPaths.add(item.path);
          } else {
            errors.add('$e');
          }
        }
      }
      if (bot != null && posted > 0) {
        final repo = await resolvePrReviewRepository(
          workspaceId,
          c.owner,
          c.repo,
          userId: ctx.userId,
        );
        await repo.invalidatePullRequest(prNumber);
      }
      return {
        'posted': posted,
        'skipped': skipped,
        'outOfDiff': outOfDiff,
        'failed': errors.length,
        if (outOfDiffPaths.isNotEmpty)
          'outOfDiffPaths': outOfDiffPaths.toList(),
        if (errors.isNotEmpty) 'errors': errors,
      };
    },
  ),
  RepoOp(
    name: 'pr_review.postReviewComment',
    kind: RepoOpKind.mutate,
    requiredArgs: [
      'owner',
      'repo',
      'pr_number',
      'commit_sha',
      'path',
      'line',
      'side',
      'body',
    ],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final result = await repo.postReviewComment(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        commitSha: ctx.args['commit_sha'] as String,
        path: ctx.args['path'] as String,
        line: (ctx.args['line'] as num).toInt(),
        side: ctx.args['side'] as String,
        body: ctx.args['body'] as String,
        startLine: (ctx.args['start_line'] as num?)?.toInt(),
        startSide: ctx.args['start_side'] as String?,
      );
      return {'result': result};
    },
  ),
  RepoOp(
    name: 'pr_review.postFileComment',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'commit_sha', 'path', 'body'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final result = await repo.postFileComment(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        commitSha: ctx.args['commit_sha'] as String,
        path: ctx.args['path'] as String,
        body: ctx.args['body'] as String,
      );
      return {'result': result};
    },
  ),
  RepoOp(
    name: 'pr_review.replyToReviewComment',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'parent_comment_id', 'body'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.replyToReviewComment(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        parentCommentId: (ctx.args['parent_comment_id'] as num).toInt(),
        body: ctx.args['body'] as String,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.uploadContent',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'path', 'base64_content', 'message'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final url = await repo.uploadContent(
        ctx.args['path'] as String,
        ctx.args['base64_content'] as String,
        ctx.args['message'] as String,
      );
      return {'url': url};
    },
  ),
  RepoOp(
    name: 'pr_review.toggleReviewCommentReaction',
    kind: RepoOpKind.mutate,
    requiredArgs: [
      'owner',
      'repo',
      'pr_number',
      'comment_id',
      'content',
      'add',
    ],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.toggleReviewCommentReaction(
        commentId: (ctx.args['comment_id'] as num).toInt(),
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        content: ctx.args['content'] as String,
        add: ctx.args['add'] as bool,
        currentUserLogin: ctx.args['current_user_login'] as String?,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.toggleIssueCommentReaction',
    kind: RepoOpKind.mutate,
    // Emoji reaction on a conversation comment — high-frequency and
    // low-stakes, noise in the audit trail.
    audited: false,
    requiredArgs: [
      'owner',
      'repo',
      'pr_number',
      'comment_id',
      'content',
      'add',
    ],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.toggleIssueCommentReaction(
        commentId: (ctx.args['comment_id'] as num).toInt(),
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        content: ctx.args['content'] as String,
        add: ctx.args['add'] as bool,
        currentUserLogin: ctx.args['current_user_login'] as String?,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.togglePullRequestReaction',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'content', 'add'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.togglePullRequestReaction(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        content: ctx.args['content'] as String,
        add: ctx.args['add'] as bool,
        currentUserLogin: ctx.args['current_user_login'] as String?,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.toggleReviewReaction',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'review_id', 'content', 'add'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.toggleReviewReaction(
        reviewId: (ctx.args['review_id'] as num).toInt(),
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        content: ctx.args['content'] as String,
        add: ctx.args['add'] as bool,
        currentUserLogin: ctx.args['current_user_login'] as String?,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.submitReview',
    kind: RepoOpKind.mutate,
    // Irreversible: publishes a review to GitHub (external side effect).
    undoClass: UndoClass.irreversible,
    requiredArgs: ['owner', 'repo', 'pr_number', 'event'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      // An approval passes the forge client's approval guard (who asked an
      // agent for this pull request, its author) before anything is sent.
      await repo.submitReview(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        event: ctx.args['event'] as String,
        body: ctx.args['body'] as String?,
        comments: [
          for (final c in (ctx.args['comments'] as List? ?? const []))
            if (c is Map)
              PendingReviewComment.fromJson(c.cast<String, dynamic>()),
        ],
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    // Moves ONE of our own review findings between statuses — fixed,
    // dismissed, or back to open. Distinct from
    // `pr_review.setReviewThreadResolved` next door, which resolves a thread
    // on GitHub; this is the state of a finding in our review.
    //
    // A dedicated op rather than a generic metadata write, for three
    // reasons: the status is validated against the enum instead of pasted in
    // as a string, the change is written through the typed payload so it
    // always parses back, and a dismissal records the suppression fact that
    // stops the same finding returning on the next pull request.
    name: 'pr_review.setFindingStatus',
    kind: RepoOpKind.mutate,
    // Reversible: reopening is a first-class move, so this belongs in the
    // undo journal rather than being a one-way door.
    undoClass: UndoClass.reversible,
    requiredArgs: ['workspace_id', 'space_id', 'node_message_id', 'status'],
    handler: (ctx) async {
      final workspaceId = ctx.workspaceId!;
      final spaceId = ctx.args['space_id'] as String;
      await assertSpaceOwned(workspaceId, spaceId, ctx.userId);

      final rawStatus = ctx.args['status'];
      final status = rawStatus is String
          ? ReviewNodeStatus.fromName(rawStatus)
          : null;
      if (status == null) {
        throw ValidationException(
          'Unknown finding status: $rawStatus. Expected one of '
          '${ReviewNodeStatus.values.map((s) => s.wireName).join(', ')}.',
        );
      }

      // Attributed to the person who pressed it, by name. A status change
      // signed "system" tells a later reader nothing about who decided.
      var actor = ctx.userId;
      if (userRepository != null) {
        actor =
            (await userRepository.getById(ctx.userId))?.displayName ??
            ctx.userId;
      }

      final rawReason = ctx.args['reason'];
      try {
        final change = await reviewFindingStatus!.setStatus(
          workspaceId: workspaceId,
          spaceId: spaceId,
          nodeMessageId: ctx.args['node_message_id'] as String,
          status: status,
          actorLabel: actor,
          automated: false,
          reason: rawReason is String ? rawReason : null,
        );
        return {
          'node_message_id': change.nodeMessageId,
          'status': change.status.wireName,
          'previous_status': change.previousStatus.wireName,
          'suppression_recorded': change.suppressionRecorded,
        };
      } on ReviewFindingNotFound catch (e) {
        throw NotFoundException(e.toString());
      }
    },
  ),
  RepoOp(
    name: 'pr_review.setReviewThreadResolved',
    kind: RepoOpKind.mutate,
    // Irreversible in the undo sense: it writes a conversation state to the
    // forge that other reviewers see. Reopening is a fresh call, not an undo.
    undoClass: UndoClass.irreversible,
    requiredArgs: ['owner', 'repo', 'pr_number', 'thread_id', 'resolved'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.setReviewThreadResolved(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        threadId: ctx.args['thread_id'] as String,
        resolved: ctx.args['resolved'] as bool,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.mergePullRequest',
    kind: RepoOpKind.mutate,
    // Irreversible: merging lands commits on GitHub — an external side effect
    // that no inverse op can undo. It gets preview/confirm (below) instead
    // and never enters the undo stack (PRD 19 §4/§5).
    undoClass: UndoClass.irreversible,
    requiredArgs: ['owner', 'repo', 'pr_number', 'merge_method'],
    preview: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final n = (ctx.args['pr_number'] as num?)?.toInt();
      final method = ctx.args['merge_method'] as String? ?? 'merge';
      return ActionPreview(
        summary: 'Merge ${c.owner}/${c.repo} #$n via $method',
        warnings: const [
          'Merging pushes commits to GitHub and cannot be undone from here.',
        ],
      );
    },
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final result = await repo.mergePullRequest(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        mergeMethod: ctx.args['merge_method'] as String,
        commitTitle: ctx.args['commit_title'] as String?,
        commitMessage: ctx.args['commit_message'] as String?,
      );
      // The wire keys the op has always returned.
      return {
        'result': {
          'merged': result.merged,
          'message': result.message,
          if (result.sha != null) 'sha': result.sha,
        },
      };
    },
  ),
  RepoOp(
    name: 'pr_review.closePullRequest',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.closePullRequest(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.setPullRequestDraft',
    kind: RepoOpKind.mutate,
    // Taking a draft out of draft notifies every requested reviewer on the
    // forge — the same outward-facing effect as publishing a review. The
    // reverse direction is declared with it because one op serves both and a
    // policy that forbids writing a PR's published state forbids both ways.
    actionClasses: const {ActionClass.prPublish},
    requiredArgs: ['owner', 'repo', 'pr_number', 'draft'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.setPullRequestDraft(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        draft: ctx.args['draft'] as bool,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.listStacks',
    kind: RepoOpKind.read,
    requiredArgs: ['owner', 'repo'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final stacks = await repo.listStacks(
        prNumber: (ctx.args['pr_number'] as num?)?.toInt(),
      );
      return {
        'stacks': [for (final s in stacks) prStackToWire(s)],
      };
    },
  ),
  RepoOp(
    name: 'pr_review.createStack',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pull_requests'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final prNumbers = [
        for (final n in (ctx.args['pull_requests'] as List?) ?? const [])
          (n as num).toInt(),
      ];
      if (prNumbers.length < 2) {
        throw const ValidationException(
          'A stack needs at least two pull requests',
        );
      }
      final stack = await repo.createStack(prNumbers: prNumbers);
      return {'stack': prStackToWire(stack)};
    },
  ),
  RepoOp(
    name: 'pr_review.addToStack',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'stack_number', 'pull_requests'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final prNumbers = [
        for (final n in (ctx.args['pull_requests'] as List?) ?? const [])
          (n as num).toInt(),
      ];
      if (prNumbers.isEmpty) {
        throw const ValidationException('pull_requests must not be empty');
      }
      final stack = await repo.addToStack(
        stackNumber: (ctx.args['stack_number'] as num).toInt(),
        prNumbers: prNumbers,
      );
      return {'stack': stack == null ? null : prStackToWire(stack)};
    },
  ),
  RepoOp(
    name: 'pr_review.unstack',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'stack_number'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final stack = await repo.unstack(
        stackNumber: (ctx.args['stack_number'] as num).toInt(),
      );
      // Null stack = every entry was removed and the stack dissolved (GitHub
      // answered 204).
      return {'stack': stack == null ? null : prStackToWire(stack)};
    },
  ),
  RepoOp(
    name: 'pr_review.updatePullRequest',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.updatePullRequest(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        title: ctx.args['title'] as String?,
        body: ctx.args['body'] as String?,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.postIssueComment',
    kind: RepoOpKind.mutate,
    // Irreversible: publishes a top-level comment to the forge (external side
    // effect).
    undoClass: UndoClass.irreversible,
    requiredArgs: ['owner', 'repo', 'pr_number', 'body'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final body = ctx.args['body'] as String;
      if (body.trim().isEmpty) {
        throw const ValidationException('Comment body cannot be empty.');
      }
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.postIssueComment(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        body: body,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.updateIssueComment',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'comment_id', 'body'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.updateIssueComment(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        commentId: (ctx.args['comment_id'] as num).toInt(),
        body: ctx.args['body'] as String,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.deleteIssueComment',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'comment_id'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.deleteIssueComment(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        commentId: (ctx.args['comment_id'] as num).toInt(),
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.updateReviewComment',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'comment_id', 'body'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.updateReviewComment(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        commentId: (ctx.args['comment_id'] as num).toInt(),
        body: ctx.args['body'] as String,
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.deleteReviewComment',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'comment_id'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.deleteReviewComment(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        commentId: (ctx.args['comment_id'] as num).toInt(),
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.addAssignees',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'logins'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.addAssignees(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        logins: ((ctx.args['logins'] as List?) ?? const [])
            .map((e) => e.toString())
            .toList(),
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.removeAssignees',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'logins'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.removeAssignees(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        logins: ((ctx.args['logins'] as List?) ?? const [])
            .map((e) => e.toString())
            .toList(),
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.listLabels',
    kind: RepoOpKind.read,
    requiredArgs: ['owner', 'repo'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      final labels = await repo.listLabels();
      return {'labels': labels.map(prLabelToWire).toList()};
    },
  ),
  RepoOp(
    name: 'pr_review.addLabels',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'names'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.addLabels(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        names: ((ctx.args['names'] as List?) ?? const [])
            .map((e) => e.toString())
            .toList(),
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.removeLabels',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number', 'names'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.removeLabels(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        names: ((ctx.args['names'] as List?) ?? const [])
            .map((e) => e.toString())
            .toList(),
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.requestReviewers',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.requestReviewers(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        userLogins: ((ctx.args['user_logins'] as List?) ?? const [])
            .map((e) => e.toString())
            .toList(),
        teamSlugs: ((ctx.args['team_slugs'] as List?) ?? const [])
            .map((e) => e.toString())
            .toList(),
      );
      return {'ok': true};
    },
  ),
  RepoOp(
    name: 'pr_review.removeRequestedReviewers',
    kind: RepoOpKind.mutate,
    requiredArgs: ['owner', 'repo', 'pr_number'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      final repo = await resolvePrReviewRepository(
        ctx.workspaceId!,
        c.owner,
        c.repo,
        userId: ctx.userId,
      );
      await repo.removeRequestedReviewers(
        prNumber: (ctx.args['pr_number'] as num).toInt(),
        userLogins: ((ctx.args['user_logins'] as List?) ?? const [])
            .map((e) => e.toString())
            .toList(),
        teamSlugs: ((ctx.args['team_slugs'] as List?) ?? const [])
            .map((e) => e.toString())
            .toList(),
      );
      return {'ok': true};
    },
  ),
  // Fetched as the CALLER. The no-caller client is the GitHub App, and
  // GitHub answers 404 (not 403) for a private repo that installation
  // cannot see — the chip then falls back to a plain link even though the
  // person reading the markdown can open the PR. The SWR row is keyed by
  // the caller too: a title resolved with one member's credential must not
  // be served to another member whose token cannot see the repo.
  // `null` means the ref can't be resolved (the chip falls back to a link).
  RepoOp(
    name: 'pr_review.prPreview',
    kind: RepoOpKind.read,
    requiredArgs: ['owner', 'repo', 'number'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      if (fetchPrPreview == null) {
        return {'preview': null};
      }
      final number = (ctx.args['number'] as num).toInt();
      final preview = await previewSwr(
        workspaceId: ctx.workspaceId!,
        kind: PrReviewCacheKinds.prPreview,
        key: '${ctx.userId}|${c.owner}/${c.repo}#$number',
        fetch: () => fetchPrPreview(
          c.owner,
          c.repo,
          number,
          actingUserId: ctx.userId,
          workspaceId: ctx.workspaceId,
        ),
      );
      return {'preview': preview};
    },
  ),
  RepoOp(
    name: 'pr_review.commitPreview',
    kind: RepoOpKind.read,
    requiredArgs: ['owner', 'repo', 'sha'],
    handler: (ctx) async {
      final c = requireRepoCoords(ctx.args);
      if (fetchCommitPreview == null) {
        return {'preview': null};
      }
      final sha = ctx.args['sha'] as String;
      final preview = await previewSwr(
        workspaceId: ctx.workspaceId!,
        kind: PrReviewCacheKinds.commitPreview,
        key: '${ctx.userId}|${c.owner}/${c.repo}@$sha',
        fetch: () => fetchCommitPreview(
          c.owner,
          c.repo,
          sha,
          actingUserId: ctx.userId,
          workspaceId: ctx.workspaceId,
        ),
      );
      return {'preview': preview};
    },
  ),
];

/// The forge repos among the bound workspace's [linkedRepos] that `owner` /
/// `repo` name (case-insensitively). Refuses a coordinate linked to no
/// repository of the workspace. Read-only: it also answers the dispatcher's
/// grant gate (`RepoOp.repoAccessVia`), which asks for the grant on each.
Future<List<Repo>> _linkedByCoords(
  RepoOpContext ctx,
  Future<List<Repo>> Function(String workspaceId) linkedRepos,
) async {
  final owner = ctx.args['owner'];
  final name = ctx.args['repo'];
  if (owner is! String || owner.isEmpty || name is! String || name.isEmpty) {
    throw const NotFoundException('Missing or invalid argument: owner/repo');
  }
  final matches = [
    for (final r in await linkedRepos(ctx.workspaceId!))
      if (r.hasForgeRemote &&
          r.remoteOwner.toLowerCase() == owner.toLowerCase() &&
          r.remoteName.toLowerCase() == name.toLowerCase())
        r,
  ];
  if (matches.isEmpty) {
    throw const WorkspaceMismatchException(
      'Repository is not linked to this workspace',
    );
  }
  return matches;
}
