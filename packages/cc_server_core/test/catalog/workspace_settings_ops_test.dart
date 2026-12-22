import 'dart:async';

import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_host/cc_host.dart';
import 'package:cc_server_core/src/catalog/workspace_settings_ops.dart';
import 'package:test/test.dart';

class _Settings implements WorkspaceSettingsRepository {
  final rows = <String, String>{
    'branch.prefix': 'cc/',
    'agent_prompts.token': 'secret-token',
    'pipelines.seeded_builtin_triggers': '["a"]',
  };
  final writes = <String>[];

  @override
  Future<String?> get(String workspaceId, String key) async => rows[key];

  @override
  Future<Map<String, String>> getAll(String workspaceId) async => {...rows};

  @override
  Stream<Map<String, String>> watchAll(String workspaceId) =>
      Stream.value({...rows});

  @override
  Future<void> set(String workspaceId, String key, String? value) async {
    writes.add(key);
  }
}

void main() {
  late _Settings settings;
  late List<RepoOp> ops;

  setUp(() {
    settings = _Settings();
    ops = buildWorkspaceSettingsOps(settings);
  });

  Future<Object?> run(String op, Map<String, Object?> args) => ops
      .singleWhere((o) => o.name == op)
      .handler(
        RepoOpContext(
          args: {'workspace_id': 'ws1', ...args},
          workspaceId: 'ws1',
          deviceId: 'dev',
          userId: 'u1',
        ),
      );

  test('getAll hands out no row the server keeps for itself', () async {
    final result = await run('workspace_settings.getAll', {});
    expect((result! as Map)['settings'], {'branch.prefix': 'cc/'});
  });

  test('the watch filters the same rows', () async {
    final frame = clientWorkspaceSettings(await settings.watchAll('ws1').first);
    expect(frame.keys, ['branch.prefix']);
    expect(
      kServerWorkspaceSettingKeys,
      containsAll(['agent_prompts.token', 'pipelines.seeded_builtin_triggers']),
    );
  });

  test('set refuses the server rows and stores the rest', () async {
    for (final key in kServerWorkspaceSettingKeys) {
      await expectLater(
        run('workspace_settings.set', {'key': key, 'value': 'x'}),
        throwsA(
          isA<ValidationException>().having(
            (e) => e.code,
            'code',
            'workspace_setting_reserved',
          ),
        ),
      );
    }
    await run('workspace_settings.set', {'key': 'branch.prefix', 'value': 'x'});
    expect(settings.writes, ['branch.prefix']);
  });
}
