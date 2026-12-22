import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_infra/src/messaging/workspace_run_settings_reader.dart';
import 'package:test/test.dart';

class _Settings implements WorkspaceSettingsRepository {
  final Map<String, String> values = {};

  @override
  Future<String?> get(String workspaceId, String key) async =>
      values['$workspaceId/$key'];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  final chosen = RunSettings(adapterId: 'cc-harness', modelId: 'openai/mini');
  final small = RunSettings(adapterId: 'cc-harness', modelId: 'openai/nano');
  final fallback = RunSettings(adapterId: 'claude-code', modelId: 'sonnet');

  late _Settings settings;
  RunSettings? smallModel;
  var smallAsked = 0;

  setUp(() {
    settings = _Settings();
    smallModel = null;
    smallAsked = 0;
  });

  WorkspaceRunSettingsReader reader() => WorkspaceRunSettingsReader(
    settings: settings,
    smallModelOf: (_) async {
      smallAsked++;
      return smallModel;
    },
  );

  test('short tasks run on the setting, else the catalog small model, else '
      'the workspace default, else nothing', () async {
    expect(await reader().smallTask('ws'), isNull);

    settings.values['ws/$defaultRunSettingsSettingKey'] =
        encodeRunSettingsSetting(fallback);
    expect(await reader().smallTask('ws'), fallback);

    smallModel = small;
    expect(await reader().smallTask('ws'), small);

    settings.values['ws/$smallTaskRunSettingsSettingKey'] =
        encodeRunSettingsSetting(chosen);
    smallAsked = 0;
    expect(await reader().smallTask('ws'), chosen);
    expect(smallAsked, 0, reason: 'the setting wins without asking further');
  });

  test("another workspace's settings are not this one's", () async {
    settings.values['other/$defaultRunSettingsSettingKey'] =
        encodeRunSettingsSetting(fallback);
    expect(await reader().smallTask('ws'), isNull);
  });
}
