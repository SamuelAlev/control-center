import 'dart:async';
import 'dart:io';

import 'package:cc_domain/core/domain/entities/isolated_repo.dart';
import 'package:cc_domain/core/domain/entities/repo.dart';
import 'package:cc_domain/core/domain/ports/repo_isolation_port.dart';
import 'package:cc_domain/core/domain/ports/repo_workspace_provisioner_port.dart';
import 'package:cc_domain/core/domain/ports/space_provisioning_log_port.dart';
import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/repositories/isolated_repo_repository.dart';
import 'package:cc_domain/core/domain/repositories/workspace_repository.dart';
import 'package:cc_domain/core/domain/services/slugify.dart';
import 'package:cc_domain/core/domain/value_objects/forge_host.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/environments/domain/ports/worktree_task_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/space_stack_repository.dart';
import 'package:cc_domain/features/settings/domain/services/branch_template_resolver.dart';
import 'package:cc_harness/cancellation.dart';
import 'package:cc_infra/src/git/working_tree_capture.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/repos/space_provisioning_log.dart';
import 'package:cc_infra/src/repos/worktree_release.dart';
import 'package:path/path.dart' as p;
import 'package:uuid/uuid.dart';

/// What a space is supposed to have checked out: which of the workspace's repos
/// and, for a PR-review space, at which ref.
///
/// A space-level fact, not a call-level one — which is the point. It is
/// resolved from the space itself so that every provisioning entry point
/// (creation, a later agent dispatch, a retry) reaches the same answer.
class SpaceCheckoutScope {
  /// Creates a [SpaceCheckoutScope].
  const SpaceCheckoutScope({
    this.repoIds,
    this.prHeadRef,
    this.prHeadRepoFullName,
    this.prBranch,
    this.repoBranches = const {},
  });

  /// The repo ids the space checks out. Null means "no recorded selection" —
  /// every linked repo. An EMPTY set means the space deliberately checks out
  /// nothing, and is NOT the same as null.
  final Set<String>? repoIds;

  /// The ref the PR repo is pinned to (e.g. `refs/pull/42/head`), when this is
  /// a PR-review space.
  final String? prHeadRef;

  /// `owner/repo` of the repo under review, when this is a PR-review space.
  final String? prHeadRepoFullName;

  /// The local branch the PR head is checked out on (e.g. `pr/42`).
  final String? prBranch;

  /// The BASE branch each repo's worktree is cut from, keyed by repo id. A repo
  /// absent from the map takes its own default branch (`origin/HEAD`).
  ///
  /// Distinct from [prBranch], which is the branch a PR head is checked out ON.
  /// This one only moves the starting point: the worktree still gets its own
  /// `space/<space>` branch, so nothing an agent commits lands on the base.
  final Map<String, String> repoBranches;
}

/// The directory a space checks [repo] out under (`<spaceRoot>/repos/<name>`):
/// the slug of its forge name, else of its display name, else its id. The
/// skill catalogs map these names back to repository ids.
String repoWorktreeDirName(Repo repo) {
  final display = repo.remoteName.isNotEmpty ? repo.remoteName : repo.name;
  final slug = slugify(display);
  return slug.isEmpty ? repo.id : slug;
}

/// Concrete [RepoWorkspaceProvisionerPort]: sets up the per-SPACE root
/// (shared `repos/` + an overlay cwd per conversation and run role) and
/// provisions/destroys isolated
/// CoW worktrees via [RepoIsolationPort], persisting them in [IsolatedRepoRepository].
///
/// Idempotent: re-dispatching into the same space reuses existing worktrees and
/// the conversation's overlay, and every conversation in that space works in the one
/// checkout. Best-effort: a failure to provision one repo is logged and does not
/// block dispatch (the agent still gets a working directory).
class RepoWorkspaceProvisioner implements RepoWorkspaceProvisionerPort {
  /// Creates a [RepoWorkspaceProvisioner].
  RepoWorkspaceProvisioner({
    required this._filesystem,
    required this._isolation,
    required this._registry,
    required this._workspaces,
    required this._githubToken,
    required this._branchTemplate,
    this._spaceExists,
    this._spaceCheckoutScope,
    this._worktreeTasks,
    SpaceStackRepository? stacks,
    this._provisioningLog,
  }) : _releaser = WorktreeReleaser(
         isolation: _isolation,
         registry: _registry,
         worktreeTasks: _worktreeTasks,
         stacks: stacks,
       );

  final WorkspaceFilesystemPort _filesystem;
  final RepoIsolationPort _isolation;
  final IsolatedRepoRepository _registry;
  final WorkspaceRepository _workspaces;

  /// A one-repository read token for [Repo] in a workspace, or null.
  final Future<String?> Function(String workspaceId, Repo repo) _githubToken;

