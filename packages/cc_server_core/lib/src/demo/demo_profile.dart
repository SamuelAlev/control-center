import 'package:cc_domain/cc_domain.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_host/cc_host.dart'
    show RepoOp, RepoOpRegistry, WatchQueryRegistry;

/// Demo op lockdown: which RPC ops a public visitor may call.
///
/// Deny by prefix with explicit allow overrides; watch queries are an allowlist.
/// Mutating/admin/identity surfaces stay closed on the public demo host.
class DemoProfile {
  /// Creates a profile. The default lists are the shipped demo policy.
  const DemoProfile({
    this.allowedMutations = defaultAllowedMutations,
    this.deniedMutations = defaultDeniedMutations,
    this.deniedPrefixes = defaultDeniedPrefixes,
    this.prefixExceptions = defaultPrefixExceptions,
    this.deniedReads = defaultDeniedReads,
    this.reviewedWatchQueries = defaultReviewedWatchQueries,
    this.deniedWatchQueries = defaultDeniedWatchQueries,
  });

  /// Watch queries reviewed and REFUSED, as opposed to never examined.
  ///
  /// [lockdownWatch] admits only [reviewedWatchQueries], so a name here is
  /// absent either way — the set exists so the ratchet can prove the decision
  /// was made. Without it, "we decided no" and "nobody looked" were the same
  /// state, which is exactly what let `fleet.*` sit unclassified.
  final Set<String> deniedWatchQueries;

  /// Mutating ops a visitor may call in their own sandbox workspace.
  final Set<String> allowedMutations;

  /// Mutating ops explicitly refused by name (those a [deniedPrefixes] entry
  /// does not already cover). Kept explicit so the ratchet can prove every
  /// mutating op in the catalog was consciously classified.
  final Set<String> deniedMutations;

  /// Op-name prefixes refused wholesale, reads included.
  final Set<String> deniedPrefixes;

  /// Op names admitted DESPITE a [deniedPrefixes] match.
  ///
  /// A prefix is a family-level verdict, but a few families contain one or two
  /// members a demo genuinely needs (the newsfeed's per-user article state
  /// under the otherwise-denied `newsfeed.` management lane; the model list a
  /// demo answers from static data under the otherwise-denied `providers.`
  /// credential lane). Lifting a NAME leaves the family denied and the kind
  /// rules in force: an exception that mutates must still be in
  /// [allowedMutations], and one that reads must still dodge [deniedReads].
  final Set<String> prefixExceptions;

  /// Reads that would dial an external service. A demo container makes no
  /// outbound request, so these are refused rather than left to fail slowly.
  final Set<String> deniedReads;

  /// Every watch query a demo visitor may subscribe to, by name.
  ///
  /// The subscription lane is read-only streams, but it is a LANE — the op
  /// allowlist above never sees it. This set is the reviewed snapshot: every
  /// name in it was checked to be workspace-scoped (or individually gated,
  /// like `server_settings.watch` and the per-user `newsfeed.watch*`), and the
  /// ratchet test fails when a watch query appears in the catalog that nobody
  /// has added here. Unreviewed names are filtered out of the registry the
  /// same way refused ops are: `lookup` returns null and the subscribe fails.
  final Set<String> reviewedWatchQueries;

  /// Every [ActionClass] except [ActionClass.workspaceMutation].
  ///
  /// A visitor's workspace is theirs to mutate; nothing else is on the table.
  /// This is the second net only — see the class doc for why it cannot be the
  /// boundary.
  static const Set<ActionClass> forbiddenClasses = {
    ActionClass.fileDelete,
    ActionClass.fileWriteOutsideWorktree,
    ActionClass.gitCommit,
    ActionClass.gitPush,
    ActionClass.prCreate,
    ActionClass.prPublish,
    ActionClass.vendorSyncWrite,
    ActionClass.networkEgress,
    ActionClass.secretAccess,
    ActionClass.packageInstall,
    ActionClass.processSpawn,
    ActionClass.enclosureControl,
    ActionClass.hostExecution,
    ...ActionClass.controlPlane,
  };

  /// Prefixes refused wholesale: execution, credentials, identity, the forge,
  /// device pairing and server administration.
  static const Set<String> defaultDeniedPrefixes = {
    'account_pools.',
    'acp.',
    'action_policy.',
    'adapter.',
    'agent_run_log.',
    'claude_accounts.',
    'codeServer.',
    // Control Center Connect: which broker signs people in, its pins and the
    // install key. A demo signs nobody in.
    'connect.',
    'connectivity.',
    'credentials.',
    'dictation.',
    // Environments run compose stacks, CLIs and desktop apps on the host, so a
    // demo has none. The client gates on `isDemoServerProvider` and never
    // calls these.
    'environment.',
    'environments.',
    // Chat transports (Slack/Discord): every verb dials a third party.
    'chat.',
    // Evals: `runSuite` executes agents against golden recordings, and the
    // rest edit suites. The evals WATCHES are separately reviewed, so the
    // Quality tab can read the suites the seeder already wrote.
    'evals.',
    // The fleet lease protocol. `fleet.registerWorker` and `fleet.submitJob`
    // let a caller enrol a worker and push jobs. Mutations stay closed.
    // The three fleet WATCHES are reviewed separately: they only read the
    // fictional workers and this visitor's own jobs.
    'fleet.',
    'forge.',
    // Weather: `refreshNow` fetches a public API. The dashboard widget reads
    // through `weather.watchCurrent`, which is reviewed below.
    'weather.',
    'fs.',
    'gif.',
    'github.',
    'ide.',
    'invites.',
    'isolated_repo.',
    'mcp.',
    // A workspace's configured MCP servers: commands, URLs, header names.
    'mcpServers.',
    'members.',
    'models.',
    'oauth.',
    'pairing.',
    'pr_lifecycle.',
    'process.',
    'provider_policy.',
    'providerApps.',
    'rig.',
    'sandbox.',
    'scim.',
    'server.',
    'server_settings.',
    'service_status.',
    'skills.',
    'sso.',
    'subscriptions.',
    'terminal.',
    'ticket_sync.',
    'users.',
    'voice_profile.',
    'workspaceGitHub.',
    // A workspace's own Google, Linear and Klipy apps: secrets and sign-in
    // routing. A demo signs nobody in.
    'workspaceProviderApps.',
    'workspace_settings.',
    'worktree.',
  };

