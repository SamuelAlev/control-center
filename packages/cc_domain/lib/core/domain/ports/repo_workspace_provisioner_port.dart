import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/space_workspace_request.dart';

export 'package:cc_domain/core/domain/value_objects/space_workspace_request.dart';

/// Provisions a per-space working root with isolated CoW worktrees and tears
/// them down on unit completion.
///
/// Layout: `spaces/<spaceId>/repos/<repo>/` (shared CoW worktrees) and
/// `agents/<overlay>/` (returned cwd: AGENTS.md + `.agents` + `repos`
/// symlinks), named by [conversationOverlayDirName]. Every conversation in a
/// space shares `repos/`; a conversation id is never a worktree key, but a
/// conversation's id and the run's role key the overlay its runs work in.
/// `.mcp.json` is not provisioned here — cc_server derives it at dispatch.
/// Never substitutes a directory: a provision that did not produce an overlay
/// says why ([SpaceWorkspaceUnavailable]) and the caller decides.
abstract interface class RepoWorkspaceProvisionerPort {
  /// Ensures the space root, its isolated worktrees and the per-tree overlay
  /// at `agents/<conversationOverlayDirName(rootConversationId)>/`.
  ///
  /// Branch from the ticket key/title else [spaceScratchBranch]; fetches the
  /// latest base when a remote and token are available. A PR head ref is
  /// checked out pristine. A null allowlist asks the space, then takes every
  /// linked repo. A repo that fails is logged and skipped; the overlay still
  /// comes back. [SpaceWorkspaceUnavailable] reports a space with no repo, a
  /// stop ([isSpaceProvisioningCancelled] stays true) or a failure that left
  /// no overlay. Never throws for those.
  Future<SpaceWorkspace> ensureSpaceWorkspace(SpaceWorkspaceRequest request);

  /// Aborts every in-flight [ensureSpaceWorkspace] for [spaceId]: the running
  /// git command is killed and no further repo is materialized.
  ///
  /// One space can be provisioning on two paths at once — the background
  /// provisioner off `SpaceCreated` and the inline call a dispatch makes to
  /// resolve its cwd — so cancellation is registered PER SPACE here rather than
  /// held by whichever caller happened to start first. Stopping the work must
  /// stop both, or the clone the operator cancelled simply finishes on the
  /// other path.
  ///
  /// Idempotent, and a no-op when nothing is in flight. The mark is remembered
  /// so a call that starts moments later (a dispatch already past its own
  /// check) is refused too; the next [ensureSpaceWorkspace] with a
  /// fresh intent clears it.
  void cancelSpaceProvisioning(String workspaceId, String spaceId);

  /// Whether the last provisioning run for [spaceId] was cancelled rather than
  /// having failed or completed. Lets a caller report "stopped" instead of
  /// "failed" for work the operator interrupted.
  bool isSpaceProvisioningCancelled(String workspaceId, String spaceId);

  /// Clears the standing cancellation mark for [spaceId] so a deliberate
  /// re-provision (the banner's Retry) can run.
  ///
  /// Only the surface that re-provisions calls this — a stop that any passing
  /// caller could undo by asking for a working directory would not be a stop.
  void clearSpaceProvisioningCancellation(String workspaceId, String spaceId);

  /// Deletes [conversationId]'s overlays in the space (one per run role,
  /// [conversationOverlayDirName]), never following a link; the space's
  /// shared worktrees stay. For a conversation closed for good, with no run
  /// live: a later run makes a fresh overlay.
  Future<void> removeConversationOverlays({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
  });

  /// Tears down every worktree for a space, scoped to [workspaceId].
  Future<void> releaseSpace({
    required String workspaceId,
    required String spaceId,
  });

  /// Tears down the space's worktrees whose repo is NOT in [keepRepoIds]
  /// (null → keep everything, a no-op). Driven when a space's repo selection
  /// shrinks: a deselected repo's folder leaves the space's `repos/` tree —
  /// through the ordinary destroy path, so uncommitted work is rescued
  /// rather than deleted. Worktrees for repos still selected (or provisioned
  /// lazily later) are untouched.
  Future<void> releaseSpaceReposOutside({
    required String workspaceId,
    required String spaceId,
    required Set<String>? keepRepoIds,
  });

  /// CROSS-WORKSPACE teardown by space id.
  ///
  /// Not routed automatically. Survives only as an explicit repair tool when
  /// a space's workspace context is genuinely lost (half-finished import,
  /// missing registry row). `SpaceDeleted` now requires its workspace, so the
  /// old scan-on-missing-workspace path is gone. A scan now opens and closes
  /// every workspace file via `CrossWorkspaceQueries` /
  /// `WorkspaceDatabaseManager.useTransiently` — delete if unused.
  Future<void> releaseSpaceAnyWorkspace({required String spaceId});

