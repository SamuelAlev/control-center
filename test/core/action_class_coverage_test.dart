import 'dart:io';

import 'package:cc_domain/features/dispatch/domain/modes/read_only_run_profile.dart';
import 'package:cc_harness/tools.dart' show ActionClass;
import 'package:test/test.dart';

/// ActionClass ratchet: every harness/MCP tool's effective `actionClasses`
/// must exactly match a curated `expected` entry, and disk ↔ expected stay
/// 1:1 so a new mutating tool cannot ship undeclared. Under-declaring is a
/// silent security hole; when in doubt include the effect. Source-level grep.
void main() {
  final root = _repoRoot();

  // ---------------------------------------------------------------------------
  // Curated source of truth. Sets are the ActionClass ENUM MEMBER NAMES (which
  // equal their wire strings). Empty set = inherits the base default and adds
  // no extra effect. A human reviews every change to these two maps.
  // ---------------------------------------------------------------------------

  // Harness tools. The empty-set entries are read-tier (default {}); the
  // non-empty entries are either a write/exec default or an explicit override.
  const expectedHarness = <String, Set<String>>{
    // Overrides (worst case exceeds the tier default):
    'apply_patch': {'fileWriteOutsideWorktree', 'fileDelete'},
    'web_fetch': {'networkEgress'},
    'web_search': {'networkEgress'},
    // Tier defaults (no override):
    'bash': {'processSpawn'}, // exec; command policy refines per-command
    'write': {'fileWriteOutsideWorktree'}, // write tier
    'edit': {'fileWriteOutsideWorktree'}, // write tier
    'read': <String>{}, // read tier
    'search': <String>{},
    'search_files': <String>{},
    'find': <String>{},
    'task': <String>{}, // spawns an in-process subagent loop, not a process
    'checkpoint': <String>{},
    'rewind': <String>{},
    'compact': <String>{}, // loop-handled; folds the run's own context
    // Background commands. `bash_output` is exec tier only to follow `bash`
    // onto the surface; it reads, so it has no class. `bash_kill` stops a
    // process the run started, the process effect `bash` itself carries.
    'bash_output': <String>{},
    'bash_kill': {'processSpawn'},
    // Commits a change another tool staged. Write tier and a plain file write:
    // it rewrites whole files but never removes one, so `fileDelete` would
    // overstate it.
    'resolve': {'fileWriteOutsideWorktree'},
    // Vibe mode's director verbs. Read tier and no effect class, for the same
    // reason `task` has none: they start an in-process subagent LOOP, not a
    // process, and the gate belongs on the worker's own tools where the edit
    // actually happens.
    'vibe_spawn': <String>{},
    'vibe_send': <String>{},
    'vibe_wait': <String>{},
    'vibe_kill': <String>{},
    'vibe_list': <String>{},
    // Code mode: the interpreter has no effect of its own. Every effect a
    // script has is a nested call, gated under that tool's own name and
    // classes, so a class here would only double-gate (or, worse, stand in
    // for) the real check.
    'repl': <String>{},
  };

  // MCP tools. Non-empty entries are mutating tools whose worst case reaches an
  // external/dangerous effect; every other tool is a pure read/query or a
  // local-DB-only write (neither is an ActionClass) and inherits the {} default.
  const expectedMcp = <String, Set<String>>{
    // Code mode, for runs on the MCP lane: no effect of its own; each nested
    // call goes through the dispatcher's gates under its own name.
    'repl': <String>{},
    // --- Publishing / dispatch / external network ---
    'publish_review_to_github': {'prPublish'},
    // Opens a pull request on the server as the run's requester; the shell's
    // `gh pr create` is refused (the run's token cannot open one).
    'open_pull_request': {'prCreate'},
    // Comments on the run's own pull request on the server, as the bot; the
    // run's token is read-only, so `gh pr comment` is refused.
    'comment_on_pull_request': {'prPublish'},
    // Retitles or rewrites the description of the run's own open pull
    // request on the server, as its requester; `gh pr edit` is refused.
    'update_pull_request': {'prPublish'},
    'start_ai_review': {'processSpawn'}, // starts the pr_review pipeline
    'dispatch_reviewers': {'processSpawn'}, // spawns reviewer subagents
    'install_skill': {
      'packageInstall',
      'networkEgress',
    }, // fetches + installs from GitHub
    'update_skill': {
      'packageInstall',
      'networkEgress',
    }, // re-fetches + re-installs from GitHub
    'refresh_feeds': {'networkEgress'}, // fetches RSS over HTTP
    // --- Enclosures (rigs) ---
    // Driving a rig is enclosure control and may spawn a host process with
    // network access. The Android and iOS tools also install caller-built app
    // bundles.
    'computer_use': {'enclosureControl', 'networkEgress', 'processSpawn'},
    'browser_use': {'enclosureControl', 'networkEgress', 'processSpawn'},
    'mobile_use': {
      'enclosureControl',
      'networkEgress',
      'processSpawn',
      'packageInstall',
    },
    'ios_use': {
      'enclosureControl',
      'networkEgress',
      'processSpawn',
      'packageInstall',
    },
    // Not an enclosure: the app runs on the host with the user's access, so a
    // click reaches whatever the app reaches. Wider than the VM tools on
    // purpose, with no allowlist bounding its network or files.
    'app_use': {
      'enclosureControl',
      'networkEgress',
      'processSpawn',
      'fileWriteOutsideWorktree',
      'fileDelete',
    },
    'rig_close': {'enclosureControl'}, // destroys a machine
    'rig_list': <String>{}, // read-only
    'rig_open': {'enclosureControl', 'networkEgress', 'processSpawn'},
    'rig_open_device': {
      'enclosureControl',
      'networkEgress',
      'processSpawn',
      'hostExecution',
    },
    'rig_park': {'enclosureControl'},
    'rig_resume': {'enclosureControl'},
    'rig_exec': {
      'enclosureControl',
      'processSpawn',
      'packageInstall',
      'networkEgress',
    },
    'rig_files': {'enclosureControl'},
    'rig_ports': {'enclosureControl', 'networkEgress'},
    'rig_record': {'enclosureControl'},
    // Control Center itself, as the person the run acts for. Every write
    // asks that person or an admin; deleting always does.
    'get_space': <String>{}, // read-only
    'list_runs': <String>{}, // read-only
    'show_in_app': <String>{}, // resolves a page to a link, changes nothing
    // Pipelines and schedules, as the person the run acts for.
    'list_pipelines': <String>{}, // read-only
    'get_pipeline': <String>{}, // read-only
    'validate_pipeline': <String>{}, // read-only
    'list_pipeline_runs': <String>{}, // read-only
    'get_pipeline_run': <String>{}, // read-only
    'list_schedules': <String>{}, // read-only
    'save_pipeline': {'automationChange'},
    'enable_pipeline': {'automationChange'},
    'save_pipeline_trigger': {'automationChange'},
    'arm_pipeline_trigger': {'automationChange'},
    'save_schedule': {'automationChange'},
    'disable_pipeline': {'controlPlaneWrite'},
    'disarm_pipeline_trigger': {'controlPlaneWrite'},
    'cancel_pipeline_run': {'controlPlaneWrite'},
    'pause_schedule': {'controlPlaneWrite'},
    'delete_pipeline': {'controlPlaneDelete'},
    'delete_pipeline_trigger': {'controlPlaneDelete'},
    'delete_pipeline_run': {'controlPlaneDelete'},
    'delete_schedule': {'controlPlaneDelete'},
    'start_pipeline': {'runStart', 'processSpawn'},
    'retry_pipeline_run': {'runStart', 'processSpawn'},
    'create_space': {'controlPlaneWrite'},
    'update_space': {'controlPlaneWrite'},
    'share_space': {'controlPlaneWrite'},
    'delete_space': {'controlPlaneDelete'},
    'create_conversation': {'controlPlaneWrite'},
    'update_conversation': {'controlPlaneWrite'},
    'stop_run': {'controlPlaneWrite'},
    'pause_run': {'controlPlaneWrite'},
    'resume_run': {'runStart'}, // the run spends again
    'message_agent_in_space': {'runStart', 'processSpawn'},
    // Environments: lifecycle runs commands on the host and controls Docker or
    // a VM; exec and tasks run code; status and logs only read.
    'environment_status': <String>{},
    'environment_logs': <String>{},
    'environment_up': {'enclosureControl', 'hostExecution', 'processSpawn'},
    'environment_down': {'enclosureControl', 'hostExecution', 'processSpawn'},
    'environment_reset': {'enclosureControl', 'hostExecution', 'processSpawn'},
    'environment_destroy': {
      'enclosureControl',
      'hostExecution',
      'processSpawn',
    },
    'environment_restart': {
      'enclosureControl',
      'hostExecution',
      'processSpawn',
    },
    'environment_exec': {'hostExecution', 'processSpawn'},
    'environment_run_task': {'hostExecution', 'networkEgress', 'processSpawn'},
    'environment_launch_app': {'hostExecution', 'processSpawn'},
    'environment_stop_app': {'hostExecution', 'processSpawn'},
    'ask_user': <String>{}, // blocks on an answer; writes nothing
    // --- Workspace structure (create/mutate repos/spaces/agents/workspaces) ---
    'send_to_agent': {
      'workspaceMutation',
      'processSpawn',
    }, // may create DM space + dispatch
    'ask_agent': {
      'workspaceMutation',
      'processSpawn',
    }, // may create DM space + dispatch
    'consult_agent': {'processSpawn'}, // dispatches the specialist
    // --- Skill files on disk (outside the worktree) ---
    'create_skill': {'fileWriteOutsideWorktree'},
    'pin_skill': {'fileWriteOutsideWorktree'},

    // --- Ticket writes: propagate to external vendors via the sync path and
    //     some dispatch agents. See MultiVendorTicketSyncCoordinator +
    //     TeamRoutingService. ---
    'create_ticket': {'vendorSyncWrite'},
    'update_ticket': {'vendorSyncWrite'},
    'close_ticket': {'vendorSyncWrite'},
    'fail_ticket': {'vendorSyncWrite'},
    'delegate_ticket': {'vendorSyncWrite'},
    'delegate_task': {'vendorSyncWrite'},
    'ticket_relation': {
      'vendorSyncWrite',
    }, // relation writes sync to the vendor
    'assign_ticket': {
      'vendorSyncWrite',
      'processSpawn',
    }, // vendor assign + team-leader dispatch
    'reassign_ticket': {'vendorSyncWrite', 'processSpawn'},
    'comment_on_ticket': {
      'processSpawn',
    }, // sendAndDispatch: @mentions dispatch agents
    'propose_orchestration': {
      'vendorSyncWrite',
    }, // blocks the anchor ticket (status change)
    'run_playbook': {'vendorSyncWrite'}, // delegates to propose_orchestration
    // --- Everything below inherits the {} default: pure read/query, or a
    //     local-DB / messaging / in-memory write with no ActionClass effect. ---
    'add_review_diagram': <String>{},
    'add_review_node': <String>{},
    'add_ticket_collaborator': <String>{},
    'agent_activity': <String>{},
    'agent_heartbeat': <String>{},
    'code_callees': <String>{},
    'code_callers': <String>{},
    'code_impact': <String>{},
    'code_symbol': <String>{},
    'comment_approval': <String>{},
    // Records a claim on the caller's own durable goal (one local-DB write:
    // `hold: verifying` and the claim). It closes nothing and starts nothing
    // itself; the server's verification runs when the segment ends.
    'complete_goal': <String>{},
    'confirm_review_node': <String>{},
    'consolidate_memory': <String>{},
    'create_approval': <String>{},
    // Workspace Documents & Zanzibar ReBAC: local SQLite rows only, no
    // external vendor/host/process side effects; access controlled per call.
    'create_document': <String>{},
    'create_goal': <String>{},
    'create_playbook': <String>{},
    'create_work_product': <String>{},
    'decide_approval': <String>{},
    'delete_document': <String>{},
    'dismiss_review_node': <String>{},
    'edit_document': <String>{},
    'exit_plan_mode': <String>{},
    'finalize_review': <String>{}, // posts summary; does NOT publish to GitHub
    'get_article': <String>{},
    // Artifacts (block documents): one local `work_products` row + one
    // space message. No filesystem, no process, no external system — the
    // same effect profile as `send_space_message`, which is why they are
    // allowed in every conversation mode.
    'get_artifact': <String>{},
    'get_messages': <String>{},
    'get_space_notes': <String>{}, // read: returns a space's notes
    'get_my_notes': <String>{},
    'get_org_chart': <String>{},
    'get_ticket': <String>{},
    'get_work_product': <String>{},
    'goal_status': <String>{}, // read: the caller's own goal and its wakes
    'harmonize_memory': <String>{},
    'list_agent_presence': <String>{},
    'list_agents': <String>{},
    'list_approvals': <String>{},
    'list_articles': <String>{},
    'list_artifacts': <String>{},
    'list_documents': <String>{},
    'list_spaces': <String>{},
    'list_space_folders': <String>{},
    'list_feeds': <String>{},
    'list_goals': <String>{},
    'list_memory_conflicts': <String>{},
    'list_memory_domains': <String>{},
    'list_policies': <String>{},
    'list_repos': <String>{},
    'list_runtime_health': <String>{},
    'list_skill_updates':
        <String>{}, // read: checks upstream refs, writes nothing
    'list_skills': <String>{},
    'list_ticket_relations': <String>{},
    'list_tickets': <String>{},
    'list_wakes': <String>{}, // read: the caller's own rules, wakes and asks
    'list_work_products': <String>{},
    'list_workspaces': <String>{},
    'preview_trigger': <String>{}, // dry-run, read-only
    'propose_fact': <String>{},
    'propose_policy': <String>{},
    'publish_artifact': <String>{},
    'read_document': <String>{},
    'record_observation': <String>{},
    'record_team_activity': <String>{},
    'remember': <String>{},
    // Reads a confined workspace file and stores previews in the blob store.
    // It runs only the bundled media helpers (FFmpeg, PDFium) with
    // server-built arguments, never an agent-chosen command.
    'render_media': <String>{},
    'request_peer_review': <String>{}, // posts a message; does NOT dispatch
    'resolve_review_node': <String>{},
    'revise_artifact': <String>{},
    'save_work_product_revision': <String>{},
    'search_code': <String>{},
    'search_memory': <String>{},
    'send_message': <String>{},
    'set_article_read': <String>{},
    'set_article_saved': <String>{},
    'set_cohort_summary': <String>{},
    'stack_checkout': <String>{},
    'stack_cut': <String>{},
    'stack_publish': {'gitPush', 'prCreate'},
    'stack_status': <String>{},
    'submit_output': <String>{},
    'submit_plan': <String>{},
    'submit_reviewer_verdict': <String>{},
    'supersede_fact': <String>{},
    'supersede_policy': <String>{},
    'ticket_pr_link':
        <String>{}, // local ticket.linkedPrIds mutate, no vendor event
    'todo_read': <String>{},
    'todo_write': <String>{},
    'update_goal_progress': <String>{},
    'update_space_notes': <String>{}, // edits a space's free-text notes field
    // Folder rows, filing tuples and the person's own arrangement preference.
    'organize_space_folders': <String>{},
    'update_my_notes': <String>{},
    'verify_skills':
        <String>{}, // reads + hashes on-disk skills, writes nothing
    // Schedules a later run of the caller itself in its own conversation
    // (one local-DB rule row and its pending wake); the run it starts is
    // checked under its own tools.
    'wake_me': <String>{},
    // Cancels the caller's own rule or wake (local-DB state moves only).
    'cancel_wake': <String>{},
  };

  test('harness tools declare exactly their curated ActionClass sets', () {
    // PRD 26: the built-in tools live in cc_harness_runtime; only the
    // CC-coupled apply_patch (Edit/FileEditService) stays in cc_infra.
    final declared =
        _scanTools(
            dir: '${root.path}/packages/cc_harness_runtime/lib/src/tools',
            base: 'HarnessTool',
          )
          ..addAll(
            _scanTools(
              dir: '${root.path}/packages/cc_infra/lib/src/harness/tools',
              base: 'HarnessTool',
            ),
          )
          // Code mode's `repl` sits beside the registry builder, not under
          // `tools/`: it is built per run with that run's tools.
          ..addAll(
            _scanTools(
              dir: '${root.path}/packages/cc_infra/lib/src/harness',
              base: 'HarnessTool',
              only: const {'repl_tool.dart'},
            ),
          );
    expect(declared, contains('repl'), reason: 'the harness repl was not seen');
    _assertMatches(declared, expectedHarness, scope: 'harness');
  });

  test('MCP tools declare exactly their curated ActionClass sets', () {
    final declared = _scanTools(
      dir: '${root.path}/packages/cc_mcp/lib/src/tools',
      base: 'McpTool',
      // `McpScopedTool` (the base of the tools that read the caller's
      // attested scope) lives beside the tools directory, not in it.
      intermediateDirs: ['${root.path}/packages/cc_mcp/lib/src'],
    );
    expect(
      declared.keys,
      containsAll(['ask_user', 'repl']),
      reason: 'tools on McpScopedTool were not seen',
    );
    _assertMatches(declared, expectedMcp, scope: 'MCP');
  });

  // A read-only run (a goal's review, an improvement review) calls only what
  // changes nothing. Every tool is decided for it: admitted as a read,
  // refused by one of its classes, or listed as a state change. A new tool
  // fails here until someone decides it.
  test('every tool is decided for a read-only run', () {
    final declared = {
      ..._scanTools(
        dir: '${root.path}/packages/cc_harness_runtime/lib/src/tools',
        base: 'HarnessTool',
      ),
      ..._scanTools(
        dir: '${root.path}/packages/cc_infra/lib/src/harness/tools',
        base: 'HarnessTool',
      ),
      ..._scanTools(
        dir: '${root.path}/packages/cc_infra/lib/src/harness',
        base: 'HarnessTool',
        only: const {'repl_tool.dart'},
      ),
      ..._scanTools(
        dir: '${root.path}/packages/cc_mcp/lib/src/tools',
        base: 'McpTool',
        intermediateDirs: ['${root.path}/packages/cc_mcp/lib/src'],
      ),
    };
    Set<ActionClass> classesOf(Set<String> wires) => {
      for (final w in wires) ActionClass.fromWire(w)!,
    };
    final undecided = [
      for (final e in declared.entries)
        if (!ReadOnlyRunProfile.decides(e.key, classesOf(e.value))) e.key,
    ]..sort();
    expect(
      undecided,
      isEmpty,
      reason:
          'These tools are neither a read nor refused for a read-only run: '
          '$undecided. Add each to ReadOnlyRunProfile.readTools when it '
          'changes nothing, or to stateTools when it changes anything.',
    );
    final readWithDeniedClass = [
      for (final e in declared.entries)
        if (ReadOnlyRunProfile.readTools.contains(e.key) &&
            classesOf(e.value).any(ReadOnlyRunProfile.deniedClasses.contains))
          e.key,
    ];
    expect(
      readWithDeniedClass,
      isEmpty,
      reason: 'A read tool may not carry a class that changes state.',
    );
    // Names the profile decides that no scanned tool has: the loop's own
    // tools (no HarnessTool class) and nothing else.
    const loopTools = {
      'search_tools',
      'list_my_tools',
      'search_tool_bm25',
      'read_output',
    };
    final stale = [
      for (final name in {
        ...ReadOnlyRunProfile.readTools,
        ...ReadOnlyRunProfile.stateTools,
      })
        if (!declared.containsKey(name) && !loopTools.contains(name)) name,
    ]..sort();
    expect(stale, isEmpty, reason: 'Decided tools that no longer exist.');
  });

  // RepoOps share the same guardrail store. Ratchet: (1) every op that
  // declares classes matches a curated map both ways; (2) every mutating op
  // in an effect-family prefix must declare at least one class.

  // Curated source of truth for the RPC catalog, same contract as the tool
  // maps above: a human reviews every change.
  const expectedRepoOps = <String, Set<String>>{
    // Environments run the definition's commands on the host as the server's
    // OS user. Definitions are operator-level code.
    'environments.setDefinition': {'processSpawn'},
    'environments.deleteDefinition': {'processSpawn'},
    'environments.approveSource': {'processSpawn'},
    // Configured MCP servers: a saved (owner) or approved stdio server is a
    // command the server starts on the host as its OS user.
    'mcpServers.save': {'processSpawn'},
    // A skill proposal's campaign launches a skill evaluation: the same
    // evaluation runs and model calls as `evals.startSkillCampaign`.
    'improvements.startCampaign': {'networkEgress', 'processSpawn'},
    'mcpServers.approve': {'processSpawn'},
    'environments.testDefinition': {
      'enclosureControl',
      'hostExecution',
      'processSpawn',
    },
    'environment.ensure': {'enclosureControl', 'hostExecution', 'processSpawn'},
    'environment.down': {'enclosureControl', 'hostExecution', 'processSpawn'},
    'environment.reset': {'enclosureControl', 'hostExecution', 'processSpawn'},
    'environment.refresh': {
      'enclosureControl',
      'hostExecution',
      'processSpawn',
    },
    'environment.destroy': {
      'enclosureControl',
      'hostExecution',
      'processSpawn',
    },
    'environment.exec': {'hostExecution', 'processSpawn'},
    'environment.restartProcess': {
      'enclosureControl',
      'hostExecution',
      'processSpawn',
    },
    'environment.stopProcess': {
      'enclosureControl',
      'hostExecution',
      'processSpawn',
    },
    'environment.launchApp': {'hostExecution', 'processSpawn'},
    'environment.stopApp': {'hostExecution', 'processSpawn'},
    'environment.runTask': {'hostExecution', 'networkEgress', 'processSpawn'},
    // Enclosures: booting spawns a hypervisor, driving one is enclosure
    // control, and the guest reaches the network through the egress proxy.
    'rig.open': {'enclosureControl', 'processSpawn'},
    'rig.restartUnrestricted': {
      'enclosureControl',
      'networkEgress',
      'processSpawn',
    },
    'rig.act': {'enclosureControl'},
    'rig.takeControl': {'enclosureControl'},
    'rig.releaseControl': {'enclosureControl'},
    'rig.destroy': {'enclosureControl'},
    'rig.downloadImage': {'networkEgress', 'packageInstall'},
    'rig.importImage': {'packageInstall'},
    'rig.removeImage': {'fileDelete'},
    // Enclosure ports: each one reconfigures a host listener or the name that
    // reaches it. `setPortsAutoForward` stands in for an unbounded number of
    // `addPort`s, which is why it is not exempt for being a toggle.
    'rig.addPort': {'networkEgress'},
    'rig.removePort': {'networkEgress'},
    'rig.setPortLan': {'networkEgress'},
    'rig.setPortDomain': {'networkEgress'},
    'rig.setPortsAutoForward': {'networkEgress'},
    'terminal.addPort': {'networkEgress'},
    'terminal.removePort': {'networkEgress'},
    'terminal.setPortLan': {'networkEgress'},
    'terminal.setPortDomain': {'networkEgress'},
    'terminal.setPortsAutoForward': {'networkEgress'},
    // Git plumbing on the operator's own repositories.
    'worktree.commitAndPush': {'gitCommit', 'gitPush'},
    'worktree.publishBranch': {'gitPush'},
    'stack.publish': {'gitPush', 'prCreate'},
    'worktree.syncBranch': {'networkEgress', 'gitPush'},
    'worktree.syncToPrHead': {'networkEgress'}, // fetches before it checks out
    // The Source Control menu's git actions (catalog/worktree_git_ops.dart).
    // Merge, rebase, a merging pull and an annotated tag write git objects
    // under the acting person's identity.
    'worktree.fetch': {'networkEgress'},
    'worktree.pull': {'networkEgress', 'gitCommit'},
    'worktree.mergeBranch': {'gitCommit'},
    'worktree.rebaseBranch': {'gitCommit'},
    'worktree.createTag': {'gitCommit'},
    'worktree.deleteRemoteBranch': {'networkEgress', 'gitPush'},
    'worktree.deleteRemoteTag': {'networkEgress', 'gitPush'},
    // Files outside any worktree (agent/skill definitions on disk).
    'fs.writeAgentFile': {'fileWriteOutsideWorktree'},
    // The rest of the on-disk layout surface. Every one of these writes on the
    // HOST filesystem, outside any conversation worktree — which is exactly
    // what `fileWriteOutsideWorktree` names.
    'fs.ensureAgentDir': {'fileWriteOutsideWorktree'},
    'fs.ensureDir': {'fileWriteOutsideWorktree'},
    'fs.ensureSpaceDir': {'fileWriteOutsideWorktree'},
    'fs.ensureWorkspaceDirs': {'fileWriteOutsideWorktree'},
    'fs.persistLogo': {'fileWriteOutsideWorktree'},
    'fs.persistLogoBytes': {'fileWriteOutsideWorktree'},
    'fs.writeString': {'fileWriteOutsideWorktree'},
    'fs.syncAgentSkillLinks': {'fileWriteOutsideWorktree'},
    // A PTY on the host. `write` is not a lesser act than `spawn`: writing to
    // a live shell IS executing commands in it.
    'terminal.spawn': {'processSpawn'},
    'terminal.write': {'processSpawn'},
    'terminal.kill': {'processSpawn'},
    // Signals an agent's shell command tree on the host — process control of
    // the same class as ending a terminal.
    'process.killAgentShell': {'processSpawn'},
    // Launches (or reuses) a code-server process for the space.
    'codeServer.open': {'processSpawn'},
    'codeServer.warm': {'processSpawn'},
    // Launches a GUI editor on the host against one conversation worktree,
    // or a PR's (which it provisions first).
    'ide.openSpaceWorktree': {'processSpawn'},
    'ide.openPrInEditor': {'processSpawn'},
    'fs.deleteAgentDir': {'fileDelete'},
    'fs.writeSkillFile': {'fileWriteOutsideWorktree'},
    'fs.deleteSkillDir': {'fileDelete'},
    'skills.saveLocal': {'fileWriteOutsideWorktree'},
    // Skill sources: an install/update fetches from GitHub and writes skill
    // content into the workspace's skills dir (same family as the MCP
    // install_skill tool).
    'skills.sourceInstall': {'packageInstall', 'networkEgress'},
    'skills.updateSkill': {'packageInstall', 'networkEgress'},
    // Forge writes.
    'pr_lifecycle.publish': {'prCreate'},
    'pr_review.publishReview': {'prPublish'},
    'pr_review.commentFindings': {'prPublish'},
    // Marking a draft ready notifies its reviewers on the forge; the reverse
    // direction rides the same op.
    'pr_review.setPullRequestDraft': {'prPublish'},
    // Review Hub: both ops dispatch agent runs on the host.
    'review_hub.start': {'processSpawn'},
    // An agent run on the host resolving a PR's merge conflicts.
    'pr_review.fixMergeConflicts': {'processSpawn'},
    // Pipeline execution: start/retry spawn bash (and other step bodies);
    // cancel/kill interrupt a live process. Pipeline upsert and trigger
    // writes schedule that spawn by proxy, the same claim as
    // `environments.setDefinition`. Plan/orchestration approve is the same engine
    // reached through another door.
    'pipeline.start': {'processSpawn'},
    'pipeline.cancel': {'processSpawn'},
    'pipeline.retry': {'processSpawn'},
    'pipeline.killStep': {'processSpawn'},
    'pipeline.upsert': {'processSpawn'},
    'pipeline_trigger.insert': {'processSpawn'},
    'pipeline_trigger.update': {'processSpawn'},
    'orchestration.approve': {'processSpawn'},
    'orchestration.approveNodes': {'processSpawn'},
    'orchestration.continueNode': {'processSpawn'},
    'plan.approve': {'processSpawn'},
  };

  /// Op-name prefixes whose MUTATING members reach a real-world effect. A new
  /// op under one of these must declare a class or be argued into
  /// [noEffectExemptions] below.
  const effectFamilies = <String>[
    'environment.',
    'environments.',
    'rig.',
    'worktree.',
    // Added with the demo lockdown: these are the families a public host must
    // be able to refuse WHOLESALE, and an undeclared member is invisible to
    // the guardrails. `terminal.spawn` in particular declared nothing, which
    // is why the demo's boundary had to be a name allowlist rather than an
    // ActionClass denylist — this is the other half of that fix.
    'terminal.',
    'fs.',
    'codeServer.',
  ];

  /// Mutating ops in an effect family that genuinely effect NO ActionClass.
  ///
  /// The exemption is the point: over-declaring costs a prompt, but declaring
  /// a class a call does not actually effect is a FALSE claim, and a taxonomy
  /// people stop believing stops being read. Each entry states why.
  const noEffectExemptions = <String, String>{
    'worktree.writeFile':
        'Writes INSIDE the isolated conversation worktree. The taxonomy has no '
        'class for that — the worktree IS the containment, the same reasoning '
        'that makes `enclosureControl` allow-by-default — and '
        '`fileWriteOutsideWorktree` would be a false claim.',
    'worktree.revertFiles':
        'Restores TRACKED files to HEAD inside the isolated worktree and '
        'reports untracked ones as skipped, so it neither deletes a file nor '
        'writes outside the worktree.',
    'worktree.checkout':
        'Switches or creates a branch INSIDE the isolated conversation '
        'worktree, from refs already there. It does not fetch, push, commit '
        'or write the source checkout, so none of the git or filesystem '
        'classes name what it does — the same containment as '
        '`worktree.writeFile`.',
    'worktree.undoLastCommit':
        'Moves HEAD back one commit and keeps its changes staged, INSIDE '
        'the isolated conversation worktree\'s own git: no fetch, no push, '
        'no new commit and no write to the source checkout, the same '
        'containment as `worktree.checkout`.',
    'worktree.renameBranch':
        'Renames the checked-out branch and its stored name, INSIDE the '
        'isolated conversation worktree\'s own git: no fetch, no push, no '
        'new commit and no write to the source checkout, the same '
        'containment as `worktree.checkout`.',
    'worktree.deleteBranch':
        'Deletes a local branch that is not checked out, INSIDE the '
        'isolated conversation worktree\'s own git: no fetch, no push, no '
        'new commit and no write to the source checkout, the same '
        'containment as `worktree.checkout`.',
    'worktree.deleteTag':
        'Deletes a local tag, INSIDE the isolated conversation worktree\'s '
        'own git: no fetch, no push, no new commit and no write to the '
        'source checkout, the same containment as `worktree.checkout`.',
    'worktree.stashSave':
        'Moves uncommitted changes into a stash, INSIDE the isolated '
        'conversation worktree\'s own git: no fetch, no push, no new commit '
        'and no write to the source checkout, the same containment as '
        '`worktree.checkout`.',
    'worktree.stashApply':
        'Puts a stash back into the tree, INSIDE the isolated conversation '
        'worktree\'s own git: no fetch, no push, no new commit and no write '
        'to the source checkout, the same containment as '
        '`worktree.checkout`.',
    'worktree.stashDrop':
        'Drops stashes, INSIDE the isolated conversation worktree\'s own '
        'git: no fetch, no push, no new commit and no write to the source '
        'checkout, the same containment as `worktree.checkout`.',
    'terminal.resize':
        'Changes the PTY window geometry and nothing else. It runs no command '
        'and writes no byte to the shell — declaring `processSpawn` here would '
        'be a false claim, and a taxonomy people stop believing stops being '
        'read.',
    'codeServer.close':
        'Releases one device-bound reference to an embedded editor session '
        'without spawning a process or writing/deleting any file.',
    'codeServer.saveFile':
        'Saves a file INSIDE the conversation worktree (the handler confines '
        'the path to it), so the same reasoning as `worktree.writeFile` '
        'applies: the worktree is the containment and '
        '`fileWriteOutsideWorktree` would be a false claim.',
    'codeServer.openFile':
        'Tells an already-running editor window which worktree file to show. '
        'It spawns nothing (`codeServer.open` does) and writes no file.',
    'codeServer.closeFile':
        'Closes a worktree file in the running editor, at most discarding its '
        'unsaved in-memory buffer. Nothing on disk is written or deleted, so '
        '`fileDelete` and `fileWriteOutsideWorktree` would be false claims.',
  };

  test('RPC catalog ops declare exactly their curated ActionClass sets', () {
    final declared = _scanCatalogRepoOps(root.path);
    final withClasses = {
      for (final op in declared.entries)
        if (op.value.classes.isNotEmpty) op.key: op.value.classes,
    };
    _assertMatches(withClasses, expectedRepoOps, scope: 'RepoOp');
  });

  test('every mutating op in an effect family declares an ActionClass', () {
    final declared = _scanCatalogRepoOps(root.path);
    final undeclared = <String>[
      for (final op in declared.entries)
        if (op.value.classes.isEmpty &&
            op.value.kind != 'read' &&
            !noEffectExemptions.containsKey(op.key) &&
            effectFamilies.any(op.key.startsWith))
          '${op.key} (${op.value.kind})',
    ]..sort();
    expect(
      undeclared,
      isEmpty,
      reason:
          'These mutating RPC ops reach a hypervisor, a host listener or a git '
          'remote but declare no ActionClass, so the unified guardrails cannot '
          'see them: $undeclared. Declare the honest worst-case set on the '
          'RepoOp and add it to `expectedRepoOps` above — or, if the call '
          'genuinely effects nothing in the taxonomy, argue it into '
          '`noEffectExemptions`.',
    );

    // An exemption for an op that no longer exists (or that has since gained a
    // declaration) is a stale excuse; drop it rather than leave a hole named
    // after something that moved.
    bool isStaleExemption(String name) =>
        !declared.containsKey(name) || declared[name]!.classes.isNotEmpty;
    final stale = noEffectExemptions.keys.where(isStaleExemption).toList()
      ..sort();
    expect(
      stale,
      isEmpty,
      reason:
          'These `noEffectExemptions` entries no longer describe a real, '
          'undeclared op: $stale. Remove them.',
    );
  });
}