  /// Name-level exceptions under otherwise-denied prefixes.
  ///
  /// The newsfeed lane: a demo fetches REAL feeds server-side and a visitor
  /// reads them, marks articles read/saved and clears the list — the feed
  /// MANAGEMENT verbs stay denied. The providers lane answers a model list
  /// from static data; credential-touching verbs remain refused. Runner
  /// detection and `claude_accounts.list` are the same kind of exception:
  /// static answers, with every verb that would spawn a CLI or write a login
  /// still refused. The subscriptions lane admits only `subscriptions.usage`,
  /// which the demo answers from explicitly fictional quotas without reading
  /// credentials.
  static const Set<String> defaultPrefixExceptions = {
    'newsfeed.listArticles',
    'newsfeed.getArticle',
    'newsfeed.setArticleRead',
    'newsfeed.setArticleSaved',
    'newsfeed.markAllRead',
    'providers.list',
    'providers.listModels',
    'subscriptions.usage',
    // Runner detection. The real probe spawns `--version` and reads PATH.
    // The demo answers from a static pair (the built-in harness and Claude
    // Code) so Settings and the agent form can offer them. The rest of
    // `adapter.` stays denied: launch configuration is host process state.
    'adapter.detectOne',
    'adapter.detectAll',
    // Claude Code's model vocabulary is a curated list, not a CLI probe.
    'acp.listModels',
    // Fictional Claude Code logins. Every other verb stays under the prefix:
    // loginCommand hands back a `claude auth login` argv, signInStates reads
    // the host keychain, and the rest write host directories.
    'claude_accounts.list',
    // Cached models.dev document (install-wide reference data). The fetch
    // itself is host-side and gated off on the demo (`allowNetwork: false`);
    // this exception is the READ of whatever is already on disk. Refresh and
    // on-device model install/uninstall stay under the denied `models.` prefix.
    'models.catalog',
    // Cached EasyList / uBlock document (install-wide reference data). The
    // fetch itself is host-side and gated off on the demo (`allowNetwork:
    // false`); these exceptions are the READ of whatever is already on disk.
    // Manual refresh stays under the denied `newsfeed.` prefix.
    'newsfeed.filterLists.state',
    'newsfeed.filterLists.blocklist',
    'newsfeed.filterLists.removeParams',
    // One-shot reads of data the demo SEEDS. Their watch variants were already
    // reviewed and admitted, but a screen that opens a detail view calls the
    // one-shot — so denying it turned a furnished run transcript or PR page
    // into red "Unknown op" text on exactly the surfaces the screenshots
    // needed. All are `RepoOpKind.read` against the visitor's own workspace
    // database; none reaches a network.
    'agent_run_log.get',
    'agent_run_log.getTranscript',
    'agent_run_log.readEvents',
    'pr_lifecycle.getById',
    'workspace_settings.getAll',
    'action_policy.list',
    'provider_policy.listForWorkspace',
    'members.getRepoGrants',
    // Not workspace-scoped, but scoped by CO-MEMBERSHIP: it returns the caller
    // plus everyone sharing a workspace with them, which for a demo visitor is
    // themselves and their own seeded teammates. Never another visitor — the
    // e2e test asserts exactly that, on both this lane and `users.watchAll`.
    'users.list',
    // Isolated-repo one-shots the Explorer needs to list a conversation's
    // snapshot trees. The family is denied because upsert/delete would let a
    // visitor plant a path; these three are workspace-scoped reads of rows
    // the seeder wrote. The two *AcrossWorkspaces teardown lookups stay under
    // the prefix.
    'isolated_repo.forUnitRepo',
    'isolated_repo.forSpace',
    'isolated_repo.forTicket',
    // Seeded skill files. `skills.installedList` returns the markdown through
    // the bundle service (the `fs.*` port stays unwired, so a read through it
    // used to come back empty). `fs.listSkillSlugs` feeds the agent picker.
    // Install, scan and save stay denied: a save writes outside the worktree,
    // and an install fetches code onto the public host.
    'skills.installedList',
    'fs.listSkillSlugs',
  };

