import 'dart:async';

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/repositories/agent_repository.dart';
import 'package:cc_domain/core/domain/value_objects/agent_visibility.dart';
import 'package:cc_persistence/database/cross_workspace_queries.dart';
import 'package:cc_persistence/database/daos/agent_dao.dart';
import 'package:cc_persistence/database/daos/rebac_dao.dart';
import 'package:cc_persistence/database/workspace/workspace_database.dart';
import 'package:cc_persistence/database/workspace_database_manager.dart';
import 'package:cc_persistence/mappers/agent_mapper.dart';
import 'package:drift/drift.dart' as drift;

/// Drift DAO-backed implementation of [AgentRepository].
///
/// Holds the [WorkspaceDatabaseManager] and resolves
/// `_dbs.of(workspaceId).agentDao` per call: agents live in their workspace's
/// own database file, so the workspace id picks the file before any SQL runs.
/// [watchAll] is the one read that spans files. Visibility is derived from
/// `rebac_tuples` (`object_type = 'agent'`).
class DaoAgentRepository implements AgentRepository {
  /// Creates a [DaoAgentRepository] over the per-workspace databases.
  DaoAgentRepository(this._dbs) : _cross = CrossWorkspaceQueries(_dbs);

  final WorkspaceDatabaseManager _dbs;
  final CrossWorkspaceQueries _cross;
  final AgentMapper _mapper = const AgentMapper();

  AgentDao _dao(String workspaceId) => _dbs.of(workspaceId).agentDao;
  RebacDao _rebac(String workspaceId) => _dbs.of(workspaceId).rebacDao;

  /// CROSS-WORKSPACE BY DESIGN: the dashboard's all-agents view (plus process
  /// detection and the startup reconcilers) is defined over every workspace, so
  /// this watch merges one stream per workspace file. Sorted by name to restore
  /// the global order concatenation loses. A workspace-scoped surface uses
  /// [watchByWorkspace].
  @override
  Stream<List<Agent>> watchAll() => _cross
      .mergeStreams(_watchWorkspaceAgents, sort: (a, b) => a.name.compareTo(b.name));

  @override
  Stream<List<Agent>> watchByWorkspace(String workspaceId) =>
      _watchWorkspaceAgents(_dbs.of(workspaceId));

  Stream<List<Agent>> _watchWorkspaceAgents(WorkspaceDatabase db) {
    final workspaceId = db.workspaceId;
    return Stream<List<Agent>>.multi((out) {
      List<AgentsTableData>? latestAgents;
      List<RebacTuplesTableData>? latestTuples;

      void emitIfReady() {
        final agents = latestAgents;
        final tuples = latestTuples;
        if (agents == null || tuples == null || out.isClosed) {
          return;
        }
        out.add(_mapWithTuples(workspaceId, agents, tuples));
      }

      final agentSub = db.agentDao.watchByWorkspace(workspaceId).listen((rows) {
        latestAgents = rows;
        emitIfReady();
      }, onError: out.addError);
      final tupleSub = db.rebacDao
          .watchTuplesForObjectType(workspaceId, 'agent')
          .listen((rows) {
            latestTuples = rows;
            emitIfReady();
          }, onError: out.addError);
      out.onCancel = () async {
        await agentSub.cancel();
        await tupleSub.cancel();
      };
    });
  }

  List<Agent> _mapWithTuples(
    String workspaceId,
    List<AgentsTableData> rows,
    List<RebacTuplesTableData> tuples,
  ) {
    final byAgent = <String, List<RebacTuplesTableData>>{};
    for (final t in tuples) {
      byAgent.putIfAbsent(t.objectId, () => []).add(t);
    }
    return [
      for (final row in rows)
        _mapper.toDomain(
          row,
          visibility: _visibilityFromTuples(
            workspaceId,
            byAgent[row.id] ?? const [],
          ),
        ),
    ];
  }

  AgentVisibility _visibilityFromTuples(
    String workspaceId,
    List<RebacTuplesTableData> tuples,
  ) {
    // No tuple is nobody's grant (an owner who left the workspace, a revoked
    // share): private. Reading it as shared would publish the agent to every
    // member on its next save.
    final isWorkspaceShared = tuples.any(
      (t) =>
          t.subjectType == 'workspace' &&
          t.subjectId == workspaceId &&
          t.subjectRelation == 'member',
    );
    return isWorkspaceShared
        ? AgentVisibility.workspace
        : AgentVisibility.private;
  }

