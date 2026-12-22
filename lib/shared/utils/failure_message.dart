import 'package:cc_data/cc_data.dart' show refusesWorkspaceDefaultRunSettings;
import 'package:cc_domain/cc_domain.dart'
    show
        AgentBusRefusedException,
        ChildConversationRefusedException,
        ConversationArchivedException,
        PipelineCapRefusedException,
        RunSettingsMissingException,
        SpaceArchivedException,
        SpaceMemoryConflictException,
        SpaceMemoryRefusedException,
        TicketAiStartRefusedException;
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart'
    show modelOverrideInvalidKind;
import 'package:cc_domain/core/domain/value_objects/workspace_storage_state.dart'
    show workspaceReadOnlyKind;
import 'package:cc_domain/features/messaging/domain/services/agent_bus_limits.dart'
    show AgentBusRefusal;
import 'package:cc_domain/features/pipelines/domain/ports/pipeline_budget_gate.dart'
    show kPipelineCapMaxMicros;
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart'
    show TicketAiStart;
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:control_center/l10n/app_localizations.dart';
import 'package:intl/intl.dart' show NumberFormat;

// Features read refusals here, not from the RPC adapters.
export 'package:cc_data/cc_data.dart' show refusesWorkspaceDefaultRunSettings;

/// The `data.kind` values the server refuses with when storage, a deleted
/// workspace, a request still in flight or a refused restore is the reason.
///
/// Mirrors the server's constants (`rpc_exception_mapper.dart`,
/// `WorkspaceImportRefusal`); the client reads the kind and words it, never
/// the message.
abstract final class StorageRefusalKinds {
  /// The database stayed locked past the timeout; retrying works.
  static const busy = 'storage.busy';

  /// The server's disk is full.
  static const full = 'storage.full';

  /// A read hit damage in the workspace's file.
  static const damaged = 'storage.damaged';

  /// A write to a workspace whose file failed its integrity check.
  static const readOnly = workspaceReadOnlyKind;

  /// The file was written by a newer server version.
  static const newerSchema = 'storage.newer_schema';

  /// The file is not this product's database.
  static const foreignFile = 'storage.foreign_file';

  /// The workspace was deleted.
  static const workspaceDeleted = 'workspace.deleted';

  /// The same request is still being processed.
  static const idempotencyInProgress = 'idempotency.in_progress';

  /// Restore/import: no file at that path.
  static const importMissingSource = 'import.missing_source';

  /// Restore/import: the file fails its integrity check.
  static const importDamaged = 'import.damaged';

  /// Restore/import: the file differs from its snapshot's checksum.
  static const importChecksumMismatch = 'import.checksum_mismatch';

  /// Restore/import: written by a newer server.
  static const importNewerSchema = 'import.newer_schema';

  /// Restore/import: not a workspace database.
  static const importForeignFile = 'import.foreign_file';

  /// Restore/import: could not be brought to this server's schema.
  static const importSchemaMismatch = 'import.schema_mismatch';

  /// Restore/import: would take over links of another workspace.
  static const importRouteConflict = 'import.route_conflict';
}

/// The localized sentence for a storage, deleted-workspace, in-flight or
/// restore refusal named [kind], or null for any other kind.
///
/// For a lane that carries the kind outside a [RemoteRpcException] (the HTTP
/// restore route answers `{error, kind}`). Says what happened and what the
/// person can do; never the database's own words, a path or a version.
String? storageRefusalMessageForKind(
  AppLocalizations l10n,
  String? kind,
) => switch (kind) {
  StorageRefusalKinds.busy => l10n.refusalStorageBusy,
  StorageRefusalKinds.full => l10n.refusalStorageFull,
  StorageRefusalKinds.damaged => l10n.refusalStorageDamaged,
  StorageRefusalKinds.readOnly => l10n.refusalStorageReadOnly,
  StorageRefusalKinds.newerSchema => l10n.refusalStorageNewerSchema,
  StorageRefusalKinds.foreignFile => l10n.refusalStorageForeignFile,
  StorageRefusalKinds.workspaceDeleted => l10n.refusalWorkspaceDeleted,
  StorageRefusalKinds.idempotencyInProgress =>
    l10n.refusalIdempotencyInProgress,
  StorageRefusalKinds.importMissingSource => l10n.refusalImportMissingSource,
  StorageRefusalKinds.importDamaged => l10n.refusalImportDamaged,
  StorageRefusalKinds.importChecksumMismatch =>
    l10n.refusalImportChecksumMismatch,
  StorageRefusalKinds.importNewerSchema => l10n.refusalImportNewerSchema,
  StorageRefusalKinds.importForeignFile => l10n.refusalImportForeignFile,
  StorageRefusalKinds.importSchemaMismatch => l10n.refusalImportSchemaMismatch,
  StorageRefusalKinds.importRouteConflict => l10n.refusalImportRouteConflict,
  _ => null,
};

