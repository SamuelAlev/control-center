import 'dart:convert';

import 'package:cc_domain/features/evals/domain/entities/evals_entities.dart';
import 'package:cc_domain/features/evals/domain/entities/skill_evaluation_campaign.dart';
import 'package:cc_domain/features/evals/domain/value_objects/eval_stored_values.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:drift/drift.dart';

/// Maps between the eval (PRD 21) table rows — [SessionRecordingsTableData],
/// [GoldenSessionsTableData], [EvalSuitesTableData], [EvalRunsTableData],
/// [AgentConfigVersionsTableData] — and their domain entities. Every entity
/// field maps 1:1 to a same-named column, so the mappers are direct copies.
class EvalsMapper {
  /// Creates an [EvalsMapper].
  const EvalsMapper();

  // ── Session recordings ──

  /// Session-recording row to domain.
  SessionRecording recordingFromRow(SessionRecordingsTableData row) =>
      SessionRecording(
        id: row.id,
        workspaceId: row.workspaceId,
        runLogId: row.runLogId,
        conversationId: row.conversationId,
        configHash: row.configHash,
        hashVersion: row.hashVersion,
        eventsRef: row.eventsRef,
        cassetteRef: row.cassetteRef,
        fixtureRef: row.fixtureRef,
        eventCount: row.eventCount,
        title: row.title,
        createdAt: row.createdAt,
      );

  /// Session recording to companion (full-row upsert).
  SessionRecordingsTableCompanion recordingToCompanion(SessionRecording r) =>
      SessionRecordingsTableCompanion(
        id: Value(r.id),
        workspaceId: Value(r.workspaceId),
        runLogId: Value(r.runLogId),
        conversationId: Value(r.conversationId),
        configHash: Value(r.configHash),
        hashVersion: Value(r.hashVersion),
        eventsRef: Value(r.eventsRef),
        cassetteRef: Value(r.cassetteRef),
        fixtureRef: Value(r.fixtureRef),
        eventCount: Value(r.eventCount),
        title: Value(r.title),
        createdAt: Value(r.createdAt),
      );

  // ── Golden sessions ──

  /// Golden-session row to domain.
  GoldenSession goldenFromRow(GoldenSessionsTableData row) => GoldenSession(
    id: row.id,
    workspaceId: row.workspaceId,
    adapterId: row.adapterId,
    modelId: row.modelId,
    recordingId: row.recordingId,
    mode: row.mode,
    name: row.name,
    enabled: row.enabled,
    lastStatus: row.lastStatus,
    lastScorecardJson: row.lastScorecardJson,
    blessedBy: row.blessedBy,
    blessedAt: row.blessedAt,
  );

  /// Golden session to companion (full-row upsert).
  GoldenSessionsTableCompanion goldenToCompanion(GoldenSession g) =>
      GoldenSessionsTableCompanion(
        id: Value(g.id),
        workspaceId: Value(g.workspaceId),
        adapterId: Value(g.adapterId),
        modelId: Value(g.modelId),
        recordingId: Value(g.recordingId),
        mode: Value(GoldenMode.parse(g.mode).wire),
        name: Value(g.name),
        enabled: Value(g.enabled),
        lastStatus: Value(GoldenStatus.parse(g.lastStatus).wire),
        lastScorecardJson: Value(g.lastScorecardJson),
        blessedBy: Value(g.blessedBy),
        blessedAt: Value(g.blessedAt),
      );

  // ── Eval suites ──

  /// Eval-suite row to domain.
  EvalSuite suiteFromRow(EvalSuitesTableData row) => EvalSuite(
    id: row.id,
    workspaceId: row.workspaceId,
    name: row.name,
    description: row.description,
    taskJson: row.taskJson,
    fixtureRef: row.fixtureRef,
    fixtureSha: row.fixtureSha,
    gradersJson: row.gradersJson,
    defaultBatchSize: row.defaultBatchSize,
    isStarter: row.isStarter,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
  );

  /// Eval suite to companion (full-row upsert).
  EvalSuitesTableCompanion suiteToCompanion(EvalSuite s) =>
      EvalSuitesTableCompanion(
        id: Value(s.id),
        workspaceId: Value(s.workspaceId),
        name: Value(s.name),
        description: Value(s.description),
        taskJson: Value(s.taskJson),
        fixtureRef: Value(s.fixtureRef),
        fixtureSha: Value(s.fixtureSha),
        gradersJson: Value(s.gradersJson),
        defaultBatchSize: Value(s.defaultBatchSize),
        isStarter: Value(s.isStarter),
        createdAt: Value(s.createdAt),
        updatedAt: Value(s.updatedAt),
      );

  // ── Eval runs ──

  /// Eval-run row to domain.
  EvalRun runFromRow(EvalRunsTableData row) => EvalRun(
    id: row.id,
    workspaceId: row.workspaceId,
    suiteId: row.suiteId,
    configHash: row.configHash,
    batchSize: row.batchSize,
    scorecardJson: row.scorecardJson,
    passRate: row.passRate,
    status: row.status,
    costMicros: row.costMicros,
    triggeredBy: row.triggeredBy,
    jobId: row.jobId,
    createdAt: row.createdAt,
    startedAt: row.startedAt,
    finishedAt: row.finishedAt,
  );