  /// Reads that reach the network. Refused so a demo container is provably
  /// egress-free rather than merely slow.
  static const Set<String> defaultDeniedReads = {
    // EXFILTRATION, not egress: `workspace.export` VACUUMs the visitor's whole
    // workspace database into a file and hands it back. Harmless for their own
    // fixtures, but it is a whole-database read on a public endpoint and there
    // is no reason a demo needs one.
    'workspace.export',
    // Names backup files on the server's disk; the demo keeps none.
    'workspace.listBackups',
    // What an imported file claimed; the demo imports none.
    'workspace.importHolds.list',
    // CROSS-WORKSPACE BY DESIGN lookups with no membership gate at the
    // dispatcher: rows of EVERY visitor's workspace pass through them, and
    // only the handler's per-row membership filter stands between visitors.
    // The server's own listener calls the repository in-process; no client
    // surface needs either op, so the demo refuses them outright.
    'orchestration.approvedNeedingMaterialization',
    'orchestration.forPipelineRunAnyWorkspace',
    // The other `pr.*` one-shots dial GitHub. `pr.closedByAuthorForWorkspace`
    // is admitted: the demo answers it from the seeded cache (see
    // `DemoMergedHistory`) so the inbox's "Merging and recently merged"
    // section is furnished without egress.
    'pr.listOpenForWorkspace',
    'pr.openPageForRepo',
    'pr.refreshOpenForWorkspace',
    'pr.searchForWorkspace',
    'pr.searchReviewRequestedForWorkspace',
    'pr.searchReviewedByForWorkspace',
    // Fetches the workspace's Connect config. A demo has no Connect; the
    // client gates the card on `isDemoServerProvider`.
    'workspaceConnect.test',
  };

