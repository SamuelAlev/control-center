import 'package:cc_domain/features/pipelines/domain/builtin/builtin_pipeline_seeds.dart';
import 'package:cc_domain/features/pipelines/domain/builtin/goal_pursue_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_agent_spec.dart';
import 'package:cc_domain/features/pipelines/domain/entities/pipeline_node_config.dart';
import 'package:cc_domain/features/pipelines/domain/entities/step_kind.dart';

/// The room reference every agent node ships with: the run's own conversation,
/// opened by a `messaging.createSpace` node and published under
/// [kPipelineSpaceStateKey].
///
/// An agent step JOINS a room and never opens one, so a node dropped on the
/// canvas without this fails at dispatch. Wired by default it runs as soon as
/// the pipeline has a space node, and the whole fan-out shares one checkout
/// instead of provisioning one apiece.
const String _runRoomRef = '{{$kPipelineSpaceStateKey}}';

/// The node type id of the Agent node: a [StepKind.resource] step bound to
/// [BuiltInBodyKeys.agentDefine], linked to the agent input of the nodes that
/// run an agent.
const String kAgentNodeTypeId = 'agent.definition';

/// One entry in the editor sidebar — represents a kind of node the user
/// can drag onto the canvas.
class NodeType {
  /// Creates a [NodeType].
  const NodeType({
    required this.id,
    required this.displayName,
    required this.description,
    required this.defaultKind,
    required this.defaultBodyKey,
    this.defaultConfig = PipelineNodeConfig.empty,
    this.iconCodePoint,
  });

  /// Stable identifier (used as the drag payload).
  final String id;

  /// Human-readable name shown in the sidebar.
  final String displayName;

  /// One-line description shown in the sidebar.
  final String description;

  /// Default [StepKind] when dropped onto the canvas.
  final StepKind defaultKind;

  /// Default `bodyKey` the node binds to.
  final String defaultBodyKey;

  /// Default per-node config (prompt template, role hint, etc.).
  final PipelineNodeConfig defaultConfig;

  /// Optional icon code point (Material Symbols).
  final int? iconCodePoint;
}

/// Read-only catalog of [NodeType]s available in the editor.
class NodeTypeLibrary {
  /// Creates a [NodeTypeLibrary] from a list of [NodeType] entries.
  const NodeTypeLibrary(this.types);

  /// All entries, in display order.
  final List<NodeType> types;

  /// Returns the entry with [id], or null if absent.
  NodeType? byId(String id) {
    for (final t in types) {
      if (t.id == id) {
        return t;
      }
    }
    return null;
  }
}