  /// Runs `provision` tasks after a fresh worktree is materialized and
  /// `archive` tasks before one is destroyed, and tears a space's environment
  /// down first. Optional so hosts without environments (and tests) provision
  /// exactly as before.
  final WorktreeTaskPort? _worktreeTasks;

  /// Every worktree this provisioner gives up goes through it: environment
  /// teardown, `archive` tasks, the copy, its stack rows and its row. It
  /// carries the stack repository whose branches go with a Windows
  /// `git worktree` copy.
  final WorktreeReleaser _releaser;

  /// Where a materializing worktree narrates itself. Written here rather than
  /// by a caller because a space has two provisioning paths, the background
  /// run and the one a dispatch makes inline, and they share this output.
  final SpaceProvisioningLogPort? _provisioningLog;

  /// Resolves the branch-name template for a workspace.
  ///
  /// Workspace-scoped and asynchronous because the template is workspace
  /// POLICY — everyone working in a workspace must produce the same branch
  /// shape — so it is read from that workspace's settings store rather than
  /// from a device-local preference. It used to be a synchronous no-arg
  /// callback that the server wired to the built-in default, which meant the
  /// setting in the UI had never had any effect at all.
  final Future<String> Function(String workspaceId) _branchTemplate;

  /// Resolves what a space is SUPPOSED to check out, when the caller did not
  /// say. Null callback (or a null result) keeps the historical behaviour: every
  /// linked repo, on its default branch.
  ///
  /// This closes the gap between "the space was provisioned correctly" and
  /// "every later dispatch into it re-provisions from scratch". Only
  /// `SpaceProvisioningService` ever passed a scope; `AgentDispatchService`
  /// calls this same method with none on EVERY dispatch, so a PR review space
  /// scoped to one repo grew a full clone of every other workspace repo the
  /// moment an agent was sent into it — once per agent. The space, not the call
  /// site, is the authority on its own checkout.
  final Future<SpaceCheckoutScope?> Function(
    String workspaceId,
    String spaceId,
  )?
  _spaceCheckoutScope;

  /// Whether a space still exists — the sweep's second staleness signal
  /// alongside "the directory vanished". Optional so a host that cannot answer
  /// it (or a test) simply keeps the directory-only behaviour.
  final Future<bool> Function(String workspaceId, String spaceId)? _spaceExists;

  final _uuid = const Uuid();

  /// Live cancellation sources, one per space with provisioning in flight,
  /// refcounted by how many runs share it.
  ///
  /// Keyed by space rather than held by the caller because a single space can
  /// be provisioning on two paths at once (the background provisioner off
  /// `SpaceCreated` and the inline call a dispatch makes to resolve its cwd),
  /// and stopping the work has to stop both — otherwise the clone the operator
  /// cancelled quietly finishes on the other path.
  final Map<String, _SpaceCancellation> _cancelSources = {};

  /// Per-`(workspace, space, repo)` lock serializing [_ensureRepo].
  ///
  /// Provisioning races (background + dispatch, fan-out) both read empty and
  /// create the same worktree; the loser hits `already_exists` then cleans up
  /// the winner's directory. Per-repo key so different repos stay parallel.
  final Map<String, Future<void>> _repoLocks = {};

  /// Spaces whose last provisioning run was cancelled. Read by
  /// [isSpaceProvisioningCancelled] so a caller can report "stopped" rather
  /// than "failed", and consulted at the top of [ensureSpaceWorkspace] so a
  /// call that starts moments after the stop (a dispatch already past its own
  /// check) is refused instead of re-starting the clone.
  final Set<String> _cancelled = {};

  static String _key(String workspaceId, String spaceId) =>
      '$workspaceId/$spaceId';

  @override
  void cancelSpaceProvisioning(String workspaceId, String spaceId) {
    final key = _key(workspaceId, spaceId);
    _cancelled.add(key);
    _cancelSources[key]?.source.cancel('space provisioning cancelled');
  }

  @override
  void clearSpaceProvisioningCancellation(String workspaceId, String spaceId) {
    _cancelled.remove(_key(workspaceId, spaceId));
  }

  @override
  bool isSpaceProvisioningCancelled(String workspaceId, String spaceId) =>
      _cancelled.contains(_key(workspaceId, spaceId));