  @override
  Future<Agent?> getById(String workspaceId, String id) async {
    final row = await _dao(workspaceId).getById(id);
    if (row == null) {
      return null;
    }
    final tuples = await _rebac(
      workspaceId,
    ).tuplesForObject(workspaceId, 'agent', id);
    return _mapper.toDomain(
      row,
      visibility: _visibilityFromTuples(workspaceId, tuples),
    );
  }

  @override
  Future<Agent?> findByWorkspaceAndName(String workspaceId, String name) async {
    final row = await _dao(
      workspaceId,
    ).getByWorkspaceAndName(workspaceId, name);
    if (row == null) {
      return null;
    }
    final tuples = await _rebac(
      workspaceId,
    ).tuplesForObject(workspaceId, 'agent', row.id);
    return _mapper.toDomain(
      row,
      visibility: _visibilityFromTuples(workspaceId, tuples),
    );
  }

  @override
  Future<void> upsert(Agent agent) async {
    final db = _dbs.of(agent.workspaceId);
    await db.transaction(() async {
      await db.agentDao.upsert(
        AgentsTableCompanion(
          id: drift.Value(agent.id),
          name: drift.Value(agent.name),
          title: drift.Value(agent.title),
          agentMdPath: drift.Value(agent.agentMdPath),
          workspaceId: drift.Value(agent.workspaceId),
          reportsTo: drift.Value.absentIfNull(agent.reportsTo),
          skills: drift.Value(agent.skills.join(',')),
          persona: drift.Value.absentIfNull(agent.persona),
          systemPrompt: drift.Value.absentIfNull(agent.systemPrompt),
          adapterId: drift.Value.absentIfNull(agent.adapterId),
          modelId: drift.Value.absentIfNull(agent.modelId),
          strictMode: drift.Value(agent.strictMode),
          effort: drift.Value.absentIfNull(agent.effort),
          contextSize: drift.Value.absentIfNull(agent.contextSize),
          role: drift.Value.absentIfNull(agent.role?.name),
          monthlyBudgetMicros: drift.Value(agent.monthlyBudgetMicros),
          silenceTimeoutMinutes: drift.Value.absentIfNull(
            agent.silenceTimeoutMinutes,
          ),
          maxConcurrentTasks: drift.Value(agent.maxConcurrentTasks),
          lifecycleStatus: drift.Value(agent.lifecycleStatus.name),
          budgetPolicyId: drift.Value.absentIfNull(agent.budgetPolicyId),
          runtimeProfileId: drift.Value.absentIfNull(agent.runtimeProfileId),
          createdAt: drift.Value(agent.createdAt),
        ),
      );
      if (agent.visibility == AgentVisibility.private) {
        await db.rebacDao.deleteForObjectAndSubject(
          workspaceId: agent.workspaceId,
          objectType: 'agent',
          objectId: agent.id,
          subjectType: 'workspace',
          subjectId: agent.workspaceId,
          subjectRelation: 'member',
        );
        final existing = await db.rebacDao.tuplesForObject(
          agent.workspaceId,
          'agent',
          agent.id,
        );
        if (!existing.any((t) => t.relation == 'owner')) {
          await db.rebacDao.insertTupleIfAbsent(
            RebacTuplesTableCompanion.insert(
              workspaceId: agent.workspaceId,
              objectType: 'agent',
              objectId: agent.id,
              relation: 'owner',
              subjectType: 'workspace',
              subjectId: agent.workspaceId,
              subjectRelation: const drift.Value('admin'),
            ),
          );
        }
      } else {
        await db.rebacDao.insertTupleIfAbsent(
          RebacTuplesTableCompanion.insert(
            workspaceId: agent.workspaceId,
            objectType: 'agent',
            objectId: agent.id,
            relation: 'runner',
            subjectType: 'workspace',
            subjectId: agent.workspaceId,
            subjectRelation: const drift.Value('member'),
          ),
        );
      }
    });
  }

  @override
  Future<void> delete(String workspaceId, String id) =>
      _dao(workspaceId).deleteById(id).then((_) {});
}
