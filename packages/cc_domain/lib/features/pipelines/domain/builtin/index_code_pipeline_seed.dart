part of 'builtin_pipeline_seeds.dart';

/// The one stream `index_code` works in. Named once because the space node
/// opens it and the `analyze` step reuses it BY TITLE — two spellings would
/// leave the room holding two conversations.
const String _analysisConversationTitle = 'Architecture analysis';

PipelineDefinition _indexCodeSeed({
  required String workspaceId,
  String? librarianAgentId,
}) {
  final indexStep = PipelineStepDefinition(
    id: IndexCodePipeline.indexStepId,
    kind: StepKind.listen,
    bodyKey: BuiltInBodyKeys.indexCode,
    config: const PipelineNodeConfig(
      label: 'Index repository code',
      inputKeys: ['workspace_id', 'repo_id', 'repo_local_path'],
      outputKey: 'index_summary',
      timeoutMs: 1800000,
    ),
    x: 0,
    y: 0,
  );

  final steps = <PipelineStepDefinition>[];

  // When a librarian agent is available, dispatch it to study the freshly
  // indexed code and record durable architecture/feature facts in memory.
  // (The indexing step itself writes no facts — only the code graph.)
  if (librarianAgentId != null) {
    steps.add(indexStep);
    // ONE pipeline serves the first index of a repository and every later
    // one, and only the first wants the librarian: the analysis takes minutes
    // and an agent's tokens, a re-index takes seconds. The run says which it
    // is through its `analyze_architecture` input and this router reads it, so
    // a run that only indexes shows the two analysis nodes as SKIPPED instead
    // of leaving them looking like work that never started.
    steps.add(
      PipelineStepDefinition(
        id: IndexCodePipeline.analyzeGateStepId,
        kind: StepKind.router,
        bodyKey: BuiltInBodyKeys.condition,
        triggers: const [
          StepTrigger(sourceStepIds: [IndexCodePipeline.indexStepId]),
        ],
        config: const PipelineNodeConfig(
          label: 'If architecture analysis is requested',
          inputKeys: [IndexCodePipeline.analyzeInputKey],
          extras: {
            'predicate': {
              'type': 'comparison',
              'left': IndexCodePipeline.analyzeInputKey,
              'op': 'equals',
              'right': 'true',
            },
          },
        ),
        x: 280,
        y: 0,
      ),
    );
    // The room opens off the router's "true" branch, not before the indexer:
    // a run only earns a conversation — and the copy-on-write checkout of the
    // indexed repo that comes with it — once there is a graph for the
    // librarian to read and the run asked for the reading.
    //
    // It opens holding the librarian's stream, under the same title the
    // `analyze` step names, which is what keeps the room at ONE conversation.
    // The analysis takes minutes; a room with no stream at all mints an
    // untitled standing one the moment anything reads it (the sidebar, the
    // step-detail panel), and the run then shows two conversations where the
    // work only ever happened in one.
    steps.add(
      _spaceStep(
        label: 'Create space for {{repo_name}} analyse',
        spaceName: 'Architecture analysis · {{repo_name}}',
        agentIds: [librarianAgentId],
        repoIds: const ['{{repo_id}}'],
        conversationTitle: _analysisConversationTitle,
        after: const [IndexCodePipeline.analyzeGateStepId],
        afterRouteKey: 'true',
        x: 560,
      ),
    );
    steps.add(
      PipelineStepDefinition(
        id: 'analyze',
        kind: StepKind.listen,
        bodyKey: BuiltInBodyKeys.promptAgent,
        triggers: const [
          StepTrigger(sourceStepIds: [_spaceStepId]),
        ],
        config: PipelineNodeConfig(
          agentId: librarianAgentId,
          label: 'Analyze architecture',
          inputKeys: const [
            'workspace_id',
            'repo_id',
            'repo_local_path',
            'index_summary',
          ],
          // The room the `space` step opened owns the checkout — scoped to the
          // repo being indexed — so this node declares no `repoIds` of its own.
          extras: _inRunSpace(_analysisConversationTitle),
          outputKey: 'analysis',
          prompt:
              'The repository (id: {{repo_id}}) was just (re-)indexed into the '
              'code graph for workspace {{workspace_id}}. This analysis can run '
              'again on a later index, so your job is to RECONCILE existing workspace '
              'memory with the current state of the code — never to blindly '
              're-state what is already recorded (that accumulates '
              'near-duplicate facts).\n\n'
              '1. Review what is already known: call search_memory (and '
              'list_policies) for workspace {{workspace_id}} to load the '
              'existing architecture/feature facts and policies, with their '
              'ids.\n'
              '2. Study the current code with the code tools (search_code, '
              'code_symbol, code_callers, code_callees, code_impact) — always '
              'pass workspace_id: {{workspace_id}} and repo_id: {{repo_id}} so '
              'you query this workspace\'s graph.\n'
              '3. Reconcile:\n'
              '   • If an existing fact is now OUTDATED or contradicted, record '
              'the corrected fact with propose_fact, then call supersede_fact '
              '(fact_id: <old>, superseding_fact_id: <new>) so the stale one '
              'stops surfacing.\n'
              '   • If several existing facts are DUPLICATES of each other (the '
              'same knowledge worded differently — common after repeated '
              'indexing), keep the single clearest one and supersede the rest '
              'with supersede_fact, pointing each redundant fact at the '
              'keeper\'s id.\n'
              '   • If an existing policy no longer holds, call supersede_policy '
              '(policy_id: <old>); if a corrected rule still applies, '
              'propose_policy the new one.\n'
              '   • If an existing fact/policy is still accurate, LEAVE IT — do '
              'NOT re-propose it.\n'
              '   • Only propose genuinely NEW, durable, high-signal knowledge '
              'not already captured: overall architecture and layering, the '
              'main features and capabilities, key modules and their '
              'responsibilities, important entry points and notable '
              'conventions or patterns.\n\n'
              'Use appropriate domains (e.g. architecture, features) for '
              'workspace {{workspace_id}}. Focus on lasting, high-level '
              'understanding — not file-by-file detail.',
        ),
        x: 840,
        y: 0,
      ),
    );
    steps.add(
      PipelineStepDefinition(
        id: 'analyze\$terminal',
        kind: StepKind.terminal,
        bodyKey: '_terminal_analyze',
        // The router AND the analysis in one trigger: a terminal is reached
        // when its sources are all terminal and at least one completed. A run
        // that skips the analysis ends on the router's completion; a run that
        // asked for it still waits for `analyze`.
        triggers: const [
          StepTrigger(
            sourceStepIds: [IndexCodePipeline.analyzeGateStepId, 'analyze'],
          ),
        ],
      ),
    );
  } else {
    // No agent, so no conversation: the agentless form indexes and stops.
    steps.add(indexStep);
    steps.add(
      PipelineStepDefinition(
        id: 'index\$terminal',
        kind: StepKind.terminal,
        bodyKey: '_terminal_index',
        triggers: const [
          StepTrigger(sourceStepIds: ['index']),
        ],
      ),
    );
  }

  return PipelineDefinition(
    pipelineId: IndexCodePipeline.id,
    workspaceId: workspaceId,
    name: 'Index repository code',
    description: librarianAgentId != null
        ? "Parses a repository's source with tree-sitter into a code graph "
              '(symbols + edges) for code search. The first index of a '
              'repository (or a run that asks for it) then dispatches the '
              'librarian to record architecture & feature facts; later '
              'indexes skip that. Triggered when a repo is added; safe to '
              're-run (incremental).'
        : "Parses a repository's source with tree-sitter into a code graph "
              '(symbols + edges) for code search. Triggered when a repo is '
              'added; safe to re-run (incremental).',
    isBuiltIn: true,
    // Indexing is the one built-in that is CPU-bound end to end (walk + hash,
    // tree-sitter extraction, ONNX embedding, then a batched write against the
    // workspace's single DB connection). Adding a repo to a workspace that
    // already has several fires one run per repo, and running them at once
    // fights over the same cores and the same writer. Capped at one: the extra
    // runs queue and go through back to back, which finishes sooner than N
    // contending and leaves the machine usable meanwhile.
    maxParallelRuns: 1,
    inputs: [
      PipelineInput(
        key: 'repo_id',
        label: 'Repository',
        type: PipelineInputType.repo,
        required: true,
        helpText: 'Pick a repository in this workspace to index.',
      ),
      // Only the form that HAS an analysis offers the choice.
      if (librarianAgentId != null)
        PipelineInput(
          key: IndexCodePipeline.analyzeInputKey,
          label: 'Analyze architecture',
          type: PipelineInputType.boolean,
          defaultValue: false,
          helpText:
              'Also have the librarian study the indexed code and record '
              'architecture and feature facts. On by itself the first time a '
              'repository is indexed.',
        ),
    ],
    steps: List.unmodifiable(steps),
  );
}