  /// Teardown by ticket id (ticket lifecycle events don't carry a workspaceId).
  Future<void> releaseTicket({required String ticketId});

  /// Tears down the worktrees a ticket owns, scoped to [workspaceId] — a ticket
  /// belonging to another workspace simply matches no rows. Returns the number
  /// of worktrees reaped. Use this from workspace-scoped callers (e.g. the
  /// cleanup pipeline) so the run never touches another workspace's data; the
  /// cross-workspace [releaseTicket] is reserved for the global GC listener,
  /// where ticket events carry no workspace context.
  Future<int> releaseTicketInWorkspace({
    required String workspaceId,
    required String ticketId,
  });

  /// Sweeps stale isolated worktrees in [workspaceId]; returns count reaped.
  /// Safe to call repeatedly; healthy in-use worktrees are untouched.
  ///
  /// Reaped when: the on-disk copy has vanished; the SPACE no longer exists
  /// (missed `SpaceDeleted` / direct DB delete — also drops the hanging
  /// code-graph partition); or an orphan space folder remains after worktree
  /// rows were reaped (overlays + token-bearing `.mcp.json`). Fails safe:
  /// if space existence cannot be determined, the worktree is treated as live.
  Future<int> sweepStale({required String workspaceId});
}

/// Prefix of the scratch branch a space worktree is created on when the space
/// has no ticket and is not checking out a pull request.
const String kSpaceScratchBranchPrefix = 'space/';

/// The directory the provisioner creates per-tree overlays under:
/// `<spaceRoot>/agents/<conversationOverlayDirName(…)>`.
const String kAgentOverlaysDirName = 'agents';

/// The space root owning [overlayDir] — `spaces/<spaceId>` — or null when
/// [overlayDir] is not one of its per-tree overlays (`<spaceRoot>/agents/…`).
///
/// Read by the sandbox exec-grant provenance: a tree the provisioner made for
/// a run alone carries implicit exec authority, and that has to be read off the
/// CREATOR's layout (this file names it) rather than off a path an operator or
/// an agent could happen to point at.
String? spaceRootForOverlay(String overlayDir) {
  if (overlayDir.isEmpty) {
    return null;
  }
  final trimmed = overlayDir.endsWith('/')
      ? overlayDir.substring(0, overlayDir.length - 1)
      : overlayDir;
  final cut = trimmed.lastIndexOf('/');
  if (cut <= 0) {
    return null;
  }
  final agentsDir = trimmed.substring(0, cut);
  if (!agentsDir.endsWith('/$kAgentOverlaysDirName')) {
    return null;
  }
  final rootEnd = agentsDir.length - kAgentOverlaysDirName.length - 1;
  return rootEnd <= 0 ? null : agentsDir.substring(0, rootEnd);
}

/// That branch for [spaceId]: `space/` plus the first eight characters of the
/// space id (`space/12345678`).
String spaceScratchBranch(String spaceId) {
  final short = spaceId.length > 8 ? spaceId.substring(0, 8) : spaceId;
  return '$kSpaceScratchBranchPrefix$short';
}

/// The overlay a provision with no conversation gets (`_space`).
const String kSpaceOverlayDirName = '_space';

/// The overlay directory name, under `spaces/<spaceId>/agents/`, for the
/// runs of [role] in [conversationId]: the conversation's id for its agent,
/// `<id>_<role>` for another role (a checker).
///
/// Per conversation and role because the overlay holds what one run is
/// handed: the repo-skill projection rewrites `AGENTS.md` and
/// `.claude/skills` for the repo the run is in and the skills its selection
/// names, and a read-only run gets none of the checkout's. Runs of one tree
/// (a parent and its children) and the checker of a conversation run at the
/// same time, so a shared overlay let one run rewrite what another was
/// reading, a reviewer's instructions included. The path lock queues the
/// runs of one overlay. Every overlay is a sibling of the space overlay
/// (same depth) so `../../repos` (the worktrees every conversation of the
/// space shares) and every `dirname(dirname(cwd))` derivation still land on
/// the space root.
///
/// No conversation (or one whose id is not a plain token) gets
/// [kSpaceOverlayDirName]: a provision of the space alone has nothing to
/// collide with, and an id that could carry a separator never becomes a path
/// segment.
String conversationOverlayDirName(
  String? conversationId, {
  required RunRole role,
}) {
  if (conversationId == null ||
      !RegExp(r'^[A-Za-z0-9_-]+$').hasMatch(conversationId)) {
    return kSpaceOverlayDirName;
  }
  return role == RunRole.agent
      ? conversationId
      : '${conversationId}_${role.wire}';
}