  @override
  Future<SpaceWorkspace> ensureSpaceWorkspace(
    SpaceWorkspaceRequest request,
  ) async {
    final SpaceWorkspaceRequest(
      :workspaceId,
      :spaceId,
      :conversationId,
      :runRole,
      :ticketId,
      :ticketKey,
      :ticketTitle,
      :branchType,
      :prHeadRef,
      :prHeadRepoFullName,
      :prBranch,
      :repoAllowlist,
      :onRepoProvision,
      :onRepoProvisionTasks,
      :cancel,
    ) = request;
    final key = _key(workspaceId, spaceId);
    // A stop stands until someone deliberately re-provisions (the banner's
    // Retry, which goes through `SpaceProvisioningService.provision` and clears
    // the mark). Without this, the dispatch path that was already mid-flight
    // when the operator pressed stop would simply start the clone again.
    if (_cancelled.contains(key)) {
      return const SpaceWorkspaceUnavailable(
        SpaceWorkspaceUnavailableReason.cancelled,
      );
    }
    // One source per space; concurrent callers share it, so cancelling once
    // interrupts every in-flight run for that space.
    //
    // A source that is already cancelled belongs to the stop that was cleared
    // to get here: the run it interrupted can still be inside a step that does
    // not observe the token (the CoW copy), keeping the source registered.
    // Sharing it would refuse this run before it started, so every Retry
    // pressed during that window failed in a second with no worktree.
    var shared = _cancelSources[key];
    if (shared == null || shared.source.isCancelled) {
      shared = _cancelSources[key] = _SpaceCancellation();
    }
    shared.runs += 1;
    final cancelToken = cancel == null
        ? shared.source.token
        : CancellationToken.any([shared.source.token, cancel]);
    try {
      // The caller's scope wins when it named one; otherwise ask the SPACE what
      // it checks out. Only falling back to "every linked repo" when the space
      // itself has no opinion keeps a scoped space scoped no matter which entry
      // point provisions it.
      final scope = repoAllowlist == null
          ? await _resolveSpaceScope(workspaceId, spaceId)
          : null;
      final effectiveAllowlist = repoAllowlist ?? scope?.repoIds;
      final effectiveHeadRef = prHeadRef ?? scope?.prHeadRef;
      final effectiveHeadRepo = prHeadRepoFullName ?? scope?.prHeadRepoFullName;
      final effectiveBranch = prBranch ?? scope?.prBranch;
      final repoBranches = scope?.repoBranches ?? const <String, String>{};

      final allRepos = await _workspaces
          .watchReposForWorkspace(workspaceId)
          .first;
      // A PR space (or a space created with an explicit selection) provisions
      // only the allow-listed repos; null → every linked repo.
      final repos = effectiveAllowlist == null
          ? allRepos
          : allRepos.where((r) => effectiveAllowlist.contains(r.id)).toList();
      if (repos.isEmpty) {
        return const SpaceWorkspaceUnavailable(
          SpaceWorkspaceUnavailableReason.noRepos,
        );
      }
      cancelToken.throwIfCancelled();

      final spaceRoot = await _filesystem.ensureSpaceDir(workspaceId, spaceId);

      final reposDir = Directory(p.join(spaceRoot, 'repos'));
      await reposDir.create(recursive: true);

      for (final repo in repos) {
        // Checked per repo, not just per run: a cancel that lands during the
        // first clone must not be answered by starting the second.
        cancelToken.throwIfCancelled();
        // A PR-review space pins ONE repo to the PR head ref; others
        // provision on their default base branch.
        final isPrRepo =
            effectiveHeadRef != null &&
            effectiveHeadRepo != null &&
            '${repo.remoteOwner}/${repo.remoteName}' == effectiveHeadRepo;
        try {
          await _ensureRepo(
            workspaceId: workspaceId,
            spaceId: spaceId,
            ticketId: ticketId,
            repo: repo,
            reposDir: reposDir.path,
            token: await _safeToken(workspaceId, repo),
            ticketKey: ticketKey,
            ticketTitle: ticketTitle,
            branchType: branchType,
            headRef: isPrRepo ? effectiveHeadRef : null,
            prBranch: isPrRepo ? effectiveBranch : null,
            // Only for a repo that is NOT the PR's: a PR worktree is pinned to
            // the head ref, and a base would be read as a second answer to the
            // same question.
            baseRef: isPrRepo ? null : repoBranches[repo.id],
            onRepoProvision: onRepoProvision,
            onRepoProvisionTasks: onRepoProvisionTasks,
            cancel: cancelToken,
          );
        } on CancelledException {
          // Not a per-repo failure to log and move past: the whole run is over.
          rethrow;
        } catch (e, st) {
          CcInfraLog.error('provision failed for repo ${repo.id}: $e', e, st);
          // The first line only: what follows is output already in this log.
          _provisioningLog?.write(
            workspaceId,
            spaceId,
            'Could not prepare ${_displayName(repo)}: '
            '${'$e'.split('\n').first}',
          );
        }
      }

      // Build the run's overlay cwd (its `repos` symlink) and return it.
      // Every conversation, and the checker of one, gets its own overlay;
      // all of them share `repos/`.
      return SpaceWorkspaceReady(
        await _ensureAgentOverlay(
          spaceRoot: spaceRoot,
          overlayName: conversationOverlayDirName(
            conversationId,
            role: runRole ?? RunRole.agent,
          ),
        ),
      );
    } on CancelledException {
      // Expected, not a fault: the operator (or a stopped run) interrupted it.
      CcInfraLog.info('space provisioning for $spaceId was cancelled');
      return const SpaceWorkspaceUnavailable(
        SpaceWorkspaceUnavailableReason.cancelled,
      );
    } catch (e, st) {
      CcInfraLog.error('ensureSpaceWorkspace failed: $e', e, st);
      _provisioningLog?.write(workspaceId, spaceId, 'Preparation failed: $e');
      return SpaceWorkspaceUnavailable(
        SpaceWorkspaceUnavailableReason.failed,
        '$e'.split('\n').first,
      );
    } finally {
      // Drop the shared source once the last run using it is done, so a space
      // provisioned again later starts from a fresh, un-cancelled token. Only
      // while it is still the registered one: a stopped run finishing late
      // must not unregister the source a newer run replaced it with.
      if (--shared.runs <= 0 && identical(_cancelSources[key], shared)) {
        _cancelSources.remove(key);
      }
    }
  }

