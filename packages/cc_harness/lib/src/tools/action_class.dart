/// The closed taxonomy of agent-initiated *effects* the guardrail engine
/// governs (PRD 24 §1). Small on purpose — a human must be able to read the
/// whole policy on one screen; taxonomy sprawl is the death of this feature.
///
/// Every harness tool, MCP tool and mutating repo-op declares the classes it
/// can effect (enforced by a ratchet test). Declarations are honest about the
/// worst case.
enum ActionClass {
  /// Deleting a file (Write/Edit delete, `rm`).
  fileDelete('fileDelete', ActionDecisionDefault.prompt),

  /// Writing a file outside the isolated worktree.
  fileWriteOutsideWorktree(
    'fileWriteOutsideWorktree',
    ActionDecisionDefault.allow,
  ),

  /// Creating a git commit.
  gitCommit('gitCommit', ActionDecisionDefault.allow),

  /// Pushing to a git remote.
  gitPush('gitPush', ActionDecisionDefault.prompt),

  /// Creating a pull request.
  prCreate('prCreate', ActionDecisionDefault.prompt),

  /// Publishing a review / merging a PR.
  prPublish('prPublish', ActionDecisionDefault.prompt),

  /// Writing to an external ticket vendor (Linear/Jira/GitHub sync).
  vendorSyncWrite('vendorSyncWrite', ActionDecisionDefault.prompt),

  /// Network egress (WebFetch, arbitrary HTTP).
  networkEgress('networkEgress', ActionDecisionDefault.allow),

  /// Reading a secret / credential.
  secretAccess('secretAccess', ActionDecisionDefault.allow),

  /// Installing a package (npm/pip/pub/brew…).
  packageInstall('packageInstall', ActionDecisionDefault.allow),

  /// Spawning a process (Bash and anything shelling out).
  processSpawn('processSpawn', ActionDecisionDefault.allow),

  /// Mutating workspace-level structure (repos, channels, agents).
  workspaceMutation('workspaceMutation', ActionDecisionDefault.allow),

  /// Driving an enclosure (rig): booting a VM/microVM, sending input to a
  /// guest, installing or launching software inside it.
  ///
  /// Allowed by default because the enclosure IS the containment — an agent
  /// clicking around a disposable VM with a deny-by-default NIC is doing less
  /// damage than the same agent running `bash` on the host. What makes it
  /// worth its own class is that read-only modes must be able to deny it
  /// wholesale (a review-mode agent has no business booting machines) and the
  /// autonomy dial must be able to demote it to `prompt` per space.
  enclosureControl('enclosureControl', ActionDecisionDefault.allow),

  /// Running a command on the host, outside any sandbox, at an agent's
  /// request: environment tasks, processes, compose stacks and pass-through
  /// tools. Prompts by default because the code that runs is the worktree's,
  /// which the agent can edit: allowing it would turn `processSpawn` inside a
  /// sandbox into `processSpawn` as the operator.
  hostExecution('hostExecution', ActionDecisionDefault.prompt),

  /// Creating or changing a part of Control Center itself at an agent's
  /// request: a space, a conversation, who sits in a space, a paused
  /// schedule. Undone in the same place it was done. Prompts by default; a
  /// workspace may allow it by rule.
  controlPlaneWrite('controlPlaneWrite', ActionDecisionDefault.prompt),

  /// Deleting a part of Control Center: a space with its history, a pipeline,
  /// a run. Never allowed by a rule or a standing approval
  /// ([personAnswersEveryTime]): a person answers each one.
  controlPlaneDelete('controlPlaneDelete', ActionDecisionDefault.prompt),

  /// Changing what runs later without anyone asking: a pipeline, a trigger,
  /// somebody else's schedule, another agent's definition. One approval here
  /// acts many times, so it is never allowed by a rule or a standing approval
  /// ([personAnswersEveryTime]).
  automationChange('automationChange', ActionDecisionDefault.prompt),

  /// Starting a run that spends for somebody else's work: a pipeline run, a
  /// conversation with an agent in another space, a retry or a resume.
  /// Prompts by default; a workspace may allow it by rule.
  runStart('runStart', ActionDecisionDefault.prompt);

  const ActionClass(this.wire, this.defaultDecisionHint);

  /// Stable wire/storage string.
  final String wire;

  /// The conservative built-in default when no rule matches (§2). TEN classes
  /// prompt out of the box (`fileDelete`, `gitPush`, `prCreate`, `prPublish`,
  /// `vendorSyncWrite`, `hostExecution` and the four [controlPlane] classes);
  /// the rest allow (the sandbox floor still applies).
  final ActionDecisionDefault defaultDecisionHint;

  /// The classes of an agent changing Control Center itself. A call that
  /// declares one acts with the authority of the person its run acts for, is
  /// refused to a run that acts for nobody, and its approval card is answered
  /// only by that person or a workspace admin.
  static const Set<ActionClass> controlPlane = {
    controlPlaneWrite,
    controlPlaneDelete,
    automationChange,
    runStart,
  };

  /// The classes no rule, autonomy profile or standing approval may allow:
  /// the most a workspace can say is `prompt`, so a person answers every
  /// call and none ever happens unattended.
  static const Set<ActionClass> personAnswersEveryTime = {
    controlPlaneDelete,
    automationChange,
  };

  /// Parses an [ActionClass] from its [wire] string, or null if unknown.
  static ActionClass? fromWire(String value) {
    for (final c in ActionClass.values) {
      if (c.wire == value) {
        return c;
      }
    }
    return null;
  }
}

/// The built-in default decision hint for an [ActionClass] (kept separate from
/// the resolver's `ActionDecision` so the enum stays dependency-free).
enum ActionDecisionDefault {
  /// Allow by default.
  allow,

  /// Prompt (ask once) by default.
  prompt,
}
