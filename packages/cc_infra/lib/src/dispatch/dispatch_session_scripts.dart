part of 'dispatch_session.dart';

/// What a run's `repl` runs as: the identity its scripts are recorded under
/// and the past they read (`history`, `outputs`, `loadOutput`, `keep`),
/// both from the run itself, never from a script.
extension _DispatchSessionScripts on DispatchSession {
  /// Binds how this harness run calls its tools, from its materialized
  /// surface: a script-only tool from a script, a resident or deferred one
  /// directly (a deferred tool is callable by name). The texts that name a
  /// tool read it: a wake pushed into the run ([toolForms]) and the
  /// background command texts (`bash_output`, `bash_kill`). A run whose
  /// scripts are withdrawn later keeps these forms; its tools then answer a
  /// script call with the withdrawal notice.
  void _bindToolForms(
    List<HarnessTool> tools,
    List<HarnessTool> deferred,
    List<HarnessTool> scriptOnly,
  ) {
    final forms = toolFormsOver(
      callable: [
        for (final t in [...tools, ...deferred]) t.name,
      ],
      scriptOnly: [for (final t in scriptOnly) t.name],
    );
    _toolForms = forms;
    backgroundCommandsOf([
      ...tools,
      ...deferred,
      ...scriptOnly,
    ])?.bindCallForms(forms);
  }

  /// Drops what a read-only run stored under its own scopes
  /// ([RunPrivateOutputStore]) once its harness run has ended; nothing can
  /// name them after. Other runs store into the conversation's scope and
  /// keep it.
  Future<void> _retireOutputs() async {
    if (_outputs case final RunPrivateOutputStore own) {
      await own.retire();
    }
  }

  /// The identity of this run's own `repl`: its conversation's transcript
  /// and the outputs stored for its conversation and run role. The store is
  /// the conversation's and only its agent keeps values in it: a checker
  /// (which may be reading untrusted content) never overwrites what the
  /// agent's later scripts load().
  ReplRunIdentity _replRun(String wsId, String runId) => ReplRunIdentity(
    workspaceId: wsId,
    runId: runId,
    readOnly: readOnly,
    past: deps.scriptPast?.forRun(
      workspaceId: wsId,
      conversationId: conversationId,
      spaceId: spaceId,
      store: _outputs,
      scope: _scriptOutputScope(wsId),
    ),
    conversationId: _DispatchSessionHarness._realId(conversationId),
    spaceId: _DispatchSessionHarness._realId(spaceId),
    storeEnabled: !actor.isChecker,
  );

  /// The store scope `read_output` reads with for this run's tool context,
  /// as `_replOutputSink` writes under it.
  ToolOutputScope _scriptOutputScope(String ws) => ToolOutputScope(
    workspaceId: ws,
    conversationId: conversationId,
    runRole: runRole.wire,
  );
}