  /// Creates (or reuses) the overlay directory
  /// `<spaceRoot>/agents/<overlayName>/` and returns its path as the cwd, with
  /// one symlink: `repos → ../../repos` (the space's shared worktrees,
  /// resolved via the shared rw sandbox mount). The run's skills are linked
  /// into its `.agents/skills` by the dispatch.
  ///
  /// The overlay's `AGENTS.md` is removed (the run's projection writes a
  /// fresh one), and so is a `.agents` symlink, which would point at a
  /// folder other spaces share: the run's skill links land in this overlay
  /// alone.
  Future<String> _ensureAgentOverlay({
    required String spaceRoot,
    required String overlayName,
  }) async {
    final overlayDir = Directory(
      p.join(spaceRoot, kAgentOverlaysDirName, overlayName),
    );
    if (!overlayDir.existsSync()) {
      await overlayDir.create(recursive: true);
    }

    // Shared repos live at <spaceRoot>/repos; the cwd is nested two levels
    // under it (<spaceRoot>/agents/<overlay>), so the link is `../../repos`.
    // Joined with the platform separator: Windows does not follow a relative
    // link whose target is spelled with `/`.
    await _ensureSymlink(
      p.join(overlayDir.path, 'repos'),
      p.join('..', '..', 'repos'),
    );

    // The overlay's `AGENTS.md` is composed for each run (the repository
    // skill projector writes it); what an earlier run of this overlay left
    // must not reach this one, a review least of all. Only runs of this
    // conversation and role work here, one at a time (the path lock).
    final agentsMd = p.join(overlayDir.path, 'AGENTS.md');
    if (FileSystemEntity.isLinkSync(agentsMd)) {
      await Link(agentsMd).delete();
    } else if (File(agentsMd).existsSync()) {
      await File(agentsMd).delete();
    }
    final dotAgents = p.join(overlayDir.path, '.agents');
    if (FileSystemEntity.isLinkSync(dotAgents)) {
      await Link(dotAgents).delete();
    }

    return overlayDir.path;
  }

  /// Serializes [_ensureRepo] for `(workspaceId, spaceId, repoId)`. See
  /// [_repoLocks].
  Future<void> _ensureRepo({
    required String workspaceId,
    required String spaceId,
    required String? ticketId,
    required Repo repo,
    required String reposDir,
    required String? token,
    required String? ticketKey,
    required String? ticketTitle,
    required String branchType,
    String? headRef,
    String? prBranch,
    String? baseRef,
    void Function(String repoName, {required bool prHead})? onRepoProvision,
    void Function(String repoName)? onRepoProvisionTasks,
    CancellationToken? cancel,
  }) async {
    final lockKey = '$workspaceId/$spaceId/${repo.id}';
    final prev = _repoLocks[lockKey] ?? Future<void>.value();
    final gate = Completer<void>();
    _repoLocks[lockKey] = gate.future;
    try {
      // A failed holder must not fail its successors: the chain is a mutex, not
      // a dependency. Each waiter re-checks the registry for itself.
      await prev.catchError((Object _) {});
      // Re-checked after the wait, for the same reason the caller's loop checks
      // per repo: a stop that lands while we are queued behind another run must
      // not be answered by starting this copy. The reuse check inside covers
      // the other outcome — the run we waited on having provisioned it.
      cancel?.throwIfCancelled();
      await _ensureRepoLocked(
        workspaceId: workspaceId,
        spaceId: spaceId,
        ticketId: ticketId,
        repo: repo,
        reposDir: reposDir,
        token: token,
        ticketKey: ticketKey,
        ticketTitle: ticketTitle,
        branchType: branchType,
        headRef: headRef,
        prBranch: prBranch,
        baseRef: baseRef,
        onRepoProvision: onRepoProvision,
        onRepoProvisionTasks: onRepoProvisionTasks,
        cancel: cancel,
      );
    } finally {
      gate.complete();
      if (_repoLocks[lockKey] == gate.future) {
        unawaited(_repoLocks.remove(lockKey));
      }
    }
  }

