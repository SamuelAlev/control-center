import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/plan_mode_contract.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mode_tool_policy.dart';
import 'package:cc_harness/loop.dart';
import 'package:cc_harness/tools.dart';

/// Everything a conversation [Mode] guarantees, declared once.
///
/// Mode rules used to live independently in the mode prompt, harness tool
/// registry, guard preset, MCP allow-lists, and sandbox policy — they drifted
/// (plan mode instructed plan-file writes after those tools were removed;
/// orchestrate once denied the effect class of its only output verb).
/// Every consumer projects from this table; capability sentences in the prompt
/// are generated from the materialized tool list (`buildCapabilityPreamble`).
///
/// Domain only: the kernel keeps [ToolSurfaceSpec] and [CompletionContract]
/// with no product semantics, so `cc_harness` never learns what a [Mode] is.
/// Dispatch materializes projections at the composition boundary.
class ModeCapabilityProfile {
  /// Creates a capability profile.
  const ModeCapabilityProfile({
    required this.mode,
    required this.label,
    required this.intent,
    required this.deliverableNoun,
    required this.ownVerbs,
    required this.requiredVerbs,
    required this.forbiddenVerbs,
    required this.maxTier,
    required this.deniedClasses,
    required this.worktreeWritable,
    this.sanctionedExitVerb,
    this.contractNudge,
    this.contractUnmetSummary,
  });

  /// The mode this profile describes.
  final Mode mode;

  /// Short human label, e.g. `plan (read-only)`. Used in the generated preamble
  /// and in UI that explains what a mode guarantees.
  final String label;

  /// One sentence stating what the agent is doing in this mode.
  final String intent;

  /// What the mode produces, as a noun (`plan`, `report`, `review`). Used to
  /// parameterize hand-authored guidance so it never hard-codes a verb.
  final String deliverableNoun;

  /// The mode's own verbs: pinned into the tool surface and exempt from the
  /// mode's class preset (`deniedClasses`), so a run is never denied the
  /// calls the mode exists for. The exemption skips only the mode preset:
  /// workspace and space rules, and the refusal of a run nobody acts for,
  /// still apply.
  final Set<String> ownVerbs;

  /// Verbs the run must call to have delivered anything (the completion
  /// contract); a subset of [ownVerbs]. Empty means the mode has no
  /// completion contract.
  final Set<String> requiredVerbs;

  /// Verbs named in the prompt as unavailable.
  ///
  /// Purely so a weak model does not burn turns narrating work it has no tool
  /// for. The absence of these tools is what enforces the gate — never this
  /// list (PRD 17 §8: "structural, not prompted").
  final Set<String> forbiddenVerbs;

  /// The sanctioned way out of this mode, if any (e.g. `exit_plan_mode`).
  final String? sanctionedExitVerb;

  /// Highest approval tier the mode admits.
  final ToolApprovalTier maxTier;

  /// Effect classes the mode refuses outright. Consumed by the guard's mode
  /// preset, which no longer keeps its own copy.
  final Set<ActionClass> deniedClasses;

  /// Whether bind-mounted worktrees are writable. Consumed by the sandbox
  /// policy resolver, which no longer keeps its own mode switch.
  final bool worktreeWritable;

  /// Text injected when the run would stop with [requiredVerbs] uncalled.
  final String? contractNudge;

  /// Run summary recorded when the contract is never satisfied.
  final String? contractUnmetSummary;

  /// Names that must survive every tool filter: the mode's own verbs, the exit verb,
  /// and the user-interaction tools (which ARE the approval mechanism, so gating
  /// them would deadlock a run that needs to ask something).
  Set<String> get pinnedVerbs => {
    ...ownVerbs,
    ...requiredVerbs,
    ?sanctionedExitVerb,
    ...interactionVerbs,
  };

  /// Tools that surface a question to the operator. Always available.
  ///
  /// Only `ask_user` exists: it renders a form in the run's conversation and
  /// blocks on the human's answer. The set used to name `ask_user_question` and
  /// `request_confirmation` as well — two MCP tool classes that were deleted
  /// rather than wired — so pinning them pinned nothing, and the ONE name that
  /// needed to survive every filter was absent from the list meant to protect
  /// it. A pinned name that matches no tool is inert, which is why this drifted
  /// without failing anything.
  static const Set<String> interactionVerbs = {'ask_user'};

  /// The kernel-level tool surface for this mode.
  ///
  /// `freeTier: read` is deliberate: the curated MCP allow-list constrains only
  /// write-tier-and-above tools, so adopting it cannot silently strip read tools
  /// from a read-only mode (or from a read-only subagent).
  ToolSurfaceSpec toToolSurfaceSpec() => ToolSurfaceSpec(
    maxTier: maxTier,
    allowNames: ModeToolPolicy.allowListFor(mode),
    denyNames: worktreeWritable ? const {} : ToolSurfaceSpec.worktreeMutators,
    pinnedNames: pinnedVerbs,
    deniedActionClasses: deniedClasses,
  );