/// The default library shipped with the app.
///
/// Built-in nodes bind to code-registered `bodyKey`s. The "Custom prompt"
/// entry routes through the generic `conversation.promptAgent` body, letting
/// users author arbitrary prompt-driven steps without code changes.
NodeTypeLibrary defaultNodeTypeLibrary() {
  return const NodeTypeLibrary([
    NodeType(
      id: kAgentNodeTypeId,
      displayName: 'Agent',
      description:
          'Defines an agent: its prompt, its skills and the model and effort '
          'it runs on. Never runs on its own: link it to the agent input of '
          'as many agent-running nodes as you like.',
      defaultKind: StepKind.resource,
      defaultBodyKey: BuiltInBodyKeys.agentDefine,
      defaultConfig: PipelineNodeConfig(
        label: 'Agent',
        agent: PipelineAgentSpec(
          label: 'Agent',
          prompt: 'Describe who this agent is and how it works.',
        ),
      ),
    ),
    NodeType(
      id: 'bash.script',
      displayName: 'Bash script',
      description:
          'Runs a shell script with {{state}} substitution in the OS '
          'sandbox, away from server data and host git or gh config. When '
          'the run targets a linked repo (repo_full_name), GH_TOKEN reads '
          'that one repo. Useful for clones, builds, gh CLI — no agent '
          'dispatched, no tokens burned. Only a workspace admin can add one.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.bashScript,
      defaultConfig: PipelineNodeConfig(
        label: 'Bash script',
        outputKey: 'script_output',
        script:
            'set -euo pipefail\n'
            'echo "Hello from {{pr_title}}"',
      ),
    ),
    NodeType(
      id: 'bash.clonePr',
      displayName: 'Clone PR branch',
      description:
          'Agentless setup — discovers the PR head branch via `gh pr view` '
          'then clones it into the pipeline workspace.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.bashScript,
      defaultConfig: PipelineNodeConfig(
        label: 'Clone PR branch',
        inputKeys: ['repo_full_name', 'pr_number'],
        outputKey: 'repo_local_path',
        script:
            'set -euo pipefail\n'
            'REPO="{{repo_full_name}}"\n'
            'PR_NUMBER="{{pr_number}}"\n'
            'TARGET="repo"\n'
            'BRANCH=\$(gh pr view "\$PR_NUMBER" --repo "\$REPO" '
            "--json headRefName --jq '.headRefName')\n"
            'gh repo clone "\$REPO" "\$TARGET" -- --branch "\$BRANCH" '
            '--depth 50 --single-branch\n'
            'echo -n "\$(pwd)/\$TARGET"',
      ),
    ),
    NodeType(
      id: 'messaging.createSpace',
      displayName: 'Open conversation',
      description:
          "Opens the run's ONE visible conversation and its checkout, up "
          'front. Set the repos it checks out (empty = none); downstream agent '
          'nodes name it as their room. The '
          'checkout is a copy-on-write copy of the linked repo, so there is no '
          'clone per run. Turn on "wait for the checkout" when a script or '
          'router downstream reads repo_local_path. It opens no conversation on '
          'its own — agent nodes open their own named streams — unless you ask '
          'it to, which is worth doing when a single agent node follows it.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.createSpace,
      defaultConfig: PipelineNodeConfig(
        label: 'Open conversation',
        outputKey: kPipelineSpaceStateKey,
      ),
    ),
    NodeType(
      id: 'prReview.comment',
      displayName: 'Post PR comment',
      description:
          'Posts a review comment on the PR from the server: the consolidated '
          'findings, or the step\'s `message` (with {{key}} placeholders) '
          'when it sets one. Use it instead of `gh pr comment` in a script, '
          'whose token only reads.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.prReviewComment,
      defaultConfig: PipelineNodeConfig(
        label: 'Post PR comment',
        inputKeys: ['consolidated_findings', 'pr_number', 'repo_full_name'],
      ),
    ),
    NodeType(
      id: 'prompt.reviewer',
      displayName: 'Reviewer (prompt)',
      description:
          'Runs a reviewer agent with a customizable prompt. Link an Agent '
          'node or define the agent here. Suspends until the agent finishes.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.promptAgent,
      defaultConfig: PipelineNodeConfig(
        label: 'Reviewer',
        inputKeys: ['repo_local_path', 'pr_title', 'pr_number'],
        outputKey: 'reviewer_findings',
        extras: {'spaceId': _runRoomRef, 'conversationTitle': 'Reviewer'},
        prompt:
            'You are a specialist reviewer. The PR branch is checked out '
            'at `{{repo_local_path}}`. PR #{{pr_number}} — {{pr_title}}.\n\n'
            'Return a bulleted list of findings with `path:line` references.',
      ),
    ),
    NodeType(
      id: 'prompt.join',
      displayName: 'Consolidate (join)',
      description:
          'Joins multiple upstream branches and asks an agent to '
          'consolidate their outputs into a single artefact.',
      defaultKind: StepKind.join,
      defaultBodyKey: BuiltInBodyKeys.promptAgent,
      defaultConfig: PipelineNodeConfig(
        label: 'Consolidate',
        outputKey: 'consolidated_findings',
        extras: {'spaceId': _runRoomRef, 'conversationTitle': 'Consolidate'},
        prompt:
            'Consolidate the upstream findings into a single report.\n\n'
            '{{qa_findings}}\n\n{{architect_findings}}\n\n'
            '{{engineer_findings}}',
      ),
    ),
    NodeType(
      id: 'prompt.custom',
      displayName: 'Custom prompt',
      description:
          'Generic prompt-driven node. Link an Agent node or define the agent '
          'here, write a prompt, list inputs/output key. Routed through the '
          'promptAgent body.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.promptAgent,
      defaultConfig: PipelineNodeConfig(
        label: 'Custom prompt',
        outputKey: 'custom_output',
        extras: {'spaceId': _runRoomRef, 'conversationTitle': 'Custom prompt'},
        prompt: 'Write your prompt here. Use {{state_key}} placeholders.',
      ),
    ),
    NodeType(
      id: 'goal.pursue',
      displayName: 'Pursue a goal',
      description:
          'Starts a durable goal for an agent: it works in segments until '
          'the contract is met and verified, within the budget, then the '
          'step continues with {summary, verdict}. Waits while the goal '
          'is paused or needs review.',
      defaultKind: StepKind.listen,
      defaultBodyKey: kGoalPursueBodyKey,
      defaultConfig: PipelineNodeConfig(
        label: 'Pursue a goal',
        outputKey: 'goal_result',
        extras: {
          'spaceId': _runRoomRef,
          'conversationTitle': 'Goal',
          'budgetMicros': 5000000,
        },
        prompt: 'Describe the objective. Use {{state_key}} placeholders.',
      ),
    ),
    NodeType(
      id: 'messaging.postSpace',
      displayName: 'Post to space',
      description:
          'Sends a message to a messaging space. Reads spaceId and '
          'content from pipeline state. Useful for digest/notification '
          'steps at the end of a pipeline.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.messagingPostSpace,
      defaultConfig: PipelineNodeConfig(
        label: 'Post to space',
        inputKeys: ['space_id', 'content'],
        outputKey: 'posted_space_id',
      ),
    ),
    NodeType(
      id: 'pipeline.notify',
      displayName: 'Send notification',
      description:
          'Sends a notification to the requester or workspace when the step '
          'completes.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.notify,
      defaultConfig: PipelineNodeConfig(
        label: 'Notify',
        extras: {'title': 'Pipeline complete', 'body': ''},
      ),
    ),
    NodeType(
      id: 'pipeline.condition',
      displayName: 'Condition / switch (router)',
      description:
          'Branches the flow. Switch mode routes on a state key value; '
          'comparison mode routes true/false. Outgoing edges carry a route '
          'key that must match.',
      defaultKind: StepKind.router,
      defaultBodyKey: BuiltInBodyKeys.condition,
      defaultConfig: PipelineNodeConfig(
        label: 'Condition',
        extras: {
          'switchKey': 'category',
          'cases': ['a', 'b'],
          'default': 'a',
        },
      ),
    ),
    NodeType(
      id: 'condition.fileExists',
      displayName: 'If file exists (router)',
      description:
          'Routes "true" when a file/dir exists under the clone (repo_local_path), '
          'else "false" — e.g. gate the Rust audit on Cargo.toml. Wire the '
          '"true" edge to the work to run only when present.',
      defaultKind: StepKind.router,
      defaultBodyKey: BuiltInBodyKeys.condition,
      defaultConfig: PipelineNodeConfig(
        label: 'If file exists',
        extras: {
          'predicate': {
            'type': 'fileExists',
            'paths': ['Cargo.toml'],
            'baseKey': 'repo_local_path',
          },
        },
      ),
    ),
    NodeType(
      id: 'condition.anyOf',
      displayName: 'Any file exists (OR router)',
      description:
          'Routes "true" when ANY of the listed files exists — e.g. a Node repo '
          'detected via package.json OR yarn.lock OR pnpm-lock.yaml. One path '
          'per line in the config.',
      defaultKind: StepKind.router,
      defaultBodyKey: BuiltInBodyKeys.condition,
      defaultConfig: PipelineNodeConfig(
        label: 'Any file exists',
        extras: {
          'predicate': {
            'type': 'fileExists',
            'paths': ['package.json', 'yarn.lock', 'pnpm-lock.yaml'],
            'baseKey': 'repo_local_path',
          },
        },
      ),
    ),
    NodeType(
      id: 'condition.allOf',
      displayName: 'All conditions (AND router)',
      description:
          'Routes "true" only when EVERY listed file exists — e.g. a TypeScript '
          'project needs both package.json AND tsconfig.json. One path per line.',
      defaultKind: StepKind.router,
      defaultBodyKey: BuiltInBodyKeys.condition,
      defaultConfig: PipelineNodeConfig(
        label: 'All conditions',
        extras: {
          'predicate': {
            'type': 'and',
            'of': [
              {
                'type': 'fileExists',
                'paths': ['package.json'],
                'baseKey': 'repo_local_path',
              },
              {
                'type': 'fileExists',
                'paths': ['tsconfig.json'],
                'baseKey': 'repo_local_path',
              },
            ],
          },
        },
      ),
    ),
    NodeType(
      id: 'human.gate',
      displayName: 'Approval gate',
      description:
          'Pauses the pipeline for human / lead approval. The approver calls '
          'approve_step or reject_step; pair with a router to branch on the '
          'decision.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.humanGate,
      defaultConfig: PipelineNodeConfig(
        label: 'Approval gate',
        outputKey: 'approval_decision',
        extras: {'spaceId': _runRoomRef, 'conversationTitle': 'Approval gate'},
        prompt: 'Review the findings and approve or reject before proceeding.',
      ),
    ),
    NodeType(
      id: 'flow.forEach',
      displayName: 'For each (map)',
      description:
          'Runs an agent task once per item in a state collection, in '
          'parallel, then aggregates the results into a list. Set '
          "extras.iterableKey and a reducer of 'append'.",
      defaultKind: StepKind.forEach,
      defaultBodyKey: BuiltInBodyKeys.forEach,
      defaultConfig: PipelineNodeConfig(
        label: 'For each',
        outputKey: 'items_results',
        reducer: 'append',
        extras: {
          'iterableKey': 'items',
          'itemKey': 'item',
          'spaceId': _runRoomRef,
          'conversationTitle': 'For each',
        },
        prompt: 'Process this item: {{item}}',
      ),
    ),
    NodeType(
      id: 'flow.callPipeline',
      displayName: 'Call sub-pipeline',
      description:
          'Runs another pipeline as one step, with the inputs you give it, '
          'and stores its final state under the output key.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.callFlow,
      defaultConfig: PipelineNodeConfig(
        label: 'Call sub-pipeline',
        outputKey: 'subflow_result',
        extras: {'pipelineId': ''},
      ),
    ),
    NodeType(
      id: 'repos.cleanup',
      displayName: 'Clean up worktrees',
      description:
          'Removes stale isolated worktrees. With a ticket_id or a PR '
          '(repo_full_name + pr_number) in the trigger payload it cleans up that '
          'unit; otherwise it sweeps every orphaned worktree in the workspace. '
          'Deterministic — no agent dispatched. Honors dry-run.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.cleanupRepos,
      defaultConfig: PipelineNodeConfig(
        label: 'Remove stale worktrees',
        outputKey: 'cleanup_result',
        extras: {'idempotent': false},
      ),
    ),
    NodeType(
      id: 'backup.workspace',
      displayName: 'Back up workspace',
      description: 'Creates a consistent backup of the current workspace.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.backupWorkspace,
      defaultConfig: PipelineNodeConfig(
        label: 'Back up workspace',
        outputKey: 'backup_path',
        extras: {'idempotent': false},
      ),
    ),
    NodeType(
      id: 'backup.deleteOlderThan',
      displayName: 'Delete backups older than',
      description:
          'Deletes only backups of this workspace older than the configured '
          'number of days. Connect after a successful backup.',
      defaultKind: StepKind.listen,
      defaultBodyKey: BuiltInBodyKeys.deleteOldBackups,
      defaultConfig: PipelineNodeConfig(
        label: 'Delete backups older than',
        outputKey: 'deleted_backups',
        extras: {'retentionDays': 30, 'idempotent': false},
      ),
    ),
  ]);
}

/// Whether [bodyKey] is the agentless shell body (`bash -c`).
///
/// A public demo refuses these steps: saving one is a process on that host.
bool pipelineBodyRunsShell(String bodyKey) =>
    bodyKey == BuiltInBodyKeys.bashScript;

/// [library] with shell nodes removed ([pipelineBodyRunsShell]).
///
/// Drops both the generic script and the preset clone step; they share one
/// body key.
NodeTypeLibrary withoutBashNodes(NodeTypeLibrary library) {
  return NodeTypeLibrary([
    for (final type in library.types)
      if (!pipelineBodyRunsShell(type.defaultBodyKey)) type,
  ]);
}