/// The `data.kind` of [error]: the kind a [RemoteRpcException] carries, or
/// the kind of a typed refusal ([RunSettingsMissingException],
/// [AgentBusRefusedException], [ChildConversationRefusedException],
/// [PipelineCapRefusedException], [TicketAiStartRefusedException],
/// [SpaceMemoryConflictException], [SpaceMemoryRefusedException],
/// [ConversationArchivedException] and [SpaceArchivedException]).
String? refusalKindOf(Object? error) => switch (error) {
  RunSettingsMissingException() => RunSettingsMissingException.kind,
  AgentBusRefusedException(:final code) => code,
  ChildConversationRefusedException(:final code) => code,
  PipelineCapRefusedException(:final code) => code,
  TicketAiStartRefusedException(:final code) => code,
  SpaceMemoryConflictException() => SpaceMemoryConflictException.kind,
  SpaceMemoryRefusedException(:final code) => code,
  // Archived conversation or space, also as a client finds it first.
  ConversationArchivedException(:final code) => code,
  RemoteRpcException(:final data) => switch (data) {
    {'kind': final String kind} => kind,
    _ => null,
  },
  _ => null,
};

/// The `data.kind` a decision on a plan that is no longer proposed is
/// refused with (`messaging.approvePlan`, `messaging.rejectPlan`).
const String planAlreadyDecidedKind = 'plan_already_decided';

/// The `data.kind` of a run, retry or checker on a model the workspace
/// cannot run (`RunActorResolver.unavailableKind` on the server).
const String runSettingsUnavailableKind = 'run_settings_unavailable';

/// The `data.kind` `budget.setForWorkspace` refuses a value out of range
/// with.
const String workspaceBudgetInvalidKind = 'workspace_budget_invalid';

/// The `data.kind` of a goal checker the workspace cannot run.
const String goalCheckerUnavailableKind = 'goal_checker_unavailable';

/// The `data.kind` of answering an approval only the person the agent works
/// for, or a workspace admin, may answer.
const String approvalAuthorityRequiredKind = 'approval_authority_required';

/// The `data.kind` of storing an allow rule for an action class a person
/// answers every time.
const String personAnswersEveryTimeKind = 'person_answers_every_time';