  /// Which of this mode's admitted tools ride every request (the direct set,
  /// [ModeToolPolicy.directNamesFor], and the discovery tools), and which do
  /// not.
  ///
  /// [enabled] is the field kill switch (`--tool-deferral=off`): false means
  /// nothing is deferred.
  ///
  /// The mode's pinned verbs are unioned in unconditionally. A run must never
  /// have to DISCOVER the call that delivers its deliverable, and the same goes
  /// for the interaction verbs, which are how it asks a human anything.
  ToolResidencySpec toToolResidencySpec({bool enabled = true}) =>
      ToolResidencySpec(
        enabled: enabled,
        residentNames: {
          ...ModeToolPolicy.directNamesFor(mode),
          ...ModeToolPolicy.residentDiscovery,
          ...pinnedVerbs,
          ...interactionVerbs,
        },
      );

  /// The kernel-level completion contract, or null when the mode owes nothing.
  CompletionContract? toCompletionContract() {
    if (requiredVerbs.isEmpty) {
      return null;
    }
    return CompletionContract(
      id: '$deliverableNoun.delivered',
      requiredToolNames: requiredVerbs,
      nudge:
          contractNudge ??
          'You have not called '
              '${requiredVerbs.map((v) => '`$v`').join(' or ')}. '
              'Your $deliverableNoun does not exist until you do. Call it now, '
              'or say in one sentence why none is needed and stop.',
      unmetSummary:
          contractUnmetSummary ??
          'Ended without delivering a $deliverableNoun.',
    );
  }
}

/// The capability profile table — the single declaration.
///
/// Seeded from the behavior that already shipped, so the consumers that stopped
/// holding their own copies are pure refactors with their existing goldens as
/// proof. Plan and orchestrate mode pin their own verbs, which is what makes
/// their deliverables reachable.
const Map<Mode, ModeCapabilityProfile> modeCapabilityProfiles = {
  Mode.chat: ModeCapabilityProfile(
    mode: Mode.chat,
    label: 'chat',
    intent: 'You are doing the work, not planning it.',
    deliverableNoun: 'result',
    ownVerbs: {},
    requiredVerbs: {},
    forbiddenVerbs: {},
    maxTier: ToolApprovalTier.exec,
    deniedClasses: {},
    worktreeWritable: true,
  ),
  Mode.review: ModeCapabilityProfile(
    mode: Mode.review,
    label: 'review (read-only)',
    intent: 'You are reviewing a change, not making one.',
    deliverableNoun: 'review',
    // Review findings accumulate through `add_review_node` and are published by
    // `finalize_review`, both of which may legitimately be called zero times
    // (a pipeline agent running in review mode completes a ticket instead), so
    // review carries no completion contract.
    ownVerbs: {},
    requiredVerbs: {},
    forbiddenVerbs: {'write', 'edit', 'apply_patch', 'bash'},
    maxTier: ToolApprovalTier.write,
    deniedClasses: _readOnlyDeniedClasses,
    worktreeWritable: false,
  ),
  Mode.plan: ModeCapabilityProfile(
    mode: Mode.plan,
    label: 'plan (read-only)',
    intent: 'You are planning a request, not executing it.',
    deliverableNoun: 'plan',
    ownVerbs: planModeRequiredVerbs,
    requiredVerbs: planModeRequiredVerbs,
    forbiddenVerbs: planModeForbiddenVerbs,
    sanctionedExitVerb: planModeExitVerb,
    maxTier: ToolApprovalTier.write,
    deniedClasses: _readOnlyDeniedClasses,
    worktreeWritable: false,
    contractNudge: planModeContractNudge,
    contractUnmetSummary: planModeContractUnmetSummary,
  ),
  Mode.orchestrate: ModeCapabilityProfile(
    mode: Mode.orchestrate,
    label: 'orchestrate (read-only)',
    intent:
        'You are splitting the work across child conversations and '
        'following them, not doing it yourself.',
    deliverableNoun: 'report',
    ownVerbs: orchestrateModeOwnVerbs,
    requiredVerbs: orchestrateModeRequiredVerbs,
    forbiddenVerbs: {
      'write',
      'edit',
      'apply_patch',
      'bash',
      'create_ticket',
      'close_ticket',
      'fail_ticket',
    },
    maxTier: ToolApprovalTier.write,
    deniedClasses: _readOnlyDeniedClasses,
    worktreeWritable: false,
    contractNudge: orchestrateModeContractNudge,
    contractUnmetSummary: orchestrateModeContractUnmetSummary,
  ),
};

/// Effect classes every read-only mode refuses.
///
/// Note what is NOT here: `networkEgress` and `secretAccess` stay at their
/// built-in defaults, because research is the entire point of a read-only mode.
const Set<ActionClass> _readOnlyDeniedClasses = {
  ActionClass.fileDelete,
  ActionClass.fileWriteOutsideWorktree,
  ActionClass.gitCommit,
  ActionClass.gitPush,
  ActionClass.prCreate,
  ActionClass.prPublish,
  ActionClass.vendorSyncWrite,
  ActionClass.packageInstall,
  ActionClass.workspaceMutation,
  ActionClass.processSpawn,
  // Booting and driving a machine is not reading, whatever the machine is
  // disposable. A review/plan-mode agent that needs to see a page asks for a
  // mode that can.
  ActionClass.enclosureControl,
  // Running the worktree's code on the host changes the stack under review.
  ActionClass.hostExecution,
  // Reviewing or planning changes nothing in Control Center either.
  ...ActionClass.controlPlane,
};

/// The profile for [mode]. Total — every mode has one.
ModeCapabilityProfile profileFor(Mode mode) => modeCapabilityProfiles[mode]!;
