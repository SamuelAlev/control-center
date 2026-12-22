import 'package:cc_domain/cc_domain.dart' show ValidationException;
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_domain/features/skills/domain/entities/listed_skill.dart';
import 'package:cc_domain/features/skills/domain/ports/repo_skills_port.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_infra/cc_infra.dart'
    show AvailableRunModel, RunModelCatalog, RunModelListing;
import 'package:cc_server_core/src/catalog/run_choice_ops.dart';
import 'package:test/test.dart';

/// `runModels.list` and `skills.repoSkillsForWorkspace`: both read the
/// caller's workspace only, the model list carries each lane's name and the
/// effort levels a model offers, and the repository skills are asked for as
/// the caller (whose grant and forge sign-in decide what they may read).
void main() {
  late _Catalog catalog;
  late _RepoSkills repoSkills;
  late List<RepoOp> ops;

  setUp(() {
    catalog = _Catalog();
    repoSkills = _RepoSkills();
    ops = buildRunChoiceOps(models: catalog, repoSkills: repoSkills);
  });

  Future<Map<String, Object?>> call(
    String name, {
    Map<String, dynamic> args = const {'refresh': false},
  }) async => Map<String, Object?>.from(
    await ops
            .firstWhere((o) => o.name == name)
            .handler(
              RepoOpContext(
                args: args,
                workspaceId: 'ws-1',
                deviceId: 'device-1',
                userId: 'user-1',
              ),
            )
        as Map,
  );

  test('runModels.list lists the workspace\'s models with their lane and '
      'effort levels', () async {
    final answer = await call('runModels.list');
    final models = answer['models']! as List;
    expect(answer['failed_lanes'], <Object?>[]);

    expect(catalog.asked, [('ws-1', false)]);
    expect(models, [
      {
        'ref': 'claude-code/opus',
        'adapter_id': 'claude-code',
        'adapter_name': 'Claude Code',
        'model_id': 'opus',
        'name': 'Opus',
        'effort_levels': [
          {'id': 'low', 'label': 'Low'},
          {'id': 'high', 'label': 'High'},
        ],
        'default_effort': 'high',
        'context_window': 200000,
      },
      {
        'ref': 'my-lane/m-1',
        'adapter_id': 'my-lane',
        'adapter_name': 'my-lane',
        'model_id': 'm-1',
        'name': 'M 1',
        'effort_levels': <Object?>[],
        'default_effort': null,
        'context_window': null,
      },
    ]);
  });

  test('runModels.list names a lane whose list failed, so a client tells '
      '"unknown" from "nothing can run"', () async {
    catalog.failed = [builtInAdapter];
    expect(await call('runModels.list'), {
      'models': hasLength(2),
      'failed_lanes': [
        {'adapter_id': 'cc-harness', 'adapter_name': builtInAdapter.name},
      ],
    });
    catalog
      ..models = const []
      ..failed = const [];
    expect(await call('runModels.list'), {
      'models': <Object?>[],
      'failed_lanes': <Object?>[],
    });
  });

  test(
    'runModels.list passes refresh through and needs it as a bool',
    () async {
      await call('runModels.list', args: {'refresh': true});
      expect(catalog.asked, [('ws-1', true)]);
      expect(ops.firstWhere((o) => o.name == 'runModels.list').requiredArgs, [
        'refresh',
      ]);
      await expectLater(
        call('runModels.list', args: {'refresh': 'yes'}),
        throwsA(isA<ValidationException>()),
      );
    },
  );

  test('skills.repoSkillsForWorkspace asks as the caller', () async {
    expect(await call('skills.repoSkillsForWorkspace'), {
      'skills': <Object?>[],
    });
    expect(repoSkills.asked, [('ws-1', 'user-1')]);
  });
}

class _Catalog implements RunModelCatalog {
  final asked = <(String, bool)>[];
  List<AvailableRunModel> models = _models;
  List<Adapter> failed = const [];

  @override
  Future<RunModelListing> listing(
    String workspaceId, {
    bool refresh = false,
  }) async {
    asked.add((workspaceId, refresh));
    return RunModelListing(models: models, failedLanes: failed);
  }

  static const List<AvailableRunModel> _models = [
    AvailableRunModel(
      adapterId: 'claude-code',
      model: AcpModel(
        id: 'opus',
        name: 'Opus',
        contextWindow: 200000,
        thinkingLevels: [
          ThinkingLevel(id: 'low', label: 'Low'),
          ThinkingLevel(id: 'high', label: 'High'),
        ],
        defaultThinkingLevel: 'high',
      ),
    ),
    AvailableRunModel(
      adapterId: 'my-lane',
      model: AcpModel(id: 'm-1', name: 'M 1'),
    ),
  ];

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}

class _RepoSkills implements RepoSkillsPort {
  final asked = <(String, String)>[];

  @override
  Future<List<ListedSkill>> repoSkillsForWorkspace({
    required String workspaceId,
    required String actingUserId,
  }) async {
    asked.add((workspaceId, actingUserId));
    return const [];
  }
}