  /// Eval run to companion (full-row upsert).
  EvalRunsTableCompanion runToCompanion(EvalRun r) => EvalRunsTableCompanion(
    id: Value(r.id),
    workspaceId: Value(r.workspaceId),
    suiteId: Value(r.suiteId),
    configHash: Value(r.configHash),
    batchSize: Value(r.batchSize),
    scorecardJson: Value(r.scorecardJson),
    passRate: Value(r.passRate),
    status: Value(EvalRunStatus.parse(r.status).wire),
    costMicros: Value(r.costMicros),
    triggeredBy: Value(EvalTrigger.parse(r.triggeredBy).wire),
    jobId: Value(r.jobId),
    createdAt: Value(r.createdAt),
    startedAt: Value(r.startedAt),
    finishedAt: Value(r.finishedAt),
  );

  // ── Run config versions ──

  /// Config-version row to domain.
  AgentConfigVersion configVersionFromRow(AgentConfigVersionsTableData row) =>
      AgentConfigVersion(
        id: row.id,
        workspaceId: row.workspaceId,
        adapterId: row.adapterId,
        modelId: row.modelId,
        configHash: row.configHash,
        hashVersion: row.hashVersion,
        configJson: row.configJson,
        status: row.status,
        scorecardJson: row.scorecardJson,
        promotedBy: row.promotedBy,
        promotedAt: row.promotedAt,
        createdAt: row.createdAt,
      );

  /// Config version to companion (full-row upsert).
  AgentConfigVersionsTableCompanion configVersionToCompanion(
    AgentConfigVersion v,
  ) => AgentConfigVersionsTableCompanion(
    id: Value(v.id),
    workspaceId: Value(v.workspaceId),
    adapterId: Value(v.adapterId),
    modelId: Value(v.modelId),
    configHash: Value(v.configHash),
    hashVersion: Value(v.hashVersion),
    configJson: Value(v.configJson),
    status: Value(AgentConfigVersionStatus.parse(v.status).wire),
    scorecardJson: Value(v.scorecardJson),
    promotedBy: Value(v.promotedBy),
    promotedAt: Value(v.promotedAt),
    createdAt: Value(v.createdAt),
  );
  // ── Skill evaluation campaigns ──

  /// Decodes a campaign and checks its indexed identity and status against
  /// the canonical payload before returning it.
  SkillEvaluationCampaign skillCampaignFromRow(
    SkillEvalCampaignsTableData row,
  ) {
    final campaign = SkillEvaluationCampaign.fromJson(
      jsonDecode(row.payloadJson) as Map<String, dynamic>,
    );
    if (campaign.id != row.id ||
        campaign.workspaceId != row.workspaceId ||
        campaign.skillKey != row.skillKey ||
        campaign.status.name != row.status) {
      throw StateError('Skill campaign index and payload disagree');
    }
    return campaign;
  }

  /// Stores the canonical campaign payload alongside its queryable index.
  SkillEvalCampaignsTableCompanion skillCampaignToCompanion(
    SkillEvaluationCampaign campaign,
  ) => SkillEvalCampaignsTableCompanion(
    id: Value(campaign.id),
    workspaceId: Value(campaign.workspaceId),
    skillKey: Value(campaign.skillKey),
    status: Value(campaign.status.name),
    createdAt: Value(campaign.createdAt),
    payloadJson: Value(jsonEncode(campaign.toJson())),
  );

  /// Decodes an attempt and checks its indexed ownership and order against
  /// the canonical payload before returning it.
  SkillEvaluationAttemptRecord skillAttemptFromRow(
    SkillEvalAttemptsTableData row,
  ) {
    final attempt = SkillEvaluationAttemptRecord.fromJson(
      jsonDecode(row.payloadJson) as Map<String, dynamic>,
    );
    if (attempt.id != row.id ||
        attempt.workspaceId != row.workspaceId ||
        attempt.campaignId != row.campaignId ||
        attempt.ordinal != row.ordinal) {
      throw StateError('Skill attempt index and payload disagree');
    }
    return attempt;
  }

  /// Stores the canonical attempt payload alongside its queryable index.
  SkillEvalAttemptsTableCompanion skillAttemptToCompanion(
    SkillEvaluationAttemptRecord attempt,
  ) => SkillEvalAttemptsTableCompanion(
    id: Value(attempt.id),
    workspaceId: Value(attempt.workspaceId),
    campaignId: Value(attempt.campaignId),
    ordinal: Value(attempt.ordinal),
    payloadJson: Value(jsonEncode(attempt.toJson())),
  );

  /// Decodes a policy and checks its indexed opt-in state against the payload.
  SkillEvaluationPolicy skillPolicyFromRow(SkillEvalPoliciesTableData row) {
    final policy = SkillEvaluationPolicy.fromJson(
      jsonDecode(row.payloadJson) as Map<String, dynamic>,
    );
    if (policy.workspaceId != row.workspaceId ||
        policy.skillKey != row.skillKey ||
        policy.enabled != row.enabled) {
      throw StateError('Skill policy index and payload disagree');
    }
    return policy;
  }

  /// Stores the canonical policy payload alongside its opt-in index.
  SkillEvalPoliciesTableCompanion skillPolicyToCompanion(
    SkillEvaluationPolicy policy,
  ) => SkillEvalPoliciesTableCompanion(
    workspaceId: Value(policy.workspaceId),
    skillKey: Value(policy.skillKey),
    enabled: Value(policy.enabled),
    payloadJson: Value(jsonEncode(policy.toJson())),
  );
}