/// A RepoOp as the catalog source declares it.
typedef _RepoOpDecl = ({String kind, Set<String> classes});

/// Catalog files that declare `RepoOp(...)` — the main file plus extraOps packs.
Iterable<String> _catalogRepoOpPaths(String root) sync* {
  yield '$root/packages/cc_server_core/lib/src/remote_rpc_catalog.dart';
  final dir = Directory('$root/packages/cc_server_core/lib/src/catalog');
  if (!dir.existsSync()) {
    return;
  }
  for (final file in dir.listSync().whereType<File>()) {
    final path = file.path.replaceAll(r'\', '/');
    if (path.endsWith('.dart') && !path.endsWith('catalog_wire.dart')) {
      yield file.path;
    }
  }
}

Map<String, _RepoOpDecl> _scanCatalogRepoOps(String root) {
  final out = <String, _RepoOpDecl>{};
  for (final path in _catalogRepoOpPaths(root)) {
    out.addAll(_scanRepoOps(path));
  }
  return out;
}

/// Scans the RPC catalog source for `RepoOp(...)` literals.
///
/// Source-level (grep) for the same reason the tool scans are: building the
/// catalog needs the entire server graph — every repository, every port, a
/// database. Splitting on the constructor name and reading a bounded window is
/// enough because every op in the file states `name:` and `kind:` before its
/// `handler:`.
Map<String, _RepoOpDecl> _scanRepoOps(String path) {
  final src = File(path).readAsStringSync();
  final nameRe = RegExp(r"name:\s*'([^']+)'");
  final kindRe = RegExp(r'kind:\s*RepoOpKind\.(\w+)');
  final classesRe = RegExp(r'actionClasses:\s*const\s*\{([^}]*)\}');
  final out = <String, _RepoOpDecl>{};

  for (final chunk in src.split('RepoOp(').skip(1)) {
    // The window stops at `handler:` — a handler body can contain another
    // op's name in a string, and reading past it would attribute it here.
    final handlerAt = chunk.indexOf('handler:');
    final head = handlerAt >= 0 ? chunk.substring(0, handlerAt) : chunk;
    final name = nameRe.firstMatch(head)?.group(1);
    if (name == null) {
      continue;
    }
    final kind = kindRe.firstMatch(head)?.group(1) ?? 'read';
    final classesMatch = classesRe.firstMatch(head);
    final classes = classesMatch == null
        ? <String>{}
        : RegExp(
            r'ActionClass\.(\w+)',
          ).allMatches(classesMatch.group(1)!).map((m) => m.group(1)!).toSet();
    out[name] = (kind: kind, classes: classes);
  }
  return out;
}

// -----------------------------------------------------------------------------
// Helpers
// -----------------------------------------------------------------------------

/// A tool's effective ActionClass set (its override or inherited default).
///
/// A name is a literal or a `Class.constant` that [_namedConstants] resolves.
final _nameRe = RegExp(
  r"String\s+get\s+name\s*=>\s*(?:'([^']+)'|(\w+\.\w+)\s*;)",
);

/// The `Class.constant` tool names, read from where they are declared so a
/// renamed constant fails here instead of dropping the tool from the scan.
final Map<String, String> _namedConstants = {
  'ReplToolDescription.toolName': _readConstant(
    'packages/cc_domain/lib/features/code_mode/domain/services/'
        'repl_tool_description.dart',
    'toolName',
  ),
};

String _readConstant(String relativePath, String member) {
  final file = File('${_repoRoot().path}/$relativePath');
  final match = RegExp(
    "static\\s+const\\s+String\\s+$member\\s*=\\s*'([^']+)'",
  ).firstMatch(file.readAsStringSync());
  expect(match, isNotNull, reason: '$member not found in $relativePath');
  return match!.group(1)!;
}

/// Tools whose EMPTY `actionClasses` override is deliberate and reviewed.
///
/// `repl` (both surfaces) states that it has no effect of its own: every
/// effect is a nested call, gated under that tool's own name and classes.
/// The override is there so a later default change cannot give it one.
/// `bash_output` is exec tier only so it is on the surface exactly where
/// `bash` is; it reads a background command's state and output and has no
/// effect, which the empty override states against the exec default.
const _deliberatelyEmpty = {'repl', 'bash_output'};
final _tierRe = RegExp(
  r'ToolApprovalTier\s+get\s+approvalTier\s*=>\s*ToolApprovalTier\.(\w+)',
);
final _overrideRe = RegExp(
  r'Set<ActionClass>\s+get\s+actionClasses\s*=>\s*const\s*\{([^}]*)\}',
);
final _memberRe = RegExp(r'ActionClass\.(\w+)');

/// Scans every top-level `*.dart` file in [dir] for classes extending [base]
/// (`HarnessTool` or `McpTool`) and returns name -> effective ActionClass set.
///
/// Non-recursive, matching the `tools/*.dart` glob.
Map<String, Set<String>> _scanTools({
  required String dir,
  required String base,
  Set<String>? only,
  List<String> intermediateDirs = const [],
}) {
  // Tools that extend an ABSTRACT INTERMEDIATE rather than the base directly
  // (the three `*_use` rig tools share a `RigUseTool` that declares their
  // effects once) must still be seen here. Scanning only `extends <base>` made
  // them invisible to this ratchet — a security check that silently skipped
  // the highest-privilege tools in the app. So the scan runs twice: once to
  // learn which intermediates exist and what they declare, then again to pick
  // up their subclasses with the inherited set.
  // To a fixpoint: an intermediate may itself extend an intermediate
  // (`RigUseTool` on `RigRunTool` on `McpScopedTool`), and one that declares
  // no classes inherits its parent's.
  final intermediates = <String, Set<String>>{};
  var grew = true;
  while (grew) {
    grew = false;
    for (final parent in [base, ...intermediates.keys.toList()]) {
      for (final d in [dir, ...intermediateDirs]) {
        final found = _findIntermediates(
          dir: d,
          base: parent,
          inherited: intermediates[parent] ?? const {},
        );
        for (final entry in found.entries) {
          if (!intermediates.containsKey(entry.key)) {
            intermediates[entry.key] = entry.value;
            grew = true;
          }
        }
      }
    }
  }
  final bases = <String>[base, ...intermediates.keys];
  final classRe = RegExp(
    'class\\s+(\\w+)\\s+extends\\s+(${bases.join('|')})\\b',
  );
  final result = <String, Set<String>>{};

  final files = Directory(dir)
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .where((f) => only == null || only.contains(f.uri.pathSegments.last))
      .toList();

  for (final file in files) {
    final src = file.readAsStringSync();
    final classes = classRe.allMatches(src).toList();
    for (var i = 0; i < classes.length; i++) {
      final start = classes[i].start;
      final end = i + 1 < classes.length ? classes[i + 1].start : src.length;
      final body = src.substring(start, end);

      final nameMatch = _nameRe.firstMatch(body);
      if (nameMatch == null) {
        continue; // abstract intermediate (none exist today), skip.
      }
      final name =
          nameMatch.group(1) ??
          _namedConstants[nameMatch.group(2)] ??
          fail(
            'Tool name ${nameMatch.group(2)} in ${file.path} is a constant '
            'this ratchet cannot resolve; add it to _namedConstants.',
          );

      final override = _overrideRe.firstMatch(body);
      final Set<String> effective;
      if (override != null) {
        effective = _memberRe
            .allMatches(override.group(1)!)
            .map((m) => m.group(1)!)
            .toSet();
        expect(
          effective.isNotEmpty || _deliberatelyEmpty.contains(name),
          isTrue,
          reason:
              'Tool "$name" declares an EMPTY actionClasses override. Do not '
              'add an empty override — delete it and inherit the default.',
        );
      } else if (intermediates.containsKey(classes[i].group(2))) {
        // Inherited from the abstract intermediate this tool extends.
        effective = intermediates[classes[i].group(2)]!;
      } else if (base == 'HarnessTool') {
        final tier = _tierRe.firstMatch(body)?.group(1);
        effective = switch (tier) {
          'exec' => {'processSpawn'},
          'write' => {'fileWriteOutsideWorktree'},
          _ => <String>{}, // read (or unknown -> conservative empty)
        };
      } else {
        effective = <String>{}; // McpTool default.
      }

      expect(
        result.containsKey(name),
        isFalse,
        reason: 'Duplicate tool name "$name" found across $base files.',
      );
      result[name] = effective;
    }
  }
  return result;
}

void _assertMatches(
  Map<String, Set<String>> declared,
  Map<String, Set<String>> expected, {
  required String scope,
}) {
  final missingFromExpected =
      declared.keys.where((k) => !expected.containsKey(k)).toList()..sort();
  final missingFromSource =
      expected.keys.where((k) => !declared.containsKey(k)).toList()..sort();

  expect(
    missingFromExpected,
    isEmpty,
    reason:
        '$scope tool(s) exist in source but are NOT in this ratchet\'s curated '
        'map: $missingFromExpected. A new tool must be added here with its '
        'honest worst-case ActionClass set before it can ship.',
  );
  expect(
    missingFromSource,
    isEmpty,
    reason:
        '$scope tool(s) are in this ratchet\'s curated map but no longer exist '
        'in source (renamed/removed?): $missingFromSource. Update the map.',
  );

  for (final entry in declared.entries) {
    expect(
      entry.value,
      expected[entry.key],
      reason:
          '$scope tool "${entry.key}" declares ActionClass set ${entry.value} '
          'but the curated ratchet expects ${expected[entry.key]}. Either the '
          'tool\'s effects changed (update the override + this map together) or '
          'the declaration is wrong. Be honest about the worst case.',
    );
  }
}

/// Abstract classes in [dir] that extend [base] and declare an
/// `actionClasses` override, mapped to that override's members.
///
/// These are shared bases for a family of tools (the rig `*_use` tools). Their
/// subclasses inherit the declaration, so the scan has to know about them or
/// it reports those tools as effect-free.
Map<String, Set<String>> _findIntermediates({
  required String dir,
  required String base,
  Set<String> inherited = const {},
}) {
  final re = RegExp('abstract\\s+class\\s+(\\w+)\\s+extends\\s+$base\\b');
  final out = <String, Set<String>>{};
  for (final file in Directory(
    dir,
  ).listSync().whereType<File>().where((f) => f.path.endsWith('.dart'))) {
    final src = file.readAsStringSync();
    for (final match in re.allMatches(src)) {
      // Only the intermediate's own body: reading to the end of the file
      // credits it with the first subclass's override.
      final next = RegExp(r'\bclass\s+\w+').allMatches(src, match.end);
      final body = src.substring(
        match.start,
        next.isEmpty ? src.length : next.first.start,
      );
      final override = _overrideRe.firstMatch(body);
      out[match.group(1)!] = override == null
          ? {...inherited}
          : _memberRe
                .allMatches(override.group(1)!)
                .map((m) => m.group(1)!)
                .toSet();
    }
  }
  return out;
}

Directory _repoRoot() {
  var dir = Directory.current;
  while (true) {
    if (File(
      '${dir.path}/packages/cc_mcp/lib/src/tools/tools.dart',
    ).existsSync()) {
      return dir;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) {
      return Directory.current;
    }
    dir = parent;
  }
}