  Future<void> _ensureRepoLocked({
    required String workspaceId,
    required String spaceId,
    required String? ticketId,
    required Repo repo,
    required String reposDir,
    required String? token,
    required String? ticketKey,
    required String? ticketTitle,
    required String branchType,
    String? headRef,
    String? prBranch,
    String? baseRef,
    void Function(String repoName, {required bool prHead})? onRepoProvision,
    void Function(String repoName)? onRepoProvisionTasks,
    CancellationToken? cancel,
  }) async {
    final existing = await _registry.forUnitRepo(workspaceId, spaceId, repo.id);
    if (existing != null) {
      // Reusable only when the worktree is still there AND still under THIS
      // space's `repos/`: a row naming a directory anywhere else would report
      // "reuse" forever while the agent's overlay symlinks into an empty
      // `spaces/<id>/repos`.
      final stillHere = Directory(existing.path).existsSync();
      if (stillHere && p.isWithin(reposDir, existing.path)) {
        return; // reuse
      }
      // Row points at a vanished — or displaced — worktree. Tear down the
      // stale state and re-create it in the right place. The space lives on,
      // and so does its environment.
      await _releaser.release(
        [existing],
        mode: WorktreeReleaseMode.releaseRowsOnly,
        strict: true,
      );
    }
    // Past the reuse check — a worktree is actually being materialized.
    final repoName = _displayName(repo);
    onRepoProvision?.call(repoName, prHead: headRef != null);

    final branch = (headRef != null && (prBranch?.isNotEmpty ?? false))
        ? prBranch!
        : (ticketKey != null && ticketKey.isNotEmpty) ||
              (ticketTitle != null && ticketTitle.isNotEmpty)
        ? BranchTemplateResolver(
            await _branchTemplate(workspaceId),
          ).resolve(type: branchType, ticketKey: ticketKey, title: ticketTitle)
        : spaceScratchBranch(spaceId);

    final name = repoWorktreeDirName(repo);

    final fetchUrl = repo.hasForgeRemote && repo.forge == ForgeHost.github
        ? 'https://${repo.forge.gitHost}/${repo.remoteOwner}/${repo.remoteName}.git'
        : null;

    // Past the reuse check, so ANY directory sitting at the destination is an
    // orphan: a copy whose registry row is gone (a deleted space, a reaped
    // conversation) or one a killed provision left behind. Neither backend can
    // build over it — rift refuses with `already_exists` and `git worktree add`
    // with `fatal: '<path>' already exists` — so leaving it there does not
    // degrade the attempt, it guarantees the attempt fails. It used to be
    // reaped only AFTER that doomed attempt had already flipped the whole
    // space to `failed`; reaping it here is the same teardown, one attempt
    // earlier, so the first press works instead of the second.
    await _releaser.reapUnregistered(
      destPath: p.join(reposDir, name),
      sourcePath: repo.path,
      branch: branch,
    );

    void say(String line) =>
        _provisioningLog?.write(workspaceId, spaceId, line);
    say('Preparing $repoName on $branch');
    final elapsed = Stopwatch()..start();

    final RepoIsolationResult result;
    try {
      result = await _isolation.provision(
        sourcePath: repo.path,
        destParentDir: reposDir,
        name: name,
        branch: branch,
        // Where the worktree's own branch is cut from. Empty is the port's
        // "detect the default branch" default, so an unpinned repo behaves
        // exactly as before.
        baseRef: baseRef ?? '',
        fetchUrl: fetchUrl,
        fetchToken: fetchUrl == null ? null : token,
        // PR-review space: fetch + check out the PR head ref (e.g.
        // refs/pull/42/head) so the worktree is the PR's proposed tree.
        headRef: headRef,
        // Scrub the PR worktree to exactly the PR head — the CoW copy inherits the
        // source checkout's untracked/ignored cruft (`.bak`, private config) and
        // a plain checkout leaves it behind, polluting the review's source-control
        // view. Agent/ticket worktrees stay non-pristine (their scratch survives).
        pristine: headRef != null,
        cancel: cancel,
        onOutput: _provisioningLog == null ? null : say,
      );
    } on Object {
      // An interrupted (or failed) provision can leave a half-materialized copy
      // on disk with no registry row pointing at it — and the next attempt then
      // asks the backend to create a worktree at a path that already exists,
      // which fails forever. Reap it before letting the error out.
      await _releaser.reapUnregistered(
        destPath: p.join(reposDir, name),
        sourcePath: repo.path,
        branch: branch,
      );
      rethrow;
    }

    say('$repoName checked out in ${provisioningElapsed(elapsed.elapsed)}');

    final entry = IsolatedRepo(
      id: _uuid.v4(),
      workspaceId: workspaceId,
      spaceId: spaceId,
      repoId: repo.id,
      path: result.path,
      branch: branch,
      backend: result.backend,
      sourcePath: repo.path,
      ticketId: ticketId,
      createdAt: DateTime.now(),
    );
    await _registry.upsert(entry);

    // The worktree is registered — now the repo's `provision` tasks (if any)
    // make it usable (install deps, generate files). Runs only on a
    // FRESH provision: the reuse path returned above, so a re-dispatch never
    // re-pays an install. A failure tears the unit back down and rethrows so
    // the space's post-hoc verification reports `failed`, exactly like a
    // failed clone would.
    final tasks = _worktreeTasks;
    if (tasks != null) {
      try {
        if (!await tasks.hasProvisionTasks(workspaceId, repo.id)) {
          return;
        }
      } on Object catch (e) {
        // A lookup failure must not read as "no tasks" and skip them silently,
        // nor as a provisioning failure — log and let the run itself decide.
        CcInfraLog.warning(
          'provision task lookup failed for repo ${repo.id}: $e',
        );
      }
      cancel?.throwIfCancelled();
      onRepoProvisionTasks?.call(repoName);
      say('Running provision tasks for $repoName');
      final taskElapsed = Stopwatch()..start();
      try {
        await tasks.runProvision(
          WorktreeTaskContext(
            workspaceId: workspaceId,
            spaceId: spaceId,
            repoId: repo.id,
            worktreePath: result.path,
            sourcePath: repo.path,
          ),
          onOutput: _provisioningLog == null ? null : say,
        );
        say(
          'Provision tasks for $repoName finished in '
          '${provisioningElapsed(taskElapsed.elapsed)}',
        );
      } on Object catch (e, st) {
        CcInfraLog.error(
          'provision task failed for repo ${repo.id}: $e',
          e,
          st,
        );
        // A rollback is a release like any other: `archive` tasks clean up
        // whatever the provision tasks got as far as making.
        await _releaser.release([
          entry,
        ], mode: WorktreeReleaseMode.releaseRowsOnly);
        rethrow;
      }
    }
  }