  /// The mutating surface a visitor actually needs to drive every demo screen:
  /// chat and dispatch, tickets and todos, PR review write-back, plans and
  /// orchestrations, memory, notifications and their own preferences.
  static const Set<String> defaultAllowedMutations = {
    // Chat + spaces.
    'messaging.sendMessage',
    'messaging.updateMessage',
    'messaging.createSpace',
    'messaging.deleteSpace',
    'messaging.archiveSpace',
    'messaging.createSpaceFolder',
    'messaging.updateSpaceFolder',
    'messaging.deleteSpaceFolder',
    'messaging.moveSpaceToFolder',
    'messaging.unarchiveSpace',
    'messaging.updateSpaceName',
    'messaging.addParticipant',
    // Human participants must already belong to this workspace and the
    // target space must exist here. On a demo, that is the visitor in their
    // own sandbox; no cross-visitor membership can be created by this op.
    'messaging.addUserParticipant',
    'messaging.removeParticipant',
    'messaging.clearSpaceMessages',
    'messaging.branchConversationAt',
    'messaging.forkConversation',
    'messaging.revertConversationTo',
    'messaging.unrevertConversation',
    'messaging.retrySpaceProvisioning',
    'messaging.cancelSpaceProvisioning',
    'conversation.create',
    'conversation.ensure',
    'conversation.rename',
    'conversation.setMode',
    'conversation.archive',
    'conversation_read.markRead',
    'stack.cut',
    'stack.checkout',
    'notes.update',
    'reactions.toggle',
    'blob.put',
    // The inverse of `blob.put`: tombstones only the caller's own unclaimed
    // draft upload in this workspace, and reclaims bytes nothing else holds.
    'files.discard',
    // Agents + the scripted run lane.
    'agents.upsert',
    'agents.create',
    'agents.delete',
    'dispatch.sendAndDispatch',
    'dispatch.sendUserMessage',
    'dispatch.dispatchAgent',
    'dispatch.addAgentToSpace',
    'dispatch.stopRun',
    'dispatch.pauseRun',
    'dispatch.resumeRun',
    'dispatch.steer',
    'dispatch.retryAgentTurn',
    'dispatch.compact',
    'dispatch.shake',
    'dispatch.refinePlan',
    'dispatch.reviewFeedbackAgent',
    'steering.enqueue',
    'steering.update',
    'steering.delete',
    'steering.reorder',
    'steering.deliver',
    'steering.forceSend',
    'steering.release',
    'autonomy.setForSpace',
    'checker.setForSpace',
    'takeover.begin',
    'takeover.handBack',
    'confirmation.respond',
    // Answering a run parked on a credential. A demo runs no real dispatch, so
    // nothing can ever be parked and the dialog that calls this never renders —
    // but the op itself is safe to admit rather than special-case: it resolves
    // an in-memory registry entry, writes nothing, and is membership-gated
    // against the blocked run's own workspace.
    'credential_gate.resolve',
    'agentGoalRuns.cancel',
    'agentGoalRuns.pause',
    'agentGoalRuns.resume',
    // Tickets, projects, todos.
    'tickets.insert',
    'tickets.update',
    'tickets.patch',
    'tickets.assign',
    'tickets.delete',
    'tickets.addCollaborator',
    'tickets.removeCollaborator',
    'ticket_link.insert',
    'ticket_link.deleteById',
    'ticket_link.deleteByEndpoints',
    'project.insert',
    'project.update',
    'project.delete',
    'todos.append',
    'todos.remove',
    'todos.clear',
    'todos.reorder',
    'todos.replaceAll',
    'todos.setStatus',
    'todos.setGoal',
    'todos.clearGoal',
    // PR review. Only the lane `DemoPrReviewRepository` writes back into the
    // `caches` table — merge/close/upload/stack are absent on purpose, so a
    // visitor never presses a button whose write-back does not exist.
    'pr_review.postReviewComment',
    'pr_review.postFileComment',
    'pr_review.replyToReviewComment',
    'pr_review.postIssueComment',
    'pr_review.submitReview',
    'pr_review.upsertDraft',
    'pr_review.clearDraft',
    'pr_review.markFileAsViewed',
    'pr_review.setReviewThreadResolved',
    'pr_review.toggleIssueCommentReaction',
    'pr_review.togglePullRequestReaction',
    'pr_review.toggleReviewCommentReaction',
    'pr_review.toggleReviewReaction',
    'pr_review.invalidateDiff',
    'pr_review.invalidatePullRequest',
    'review_space.create',
    'review_space.updateStatus',
    // Bookkeeping on the visitor's own review space row: which PR comment
    // holds the review summary. It calls no forge.
    'review_space.updateSummaryCommentId',
    'review_studio.compute',
    'review_studio.approveVisual',
    'review_studio.setContractDecision',
    // review_hub.start starts the pr_review pipeline (processSpawn). Denied.
    // review_hub.demoStart is the scripted stand-in and is allowed below.
    // Plans, orchestrations, pipelines, playbooks.
    'plan.updateStatus',
    'plan.estimate',
    'plan.delete',
    'orchestration.cancel',
    'orchestration.saveRevision',
    'playbook.save',
    'playbook.delete',
    // Pipeline rows live in the visitor's own workspace database. Runs stay
    // history (run rows are never wire-writable on any host; deleting one is
    // the only run write, refused here): start/retry/kill are refused below,
    // and the engine, dispatcher,
    // scheduler and webhook handler are unwired, so a saved graph never
    // starts. Pipeline and trigger writes are the editor. `pipeline.bashScript`
    // is refused inside upsert (`rejectBashNodes`) — that body is `bash -c`
    // on this host. These three still declare processSpawn for a real host;
    // [executionClassExempt] is why the class net does not also refuse them.
    'pipeline_run.deleteRun',
    'pipeline.deleteById',
    'pipeline.upsert',
    'pipeline_trigger.deleteById',
    'pipeline_trigger.insert',
    'pipeline_trigger.update',
    'workProduct.restoreRevision',
    // Documents + Zanzibar ReBAC (workspace-scoped, per-visitor DB).
    'documents.create',
    'documents.update',
    'documents.updatePreview',
    'documents.move',
    'documents.duplicate',
    'documents.delete',
    'documents.restore',
    'documents.restoreRevision',
    'documents.setPrefs',
    'rebac.grant',
    'rebac.revoke',
    // Meetings. The demo seeds finished meetings with transcripts, speakers,
    // decisions and action items; these are the edits a visitor can make to
    // them, and every one is a local database write.
    // Fixed server-owned fictional script; authenticated visitor controls only
    // the meeting they started in their own workspace. Real audio ops remain
    // denied below.
    'meeting.demoStart',
    'meeting.demoPause',
    'meeting.demoResume',
    'meeting.demoStop',
    // Scripted Ask AI. Writes a pipeline run and review messages in the
    // visitor's own workspace. Does not spawn a reviewer process;
    // `review_hub.start` stays denied below.
    'review_hub.demoStart',
    'meeting.updateTitle',
    'meeting.updateNotes',
    'meeting.addActionItem',
    'meeting.updateActionItem',
    'meeting.deleteActionItem',
    'meeting.setActionItemDone',
    'meeting.addDecision',
    'meeting.updateDecision',
    'meeting.deleteDecision',
    'meeting.renameSpeakerByLabel',
    'meeting.setSegmentSpeakerName',
    'meeting.clearSpeakerNameOverridesForLabel',
    'meeting.delete',
    // The generic workspace cache. The client persists its EDITOR LAYOUT
    // through it (`editor_layout_cache_provider`), which is per-visitor UI
    // state in the visitor's own workspace file — denying it made every tab
    // arrangement fail to save with red text.
    'cache.write',
    // Month navigation on the calendar. The demo's only calendar account is
    // `providerId: 'local'`, so there is no sync adapter to dial — this
    // resolves against the seeded rows and returns.
    'calendar.ensureRangeLoaded',
    // Review-finding triage state: a local row on `review_axis_results`, and
    // the surface the seeded AI review renders into. Posting those findings
    // to a forge (`pr_review.commentFindings`) stays denied.
    'pr_review.setFindingStatus',
    // Soundscape tunes are generated server-side from local state.
    'soundscape.setTune',
    // Memory.
    'memory_fact.upsert',
    'memory_fact.delete',
    'memory_domain.upsert',
    'memory_policy.upsert',
    'memory_policy.delete',
    'memory_access_grant.upsert',
    'memory_access_grant.upsertAll',
    'agent_working_memory.upsert',
    // Newsfeed article state — personal, per-user rows in global.db. The
    // FEED-management verbs (add/delete/toggle/refresh) stay denied; these
    // are the read/saved toggles the reading surface needs.
    'newsfeed.setArticleRead',
    'newsfeed.setArticleSaved',
    'newsfeed.markAllRead',
    // Teams, notifications, preferences.
    'team.insertTeam',
    'team.updateTeam',
    'team.deleteTeam',
    'team.addMember',
    'team.removeMember',
    'notifications.setItemRead',
    'notifications.markAllRead',
    'notifications.dismissItem',
    'notifications.clear',
    'approval_routing.setPolicy',
    'prefs.set',
    // The caller's own workspace overlay (display name / email / git author
    // in THIS workspace). Empty fields inherit the global users row; it
    // never touches a forge credential.
    'identity.updateWorkspaceProfile',
  };

