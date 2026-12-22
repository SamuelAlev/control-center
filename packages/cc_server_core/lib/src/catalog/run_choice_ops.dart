import 'package:cc_domain/cc_domain.dart' show RepoOpKind, ValidationException;
import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_domain/features/skills/domain/ports/repo_skills_port.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart' show AvailableRunModel, RunModelCatalog;
import 'package:cc_mcp/cc_mcp.dart'
    show RunModelChoice, RunModelList, RunModelListPort;

/// Wire shape of one `runModels.list` entry.
Map<String, Object?> runModelToWire(AvailableRunModel model) {
  final levels = model.model.thinkingLevels ?? const [];
  final fallback = model.model.defaultThinkingLevel;
  return {
    'ref': model.ref,
    'adapter_id': model.adapterId,
    'adapter_name':
        predefinedAdapters
            .where((a) => a.id == model.adapterId)
            .firstOrNull
            ?.name ??
        model.adapterId,
    'model_id': model.model.id,
    'name': model.model.name,
    'effort_levels': [
      for (final level in levels) {'id': level.id, 'label': level.label},
    ],
    'default_effort': levels.any((l) => l.id == fallback) ? fallback : null,
    'context_window': model.model.contextWindow,
  };
}

/// What a conversation's runs can be given, as a person picks it:
///
/// - `runModels.list {refresh}` → `{models, failed_lanes}`: every model the
///   workspace's runs can use ([runModelToWire]), lane by lane, and the
///   lanes whose list could not be read now (`{adapter_id, adapter_name}`):
///   no models and no failed lane is "nothing can run", a failed lane is
///   "unknown" (its stand-in models, Claude Code's family aliases, are
///   still listed for picking). A CLI lane that is not installed lists
///   nothing. `refresh` (a required bool) reads every lane again now
///   ("Check again", a picker's Retry), at most once per
///   [RunModelCatalog.refreshFloor]. The composer's model dialog, the Agent
///   node and Settings → Models read it.
/// - `skills.repoSkillsForWorkspace {}` → `{skills}`: the skills of the
///   workspace's linked repositories the caller may read
///   (`ListedSkill.toJson`). A repository whose code the caller cannot open
///   (their grant and their own forge sign-in) is left out.
List<RepoOp> buildRunChoiceOps({
  required RunModelCatalog models,
  required RepoSkillsPort repoSkills,
}) => [
  RepoOp(
    name: 'runModels.list',
    kind: RepoOpKind.read,
    minRole: WorkspaceRole.member,
    requiredArgs: ['refresh'],
    handler: (ctx) async {
      final refresh = ctx.args['refresh'];
      if (refresh is! bool) {
        throw const ValidationException('refresh must be a boolean.');
      }
      final listing = await models.listing(ctx.workspaceId!, refresh: refresh);
      return {
        'models': [for (final model in listing.models) runModelToWire(model)],
        'failed_lanes': [
          for (final lane in listing.failedLanes)
            {'adapter_id': lane.id, 'adapter_name': lane.name},
        ],
      };
    },
  ),
  RepoOp(
    name: 'skills.repoSkillsForWorkspace',
    kind: RepoOpKind.read,
    minRole: WorkspaceRole.member,
    handler: (ctx) async => {
      'skills': [
        for (final skill in await repoSkills.repoSkillsForWorkspace(
          workspaceId: ctx.workspaceId!,
          actingUserId: ctx.userId,
        ))
          skill.toJson(),
      ],
    },
  ),
];

/// [RunModelListPort] (`list_models`) over the server's [RunModelCatalog].
class RunModelCatalogListPort implements RunModelListPort {
  /// Creates a [RunModelCatalogListPort].
  RunModelCatalogListPort(this._catalog);

  final RunModelCatalog _catalog;

  @override
  Future<RunModelList> list({
    required String workspaceId,
    required String? actingUserId,
  }) async => RunModelList(
    models: [
      for (final model in await _catalog.list(workspaceId))
        RunModelChoice(adapterId: model.adapterId, model: model.model),
    ],
    workspaceDefault: await _catalog.workspaceDefault(workspaceId),
  );
}
