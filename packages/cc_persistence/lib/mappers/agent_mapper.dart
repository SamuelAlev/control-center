import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/value_objects/agent_lifecycle_status.dart';
import 'package:cc_domain/core/domain/value_objects/agent_role.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/core/domain/value_objects/agent_visibility.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';

/// Agent mapper.
class AgentMapper {
  /// Creates a new [AgentMapper].
  const AgentMapper();

  /// To domain.
  Agent toDomain(
    AgentsTableData row, {
    AgentVisibility visibility = AgentVisibility.workspace,
  }) {
    final skillsList = row.skills
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList(growable: false);
    return Agent(
      id: row.id,
      name: row.name,
      title: row.title,
      agentMdPath: row.agentMdPath,
      workspaceId: row.workspaceId,
      reportsTo: row.reportsTo,
      skills: AgentSkills(skillsList),
      persona: row.persona,
      systemPrompt: row.systemPrompt,
      adapterId: row.adapterId,
      modelId: row.modelId,
      strictMode: row.strictMode,
      effort: row.effort,
      contextSize: row.contextSize,
      role: AgentRole.tryParse(row.role),
      monthlyBudgetMicros: row.monthlyBudgetMicros,
      silenceTimeoutMinutes: row.silenceTimeoutMinutes,
      maxConcurrentTasks: row.maxConcurrentTasks,
      visibility: visibility,
      lifecycleStatus: AgentLifecycleStatus.fromStorage(row.lifecycleStatus),
      budgetPolicyId: row.budgetPolicyId,
      runtimeProfileId: row.runtimeProfileId,
      createdAt: row.createdAt,
    );
  }

  /// To domain list.
  List<Agent> toDomainList(List<AgentsTableData> rows) =>
      rows.map(toDomain).toList(growable: false);
}