  /// Mutating ops refused by name rather than by prefix.
  ///
  /// Each is a deliberate call, not an oversight: they either reach a forge, a
  /// process, the host filesystem or server-wide configuration, or they are
  /// internal lanes a visitor has no reason to drive.
  static const Set<String> defaultDeniedMutations = {
    // A wake starts or feeds an agent run; a demo dispatches nothing, so a
    // visitor neither cancels, releases nor delivers one. The watch stays
    // admitted and streams an empty list.
    'wakes.cancel',
    'wakes.release',
    'wakes.deliverNow',
    // Cancelling an ask settles an agent's wait; a demo has none.
    'peerAsks.cancel',
    // Accepting a proposal writes memory, notes or a skill; a campaign
    // spends money. A demo has no proposals to decide.
    'improvements.accept',
    'improvements.reject',
    'improvements.rollback',
    'improvements.startCampaign',
    // Raising an orchestration's cap lets its held run spend again.
    'orchestration.raiseCap',
    // A wake rule schedules agent runs; a visitor creates, changes and
    // removes none, nor the workspace's limits.
    'wakeRules.create',
    'wakeRules.update',
    'wakeRules.pause',
    'wakeRules.resume',
    'wakeRules.delete',
    'wakeRules.setLimits',
    // The install-wide usage-analytics switch is the operator's; a visitor
    // must not opt a public host in or out. The client hides the control.
    'telemetry.setUsageAnalytics',
    // Forge writes. `DemoPrReviewRepository` is structurally offline, but these
    // verbs have no cache write-back, so allowing them would render a button
    // that silently does nothing.
    'pr_review.mergePullRequest',
    // Resolving conflicts is an agent run on the host that pushes to the forge.
    'pr_review.fixMergeConflicts',
    // A reminder is a durable row the server fires later as a notification;
    // a visitor's sandbox keeps none. The client hides "Remind me" on a demo.
    'prReminders.set',
    'prReminders.cancel',
    'pr_review.closePullRequest',
    'pr_review.updatePullRequest',
    'pr_review.updateIssueComment',
    'pr_review.deleteIssueComment',
    'pr_review.updateReviewComment',
    'pr_review.deleteReviewComment',
    'pr_review.setPullRequestDraft',
    'pr_review.publishReview',
    'pr_review.commentFindings',
    'pr_review.uploadContent',
    'pr_review.addAssignees',
    'pr_review.removeAssignees',
    'pr_review.addLabels',
    'pr_review.removeLabels',
    'pr_review.requestReviewers',
    'pr_review.removeRequestedReviewers',
    // Starts CI on the forge as the person; a demo has no sign-in to do it.
    'pr_review.rerunCheck',
    'pr_review.createStack',
    'pr_review.addToStack',
    'pr_review.unstack',
    // Provisions a PR review space, which on a real host means a worktree. The
    // demo seeds its review spaces directly, so the verb is unnecessary here
    // and provisioning is a path a public visitor should not be able to start.
    'pr.ensureSpace',
    // Pushes every layer and opens a pull request per part. Forbidden by
    // class as well (gitPush, prCreate); named here so the lockdown ratchet
    // sees the decision. The client toasts the refusal.
    'stack.publish',
    // Process control on the host.
    'agents.killProcesses',
    // What a durable goal must meet: its checks are commands the server runs
    // in the goal's worktree, and its checker is another agent run. A demo
    // dispatches nothing, so the contract stays as it was seeded.
    'agentGoalRuns.setContract',
    'agentGoalRuns.setChecker',
    // Closes a goal as done on a person's word in place of the server's
    // verification; a demo's seeded goals stay as they were seeded.
    'agentGoalRuns.approveCompletion',
    // Code mode runs scripts on the host's runner; a demo never does (its
    // server switch is off), and turning it on is the workspace setting that
    // would ask for it. The status and execution reads stay admitted: they
    // answer "off" and list nothing.
    'codeMode.setWorkspaceSetting',
    // Pipeline execution. Authoring is allowed above; starting is not. The
    // engine port is null, so these ops are also absent — the names are the
    // belt if that port is wired by mistake. Playbook run and plan/orchestration approve
    // are the same engine through another door. `review_hub.start` fans the
    // `pr_review` pipeline. The bash body stays registered but never
    // `Process.start` (see `enableBashScript`), and upsert refuses the body.
    'pipeline.start',
    'pipeline.cancel',
    'pipeline.retry',
    'pipeline.killStep',
    'playbook.run',
    'orchestration.approve',
    'orchestration.approveNodes',
    'orchestration.continueNode',
    'plan.approve',
    'review_hub.start',
    // Repo wiring: the demo has no repos row at all.
    'messaging.setSpaceRepos',
    // Push subscriptions are device-global and can trigger outbound Web Push
    // delivery. A public demo visitor needs neither registration nor removal
    // of server-held endpoint/key material; the own-device status read remains
    // available without exposing those secrets.
    'push.register',
    'push.remove',
    // ── Families whose READS the demo needs, so they cannot be denied by
    // prefix: the newsfeed shows real articles, the PR surface resolves a repo
    // row, the workspace serves its logo. Every MUTATION in them is named here
    // instead.
    //
    // Repos: adding or deleting a checkout, reordering and staging.
    'repos.addFromPath',
    'repos.upsert',
    'repos.delete',
    'repos.reorder',
    'repos.stage',
    'repos.unstage',
    // Newsfeed: the feed LIST is fixed for a visitor. Per-article read/saved
    // state stays allowed (it is their own session), and the refresh happens
    // server-side at claim time rather than on demand.
    'newsfeed.addFeed',
    'newsfeed.deleteFeed',
    'newsfeed.setFeedEnabled',
    'newsfeed.refreshAll',
    'newsfeed.refreshFeed',
    'newsfeed.seedDefaultFeedsIfEmpty',
    'newsfeed.filterLists.refresh',
    // Providers: every one of these writes or spends a credential.
    'providers.addCustom',
    'providers.removeCustom',
    'providers.saveApiKey',
    'providers.removeCredential',
    'providers.startOAuth',
    'providers.completeOAuth',
    'providers.cancelOAuth',
    'providers.saveGenerationDefaults',
    'providers.saveModelOverride',
    'providers.removeModelOverride',
    // Workspace registry: a visitor owns ONE workspace and cannot create,
    // delete, reorder or re-point it. `workspace.import` would also write an
    // operator-supplied database file onto the host.
    'workspace.upsert',
    'workspace.create',
    'workspace.delete',
    'workspace.import',
    'workspace.importHolds.resolve',
    'workspace.deleteBackup',
    'workspace.reorder',
    'workspace.setReposForWorkspace',
    'workspace.unlinkRepoFromWorkspace',
    // Ownership handover needs a second member to hand it TO, and a demo
    // visitor's workspace has exactly one — the visitor, who would only be
    // able to demote themselves out of their own sandbox.
    'workspace.transferOwnership',
    // Governance surfaces. A demo workspace has one member, so custom roles
    // govern nobody; the managed tier is INSTALL-wide, so a visitor editing
    // it would be editing every other visitor's policy — and the demo's own
    // lockdown is exactly the posture that must not be adjustable from
    // inside it.
    'roles.upsert',
    'roles.delete',
    'roles.assign',
    'managed_policy.upsert',
    'managed_policy.delete',

    // Recording needs audio capture and a speech model; the demo ships
    // neither, and `meeting.setActionItemTicket`/`setSpeakerEnrolledProfile`
    // reach subsystems (ticket sync, voice profiles) the demo does not run.
    'meeting.startRecording',
    'meeting.stopRecording',
    'meeting.ingestAudio',
    'meeting.setActionItemTicket',
    'meeting.setSpeakerEnrolledProfile',
    // Every calendar mutation either reaches Google (RSVP, create, move,
    // delete, refresh) or manages an account the demo's single local one
    // stands in for. The seeded week is read-only, as a demo calendar should
    // be.
    'calendar.disconnect',
    'calendar.refreshNow',
    'calendar.rsvp',
    'calendar.createEvent',
    'calendar.moveEvent',
    'calendar.deleteEvent',
    'calendar.linkMeetingToEvent',
    'calendar.unlinkMeeting',
    // A workspace's Connect choice decides where its members sign in and
    // which pins it trusts. A demo signs nobody in.
    'workspaceConnect.set',
    'workspaceConnect.confirmPins',
  };