/// The localized sentence for a run refusal named [kind]: no model to run on,
/// an agent bus limit, a child conversation refusal, a plan already decided,
/// a pipeline run's cap, a ticket that cannot be started with AI, a goal
/// checker or workspace budget the server refused, or an approval this
/// person may not answer. Null for any other kind.
String? runRefusalMessageForKind(AppLocalizations l10n, String? kind) =>
    switch (kind) {
      RunSettingsMissingException.kind => l10n.runSettingsMissing,
      // A message, retry or dispatch into an archived tree.
      ConversationArchivedException.kind => l10n.refusalConversationArchived,
      // Anything started or opened in an archived space.
      SpaceArchivedException.kind => l10n.refusalSpaceArchived,
      runSettingsUnavailableKind => l10n.refusalRunSettingsUnavailable,
      modelOverrideInvalidKind => l10n.refusalModelOverrideInvalid,
      // A read-only run refused before it starts (no sandbox, or a backend
      // that cannot hold a run to reading); a wake says the same.
      'sandbox_unavailable' => l10n.wakeKindSandboxUnavailable,
      'read_only_unavailable' => l10n.wakeKindReadOnlyUnavailable,
      workspaceBudgetInvalidKind => l10n.refusalWorkspaceBudgetInvalid,
      goalCheckerUnavailableKind => l10n.refusalGoalCheckerUnavailable,
      approvalAuthorityRequiredKind => l10n.refusalApprovalAuthorityRequired,
      personAnswersEveryTimeKind => l10n.refusalPersonAnswersEveryTime,
      AgentBusRefusal.turnCeilingKind => l10n.refusalAgentTurnCeiling,
      AgentBusRefusal.busyKind => l10n.refusalAgentBusBusy,
      AgentBusRefusal.depthExceededKind => l10n.refusalAgentDepthExceeded,
      AgentBusRefusal.rosterFullKind => l10n.refusalAgentRosterFull,
      AgentBusRefusal.tooLongKind => l10n.refusalAgentMessageTooLong,
      AgentBusRefusal.rateLimitedKind => l10n.refusalAgentRateLimited,
      AgentBusRefusal.replyCycleKind => l10n.refusalAgentReplyCycle,
      AgentBusRefusal.badReplyKind => l10n.refusalAgentBadReply,
      AgentBusRefusal.answeredKind => l10n.refusalAgentQuestionAnswered,
      AgentBusRefusal.titleTakenKind => l10n.refusalAgentTitleTaken,
      AgentBusRefusal.titleInvalidKind => l10n.refusalAgentTitleInvalid,
      AgentBusRefusal.unknownTitleKind => l10n.refusalAgentUnknownTitle,
      AgentBusRefusal.childClosedKind => l10n.refusalAgentChildClosed,
      ChildConversationRefusedException.notChildKind =>
        l10n.refusalConversationNotChild,
      ChildConversationRefusedException.childModeKind =>
        l10n.refusalConversationChildMode,
      ChildConversationRefusedException.childTargetKind =>
        l10n.refusalConversationChildTarget,
      ChildConversationRefusedException.childArchiveKind =>
        l10n.refusalConversationChildArchive,
      ChildConversationRefusedException.childForkKind =>
        l10n.refusalConversationChildFork,
      planAlreadyDecidedKind => l10n.refusalPlanAlreadyDecided,
      PipelineCapRefusedException.notYoursKind =>
        l10n.refusalPipelineRunNotYours,
      PipelineCapRefusedException.invalidKind => l10n.refusalPipelineCapInvalid(
        NumberFormat.simpleCurrency(
          locale: l10n.localeName,
          name: 'USD',
          decimalDigits: 0,
        ).format(kPipelineCapMaxMicros / 1000000),
      ),
      PipelineCapRefusedException.changedKind => l10n.refusalPipelineCapChanged,
      TicketAiStart.alreadyStartedKind => l10n.refusalTicketAlreadyStarted,
      TicketAiStart.closedKind => l10n.refusalTicketClosed,
      TicketAiStart.noSpaceKind => l10n.refusalTicketSpaceMissing,
      _ => null,
    };

/// The `data.kind` `workspace_settings.set` is refused with for a key the
/// server owns.
const String workspaceSettingReservedKind = 'workspace_setting_reserved';

/// The localized sentence for a space memory refusal named [kind]: a save
/// over an older version, a text over the limit or a full attachment list.
/// Null for any other kind.
String? spaceMemoryRefusalMessageForKind(AppLocalizations l10n, String? kind) =>
    switch (kind) {
      SpaceMemoryConflictException.kind => l10n.spaceMemoryRefusalConflict,
      SpaceMemoryRefusedException.tooLongKind => l10n.spaceMemoryRefusalTooLong,
      SpaceMemoryRefusedException.attachmentsFullKind =>
        l10n.spaceMemoryRefusalAttachmentsFull,
      _ => null,
    };

/// The localized sentence for [error] when the server refused it for a
/// storage reason, a deleted workspace, a request still in flight or a
/// refused restore (see [StorageRefusalKinds]); null for anything else.
///
/// Read by `data.kind`, never by message text.
String? storageRefusalMessage(AppLocalizations l10n, Object error) =>
    storageRefusalMessageForKind(l10n, refusalKindOf(error));

/// What a failed action says when the caller has no sentence of its own.
///
/// The storage refusal when there is one ([storageRefusalMessage]), else the
/// run refusal ([runRefusalMessageForKind]), else the space memory refusal
/// ([spaceMemoryRefusalMessageForKind]) or a reserved workspace setting
/// ([workspaceSettingReservedKind]), else the server's own message
/// for a [RemoteRpcException] (authored client-safe on the server), else
/// [AppLocalizations.failedWithError] around the error.
String failureMessage(AppLocalizations l10n, Object error) {
  final kind = refusalKindOf(error);
  final refusal =
      // A default the server cannot run is not "that model": say which.
      (refusesWorkspaceDefaultRunSettings(error)
          ? l10n.refusalRunSettingsDefaultUnavailable
          : null) ??
      storageRefusalMessageForKind(l10n, kind) ??
      runRefusalMessageForKind(l10n, kind) ??
      spaceMemoryRefusalMessageForKind(l10n, kind) ??
      (kind == workspaceSettingReservedKind
          ? l10n.refusalWorkspaceSettingReserved
          : null);
  if (refusal != null) {
    return refusal;
  }
  if (error is RemoteRpcException && error.message.isNotEmpty) {
    return error.message;
  }
  return l10n.failedWithError('$error');
}