  /// The name a repo goes by in progress reports.
  static String _displayName(Repo repo) =>
      repo.remoteName.isNotEmpty ? repo.remoteName : repo.name;

  @override
  Future<void> releaseSpace({
    required String workspaceId,
    required String spaceId,
  }) async {
    // The space itself goes, so its environment does too, worktrees or not:
    // one running on the source checkout has no row to be found by.
    await _releaser.release(
      await _registry.forSpace(workspaceId, spaceId),
      mode: WorktreeReleaseMode.teardownEnvironment,
      spaces: [(workspaceId, spaceId)],
    );
    await _removeSpaceDir(workspaceId, spaceId);
  }

  @override
  Future<void> removeConversationOverlays({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
  }) async {
    if (workspaceId.isEmpty || spaceId.isEmpty) {
      return;
    }
    final agents = p.join(
      await _filesystem.spaceDir(workspaceId, spaceId),
      kAgentOverlaysDirName,
    );
    for (final role in RunRole.values) {
      final name = conversationOverlayDirName(conversationId, role: role);
      if (name == kSpaceOverlayDirName) {
        return;
      }
      final overlay = p.join(agents, name);
      if (FileSystemEntity.typeSync(overlay, followLinks: false) ==
          FileSystemEntityType.directory) {
        // Dart deletes a link inside (the overlay's `repos`) as a link.
        await Directory(overlay).delete(recursive: true);
      }
    }
  }

  @override
  Future<void> releaseSpaceReposOutside({
    required String workspaceId,
    required String spaceId,
    required Set<String>? keepRepoIds,
  }) async {
    if (keepRepoIds == null) {
      return;
    }
    final rows = await _registry.forSpace(workspaceId, spaceId);
    // Only part of the space goes: its environment stays and reconciles
    // against the repos that are left, which is a degraded state, not data
    // loss.
    await _releaser.release([
      for (final row in rows)
        if (!keepRepoIds.contains(row.repoId)) row,
    ], mode: WorktreeReleaseMode.releaseRowsOnly);
    // The space dir itself stays: agents/, the surviving repos/ and the
    // symlinks pointing at them are still live.
  }

  @override
  Future<void> releaseSpaceAnyWorkspace({required String spaceId}) async {
    final rows = await _registry.forSpaceAcrossWorkspaces(spaceId);
    await _releaser.release(
      rows,
      mode: WorktreeReleaseMode.teardownEnvironment,
    );
    // Destroying the worktree rows leaves the space dir behind — the
    // per-conversation overlays and the empty repos/ tree. Remove the whole space dir for every workspace the
    // space touched. The workspaceId isn't a parameter here, so source it
    // from the rows we just tore down.
    for (final workspaceId in rows.map((r) => r.workspaceId).toSet()) {
      await _removeSpaceDir(workspaceId, spaceId);
    }
  }