  /// The reviewed watch-query snapshot. See [reviewedWatchQueries].
  ///
  /// Every name here is either workspace-scoped (the membership gate is the
  /// boundary) or individually gated/caller-scoped: `server_settings.watch`
  /// refuses everyone but the operator inside its handler, `newsfeed.watch*`
  /// streams only the caller's own feeds, `pairing.watchOwn` only the caller's
  /// invites, and the cross-workspace `*.watchAll` streams are filtered
  /// per-subscriber to the caller's workspaces.
  /// Watch queries deliberately refused.
  static const Set<String> defaultDeniedWatchQueries = {
    // Chat transports are never connected on a demo, so these stream link
    // sets, link claims and ticket drafts that cannot exist.
    'chat.watchPendingUserLink',
    'chat.watchTicketDrafts',
    'chat.watchUserLinks',
    // A demo runs no environments, so these stream state that can't exist.
    'environment.watch',
    'environment.watchLogs',
    'environment.watchRuns',
    // A demo prepares no worktrees, so there is no output to follow.
    'messaging.watchSpaceProvisioningLog',
  };

  /// The reviewed snapshot of every watch query a demo visitor may subscribe
  /// to. See [reviewedWatchQueries]; the ratchet fails on an unlisted name.
  static const Set<String> defaultReviewedWatchQueries = {
    // Surfaces whose OPS are denied but whose read-only stream still has to
    // render, so the screen shows an honest empty state instead of red text.
    // Each is workspace-scoped and database-only.
    'evals.watchSuites',
    'evals.watchRunsForSuite',
    'evals.watchGoldens',
    'evals.watchRecordings',
    // Skill-evaluation campaigns: read through the service's own read
    // authorization (workspace + repo access); launching stays denied.
    'evals.watchCampaign',
    'evals.watchCampaignsForSkill',
    // Read-only fleet panel. Mutations stay under the denied `fleet.` prefix.
    // Workers are the shared fictional rows (plus the host's own local
    // worker); jobs and placements are filtered to the caller's workspace.
    'fleet.watchWorkers',
    'fleet.watchJobs',
    'fleet.watchPlacements',
    // Local, generated server-side from workspace state.
    'soundscape.watchScene',
    // The dashboard's weather widget. Fetching is disabled in demo mode, so
    // this streams whatever state exists — which is nothing, rendered as the
    // widget's own empty state.
    'weather.watchCurrent',
    'action_policy.watchForWorkspace',
    'activity.watchForEntity',
    'agentGoalRuns.watchForConversation',
    // A conversation's waiting wakes: workspace-scoped, database-only, and
    // empty on a demo (nothing produces wakes there).
    'wakes.watchForConversation',
    // The asks an agent waits on in a conversation: workspace-scoped,
    // database-only, and empty on a demo.
    'peerAsks.watchForConversation',
    // Improvement proposals: workspace-scoped, database-only, filtered per
    // subscriber by the space gate, and empty on a demo.
    'improvements.watchForWorkspace',
    // Wake rules: workspace-scoped, database-only, and empty on a demo.
    'wakeRules.watchForConversation',
    'wakeRules.watchForWorkspace',
    // Workspace DB stream of durable goals; each emission drops spaces whose
    // repository grants restrict the subscriber before serializing goal text.
    'agentGoalRuns.watchForWorkspace',
    'agent_run_log.watchActiveByConversation',
    'agent_run_log.watchActiveBySpace',
    'agent_run_log.watchActiveByWorkspace',
    'agent_run_log.watchByAgent',
    'agent_run_log.watchByConversation',
    'agent_run_log.watchBySpace',
    'agent_run_log.watchRecent',
    'agent_run_log.watchRunTranscript',
    'agent_working_memory.watchByAgent',
    'agent_working_memory.watchByWorkspace',
    'agents.watchAll',
    'agents.watchForWorkspace',
    'approvals.watchForWorkspace',
    'autonomy.watchForSpace',
    'calendar.watchAccounts',
    'calendar.watchEventById',
    'calendar.watchEventsInRange',
    'calendar.watchSources',
    'codeServer.watchDirtyState',
    'codeServer.watchOpenRequests',
    'confirmation.watchPending',
    // Runs parked on a credential — always empty on a demo (no real dispatch),
    // and filtered per subscriber to the caller's own workspaces like the
    // approvals stream beside it. Reviewed so the always-mounted overlay
    // subscribes to an empty stream instead of erroring.
    'credential_gate.watchBlocked',
    'conversation.watchForSpace',
    'conversation.watchThreadSummaries',
    // In-memory titling flags; a demo never runs the titling pass, so the
    // tabs subscribe to an always-empty set instead of erroring.
    'conversation.watchTitleGenerating',
    // Workspace DB rows of this subscriber's own conversation cursors only;
    // no other visitor's read history is returned.
    'conversation_read.watchUserReads',
    'dictation.watchPartials',
    'goals.watchForWorkspace',
    'invites.watchForWorkspace',
    'isolated_repo.watchForWorkspace',
    'meeting.watchActionItemStats',
    'meeting.watchActionItems',
    'meeting.watchByWorkspace',
    'meeting.watchDecisionCounts',
    'meeting.watchDecisions',
    // The words of a recording in progress, held in memory and behind the
    // meeting's view grant. A demo records nothing, so its stream is empty.
    'meeting.watchLiveText',
    'meeting.watchSegments',
    'meeting.watchSpeakers',
    'members.watchForWorkspace',
    // Both workspace-scoped and role-gated (member / admin floors), reading
    // only rows from the visitor's own workspace database.
    'roles.watchForWorkspace',
    'audit.watchRecent',
    // The audit log narrows itself per frame: the visitor's own admin
    // workspaces, and the server trail only for the operator.
    'audit.watchLog',
    // `terminal.output`/`terminal.titles` are built only under
    // `if (terminals != null)` — a demo wires no terminal port, so they are
    // never in its registry at all. Listed so the ratchet knows they were
    // LOOKED at, not because a visitor can reach them.
    'terminal.output',
    'terminal.titles',
    'memory_access_grant.watchByWorkspace',
    'memory_domain.watchForWorkspace',
    'memory_fact.watchForWorkspace',
    'memory_policy.watchForWorkspace',
    'messaging.watchConversationTokens',
    'messaging.watchUserPromptHistory',
    'messaging.watchMessages',
    'messaging.watchMessagesWindow',
    'messaging.watchMessagesRange',
    'messaging.watchParticipants',
    'messaging.watchSpaceActivity',
    'messaging.watchSpaceMessages',
    'messaging.watchSpaces',
    'messaging.watchSpaceFolders',
    'messaging.watchSpaceTurns',
    'newsfeed.watchArticles',
    'newsfeed.watchFeeds',
    'notes.watchForSpace',
    'notifications.watch',
    'notifications.watchItemStates',
    'notifications.watchReadMark',
    'orchestration.watchById',
    'orchestration.watchForWorkspace',
    'orchestration.watchRevisions',
    'pairing.watchOwn',
    'pipeline_run.watchAll',
    'pipeline_run.watchCounts',
    'pipeline_run.watchForWorkspace',
    'pipeline_run.watchRun',
    'pipeline_run.watchStepRunsForPipeline',
    'pipeline.watchForWorkspace',
    'pipeline_trigger.watchForWorkspace',
    'plan.watchById',
    'plan.watchForWorkspace',
    'playbook.watchForWorkspace',
    'pr.watchForSpaceBranches',
    'pr.watchNeedsMyReviewCount',
    'pr.watchOpenForWorkspace',
    'pr.watchRepoAccessForWorkspace',
    'pr_lifecycle.watchByWorkspace',
    'pr_review.watchCheckRuns',
    'pr_review.watchCommitFiles',
    'pr_review.watchCommitStatuses',
    'pr_review.watchCommits',
    'pr_review.watchDiff',
    'pr_review.watchFileContent',
    'pr_review.watchFiles',
    'pr_review.watchIssueComments',
    'pr_review.watchPullRequest',
    'pr_review.watchReviewComments',
    'pr_review.watchReviewers',
    'pr_review.watchReviews',
    'pr_review.watchTimelineEvents',
    'presence.watch',
    'prefs.watchOwn',
    'project.watchForWorkspace',
    'provider_policy.watchForWorkspace',
    // Workspace DB rows of live unanswered questions only. Each emission is
    // filtered to a live asker and the subscriber's per-space repo grants;
    // subscribing never resumes or starts an agent.
    'questions.watchPending',
    'reactions.watchForSpace',
    'repos.watchAll',
    'review_space.watchAllBySpace',
    'review_space.watchByPr',
    'review_space.watchBySpace',
    'review_space.watchByWorkspace',
    'review_studio.watchAxisResults',
    'review_studio.watchCohorts',
    'review_studio.watchContractDiffs',
    'review_studio.watchDependencyDiffs',
    'review_studio.watchVisualDiffs',
    'rig.watchPorts',
    'rig.watchSessions',
    'terminal.watchPorts',
    'server_settings.watch',
    // Install-wide telemetry decision; carries no workspace data and is
    // read-only on this lane.
    // The take-over marker of one owned space (read-only, like
    // `takeover.status`).
    'takeover.watch',
    'telemetry.watch',
    'team.watchMembersOf',
    'team.watchTeamsForWorkspace',
    'ticket_link.watchForTicket',
    'ticket_sync_config.watchForWorkspace',
    'ticket_sync_log.watchForWorkspace',
    'tickets.watchCollaborators',
    'tickets.watchForWorkspace',
    'todos.watch',
    'todos.watchGoal',
    'users.watchAll',
    'voice_profile.watchForWorkspace',
    'workProduct.watchById',
    'workProduct.watchForSpace',
    'documents.watchList',
    'documents.watchOne',
    'rebac.watchGrants',
    'workspace.watchAll',
    'workspace.watchReposForWorkspace',
    'workspace_settings.watchForWorkspace',
  };