  /// Deletes the overlays of [workspaceId]'s spaces that predate per-conversation
  /// overlays (`spaces/*/agents/<slug>--<conversation>`): nothing names them
  /// any more. Only the overlay directories go (their `repos` link is
  /// removed, never followed); the shared worktrees stay. Best-effort, run
  /// once at boot. Returns how many it removed.
  Future<int> removeLegacyOverlays(String workspaceId) async {
    var removed = 0;
    try {
      final spaces = Directory(await _filesystem.spacesDir(workspaceId));
      if (!spaces.existsSync()) {
        return 0;
      }
      for (final space in spaces.listSync(followLinks: false)) {
        final agents = Directory(p.join(space.path, kAgentOverlaysDirName));
        if (space is! Directory || !agents.existsSync()) {
          continue;
        }
        for (final overlay in agents.listSync(followLinks: false)) {
          if (overlay is Directory && p.basename(overlay.path).contains('--')) {
            await overlay.delete(recursive: true);
            removed++;
          }
        }
      }
    } on Object catch (e) {
      CcInfraLog.warning('legacy overlay cleanup failed for $workspaceId: $e');
    }
    return removed;
  }

  /// Removes the space working dir (`<ws>/spaces/<spaceId>/`)
  /// after its worktrees are destroyed, so its per-conversation overlays do
  /// not linger on disk (unbounded growth across deleted spaces). A run's
  /// MCP secret never rests there (it is under the data directory's
  /// `run-mcp`, removed when the run ends). Best-effort.
  Future<void> _removeSpaceDir(String workspaceId, String spaceId) async {
    if (workspaceId.isEmpty || spaceId.isEmpty) {
      return;
    }
    try {
      final dir = Directory(await _filesystem.spaceDir(workspaceId, spaceId));
      if (dir.existsSync()) {
        await dir.delete(recursive: true);
      }
    } catch (e) {
      CcInfraLog.warning('space dir cleanup failed for $spaceId: $e');
    }
  }

  @override
  Future<void> releaseTicket({required String ticketId}) async {
    // A finished ticket takes its worktrees, not its space: the space's
    // environment reconciles against what is left, as it does for a
    // deselected repo.
    await _releaser.release(
      await _registry.forTicketAcrossWorkspaces(ticketId),
      mode: WorktreeReleaseMode.releaseRowsOnly,
    );
  }

  @override
  Future<int> releaseTicketInWorkspace({
    required String workspaceId,
    required String ticketId,
  }) async {
    if (workspaceId.isEmpty || ticketId.isEmpty) {
      return 0;
    }
    final rows = await _registry.forTicket(workspaceId, ticketId);
    await _releaser.release(rows, mode: WorktreeReleaseMode.releaseRowsOnly);
    return rows.length;
  }

  @override
  Future<int> sweepStale({required String workspaceId}) async {
    if (workspaceId.isEmpty) {
      return 0;
    }
    final rows = await _registry.watchForWorkspace(workspaceId).first;
    var reaped = 0;
    // Spaces whose worktrees we tore down here — their space dir (the
    // conversations' overlays) goes with them.
    final orphanedSpaces = <String>{};
    for (final row in rows) {
      // Two staleness signals. The directory vanishing is the original one.
      // The space being gone is the one that matters in practice: deleting a
      // space fires `SpaceDeleted` → `releaseSpace`, but an
      // event missed while the server was down (or a row deleted straight from
      // the DB) leaves a fully-intact worktree nothing will ever reclaim — and
      // now also a code-graph partition hanging off it.
      final directoryGone = !Directory(row.path).existsSync();
      final spaceGone = !directoryGone && await _isSpaceGone(row);
      if (!directoryGone && !spaceGone) {
        continue;
      }
      // A gone space takes its environment with it. A vanished directory in a
      // live space is only that row.
      await _releaser.release(
        [row],
        mode: spaceGone
            ? WorktreeReleaseMode.teardownEnvironment
            : WorktreeReleaseMode.releaseRowsOnly,
      );
      if (spaceGone) {
        orphanedSpaces.add(row.spaceId);
      }
      reaped++;
    }
    for (final spaceId in orphanedSpaces) {
      await _removeSpaceDir(workspaceId, spaceId);
    }
    reaped += await _sweepOrphanSpaceDirs(workspaceId);
    // Teardown discards each worktree's warm review index; this catches the
    // ones left by worktrees removed some other way. The files sit in one
    // temp dir for every workspace, so this sweep prunes all of them: they
    // are caches holding nothing a workspace owns, and a pruned one only
    // costs its next review a cold re-hash. Not counted as reaped worktrees.
    final pruned = pruneWorkingTreeCaptures(olderThan: _captureIndexMaxAge);
    if (pruned > 0) {
      CcInfraLog.info('sweepStale: pruned $pruned idle review index file(s)');
    }
    return reaped;
  }

  /// Idle time after which a sweep deletes a worktree's warm review index.
  static const _captureIndexMaxAge = Duration(days: 7);

  /// Whether [row]'s space is gone. Unknown (no predicate wired, or the
  /// lookup threw) counts as PRESENT: a sweep must never destroy a live
  /// worktree because a check was unavailable.
  Future<bool> _isSpaceGone(IsolatedRepo row) async {
    final exists = _spaceExists;
    if (exists == null || row.spaceId.isEmpty) {
      return false;
    }
    try {
      return !await exists(row.workspaceId, row.spaceId);
    } catch (e) {
      CcInfraLog.warning('sweepStale channel check failed for ${row.id}: $e');
      return false;
    }
  }

  /// Removes space directories whose space no longer exists.
  ///
  /// The registry sweep above only sees spaces that still have worktree rows.
  /// A space whose rows were already reaped (or that never provisioned a
  /// repo) leaves its folder behind — conversation overlays and an empty
  /// `repos/` — with nothing pointing at it. Returns the count removed.
  Future<int> _sweepOrphanSpaceDirs(String workspaceId) async {
    final exists = _spaceExists;
    if (exists == null) {
      return 0;
    }
    final Directory root;
    try {
      root = Directory(await _filesystem.spacesDir(workspaceId));
    } catch (e) {
      CcInfraLog.warning('sweepStale: spaces dir unavailable: $e');
      return 0;
    }
    if (!root.existsSync()) {
      return 0;
    }
    var removed = 0;
    for (final entity in root.listSync(followLinks: false)) {
      if (entity is! Directory) {
        continue;
      }
      final spaceId = p.basename(entity.path);
      // Anything that isn't a space id (stray files, `.DS_Store` dirs) is
      // left alone — this only reclaims folders it can positively attribute.
      if (spaceId.isEmpty || spaceId.startsWith('.')) {
        continue;
      }
      bool gone;
      try {
        gone = !await exists(workspaceId, spaceId);
      } catch (e) {
        CcInfraLog.warning('sweepStale: channel check failed for $spaceId: $e');
        continue;
      }
      if (!gone) {
        continue;
      }
      // Any worktree row still pointing inside must be torn down first, or the
      // registry keeps a row for a directory that no longer exists.
      await _releaser.release(
        await _registry.forSpace(workspaceId, spaceId),
        mode: WorktreeReleaseMode.teardownEnvironment,
        spaces: [(workspaceId, spaceId)],
      );
      await _removeSpaceDir(workspaceId, spaceId);
      removed++;
      CcInfraLog.info(
        'sweepStale: removed orphan space dir for deleted space '
        '$spaceId',
      );
    }
    return removed;
  }

  Future<void> _ensureSymlink(String linkPath, String target) async {
    final type = FileSystemEntity.typeSync(linkPath, followLinks: false);
    switch (type) {
      case FileSystemEntityType.link:
        final existing = Link(linkPath);
        if (await existing.target() == target) {
          return;
        }
        await existing.delete();
      case FileSystemEntityType.file:
        await File(linkPath).delete();
      case FileSystemEntityType.directory:
        return; // unexpected; don't clobber a directory
      case FileSystemEntityType.notFound:
      case FileSystemEntityType.pipe:
      case FileSystemEntityType.unixDomainSock:
        break;
    }
    await Link(linkPath).create(target);
  }

  /// The space's own checkout scope, or null when none is wired / it throws.
  ///
  /// Best-effort by design: a resolver failure must not fail a dispatch. It
  /// degrades to the historical every-repo behaviour, which is wasteful but
  /// correct — the opposite trade (refusing to provision) would strand the
  /// agent with no worktree at all.
  Future<SpaceCheckoutScope?> _resolveSpaceScope(
    String workspaceId,
    String spaceId,
  ) async {
    final resolve = _spaceCheckoutScope;
    if (resolve == null) {
      return null;
    }
    try {
      return await resolve(workspaceId, spaceId);
    } catch (e) {
      CcInfraLog.warning('space checkout scope lookup failed for $spaceId: $e');
      return null;
    }
  }

  Future<String?> _safeToken(String workspaceId, Repo repo) async {
    if (!repo.hasForgeRemote || repo.forge != ForgeHost.github) {
      return null;
    }
    try {
      final token = await _githubToken(workspaceId, repo);
      return token == null || token.isEmpty ? null : token;
    } catch (_) {
      return null;
    }
  }
}

/// One space's cancellation source plus how many provisioning runs share it.
///
/// The count is what lets the entry be dropped when the LAST run finishes: a
/// source removed while a sibling run still holds it would leave that run
/// uncancellable, and one kept forever would make the next provision of that
/// space start already-cancelled.
class _SpaceCancellation {
  final CancellationTokenSource source = CancellationTokenSource();

  /// In-flight `ensureSpaceWorkspace` calls sharing [source].
  int runs = 0;
}