  /// Catalog ops that declare [ActionClass.processSpawn] because a real host
  /// can later execute what they save.
  ///
  /// A demo admits them anyway. The engine, trigger dispatcher, scheduler and
  /// inbound webhook handler are unwired, and `pipeline.upsert`
  /// refuses `pipeline.bashScript` when the catalog is built with
  /// `rejectBashNodes`. Only [ActionClass.processSpawn] is ignored; any other
  /// forbidden class still refuses the op.
  static const Set<String> executionClassExempt = {
    'pipeline.upsert',
    'pipeline_trigger.insert',
    'pipeline_trigger.update',
  };

  /// Whether [op] may be reached by a demo visitor.
  bool admits(RepoOp op) {
    if (deniedMutations.contains(op.name)) {
      return false;
    }
    if (!prefixExceptions.contains(op.name) &&
        deniedPrefixes.any(op.name.startsWith)) {
      return false;
    }
    final classes = executionClassExempt.contains(op.name)
        ? op.actionClasses.where((c) => c != ActionClass.processSpawn)
        : op.actionClasses;
    if (classes.any(forbiddenClasses.contains)) {
      return false;
    }
    if (op.kind == RepoOpKind.read) {
      return !deniedReads.contains(op.name);
    }
    // Default-deny for everything that mutates.
    return allowedMutations.contains(op.name);
  }

  /// Returns [registry] narrowed to the ops this profile admits.
  ///
  /// Rebuilding the registry (rather than filtering at dispatch time) means a
  /// refused op is genuinely absent: `lookup` returns null and the dispatcher
  /// answers `opUnknown`, exactly as it does for an op that was never built.
  RepoOpRegistry lockdown(RepoOpRegistry registry) => RepoOpRegistry([
    for (final op in registry.ops)
      if (admits(op)) op,
  ], catalogVersion: registry.catalogVersion);

  /// Returns [registry] narrowed to the watch queries this profile reviewed.
  ///
  /// The subscription lane's counterpart of [lockdown]: an unreviewed watch is
  /// absent, so `sub/subscribe` answers for it exactly as it does for a watch
  /// that was never built.
  WatchQueryRegistry lockdownWatch(WatchQueryRegistry registry) =>
      WatchQueryRegistry([
        for (final query in registry.queries)
          if (reviewedWatchQueries.contains(query.name)) query,
      ]);
}
