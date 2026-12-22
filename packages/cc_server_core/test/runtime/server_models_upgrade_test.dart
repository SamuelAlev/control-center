import 'dart:async';

import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/core/domain/events/workspace_events.dart';
import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_infra/cc_infra.dart'
    show
        AgentPromptSkillConversion,
        AgentPromptSource,
        WorkspaceDefaultRunSettings;
import 'package:cc_persistence/cc_persistence.dart'
    show AgentPromptToConvert, AgentPromptsToConvert;
import 'package:cc_server_core/src/runtime/server_models_upgrade.dart';
import 'package:test/test.dart';

/// The boot step that finishes the upgrade to conversation run settings: the
/// removed agents' instructions become skills and the saved prompts go only
/// after that worked, and a workspace without a default gets the first model
/// it can run. Nothing it does throws, and a second boot writes nothing.
void main() {
  // The prompts file of each workspace, and the token its live database
  // holds, as cc_persistence keeps them.
  late Map<String, AgentPromptsToConvert> files;
  late Map<String, String> liveTokens;
  void save(String ws, String token, List<AgentPromptToConvert> prompts) {
    files[ws] = (token: token, prompts: prompts);
    liveTokens[ws] = token;
  }

  late List<String> discarded;
  late _Conversion conversion;
  late _Settings settings;
  late Map<String, RunSettings?> firstUsable;
  late ServerModelsUpgrade upgrade;
  Future<void> Function()? duringLookup;

  final haiku = RunSettings(adapterId: 'claude-code', modelId: 'haiku');

  setUp(() {
    duringLookup = null;
    files = {};
    liveTokens = {};
    save('ws-1', 't-boot', [
      _prompt('a-1', 'architect'),
      _prompt('a-2', 'scout'),
    ]);
    discarded = [];
    conversion = _Conversion();
    settings = _Settings();
    firstUsable = {'ws-1': haiku, 'ws-2': haiku};
    upgrade = ServerModelsUpgrade(
      readPrompts: (ws) async {
        final file = files[ws];
        if (file == null) {
          return (token: '', prompts: const <AgentPromptToConvert>[]);
        }
        if (file.token != liveTokens[ws]) {
          files.remove(ws);
          return (token: '', prompts: const <AgentPromptToConvert>[]);
        }
        return file;
      },
      discardPrompts: (ws, token) async {
        discarded.add(ws);
        if (files[ws]?.token == token) {
          files.remove(ws);
        }
        if (liveTokens[ws] == token) {
          liveTokens.remove(ws);
        }
      },
      conversion: conversion,
      settings: settings,
      defaults: WorkspaceDefaultRunSettings(store: settings),
      firstUsable: (ws) async {
        await duringLookup?.call();
        return firstUsable[ws];
      },
    );
  });

  test('converts the saved instructions, then discards them', () async {
    await upgrade.run('ws-1');

    expect(conversion.calls.single.$1, 'ws-1');
    expect(conversion.calls.single.$2.map((a) => (a.id, a.name)), [
      ('a-1', 'architect'),
      ('a-2', 'scout'),
    ]);
    expect(conversion.calls.single.$2.first.persona, 'Persona of architect');
    expect(discarded, ['ws-1']);
  });

  test('keeps the prompts when the conversion fails, so the next boot '
      'retries, and still seeds the default', () async {
    conversion.fail = true;
    await upgrade.run('ws-1');

    expect(discarded, isEmpty);
    expect(files['ws-1']?.prompts, hasLength(2));
    expect(
      decodeRunSettingsSetting(
        settings.values['ws-1']?[defaultRunSettingsSettingKey],
      ),
      haiku,
    );

    conversion.fail = false;
    await upgrade.run('ws-1');
    expect(discarded, ['ws-1']);
  });

  test('a restored workspace is finished like a booted one', () async {
    final bus = DomainEventBus();
    addTearDown(bus.dispose);
    final following = upgrade.followRestores(bus);
    addTearDown(following.cancel);

    bus.publish(
      WorkspaceRestored(workspaceId: 'ws-1', occurredAt: DateTime.utc(2026)),
    );
    await pumpEventQueue();

    expect(conversion.calls.single.$1, 'ws-1');
    expect(discarded, ['ws-1']);
    expect(settings.values['ws-1'], contains(defaultRunSettingsSettingKey));
  });

  test('a restore that lands during the boot conversion waits for it, and '
      'its prompts are converted, not discarded with the boot ones', () async {
    final bus = DomainEventBus();
    addTearDown(bus.dispose);
    final following = upgrade.followRestores(bus);
    addTearDown(following.cancel);
    conversion.hold = Completer<void>();

    final boot = upgrade.run('ws-1');
    await pumpEventQueue();
    expect(conversion.calls, hasLength(1));

    // The restore writes its file's prompts and publishes, as
    // `importWorkspace` does, under the same gate the restore op takes.
    var restoring = false;
    final restore = ServerModelsUpgrade.exclusive('ws-1', () async {
      restoring = true;
      save('ws-1', 't-restore', [_prompt('r-1', 'reviewer')]);
      bus.publish(
        WorkspaceRestored(workspaceId: 'ws-1', occurredAt: DateTime.utc(2026)),
      );
    });
    await pumpEventQueue();
    expect(restoring, isFalse, reason: 'the boot conversion is under way');

    conversion.hold!.complete();
    conversion.hold = null;
    await boot;
    await restore;
    await pumpEventQueue();

    expect(conversion.calls.map((c) => c.$2.map((a) => a.id).toList()), [
      ['a-1', 'a-2'],
      ['r-1'],
    ]);
    expect(files['ws-1'], isNull);
    expect(discarded, ['ws-1', 'ws-1']);
  });

  test('prompts a restore wrote before a swap that failed are not '
      "converted at the next boot: they are not the live database's", () async {
    // The restore wrote its file; the swap failed, so the live database
    // still holds its own token.
    files['ws-1'] = (
      token: 't-backup',
      prompts: [_prompt('b-1', 'backup agent')],
    );

    await upgrade.run('ws-1');

    expect(conversion.calls, isEmpty);
    expect(files['ws-1'], isNull, reason: 'the stray file is gone');
    expect(discarded, isEmpty);
  });

  test('a restore that swapped in before the server stopped is converted '
      'at the next boot', () async {
    save('ws-1', 't-backup', [_prompt('b-1', 'backup agent')]);

    await upgrade.run('ws-1');

    expect(conversion.calls.single.$2.single.id, 'b-1');
    expect(files['ws-1'], isNull);
  });

  test('seeds the first usable model only where no default is set', () async {
    final opus = RunSettings(adapterId: 'claude-code', modelId: 'opus');
    settings.values['ws-2'] = {
      defaultRunSettingsSettingKey: encodeRunSettingsSetting(opus),
    };
    firstUsable['ws-3'] = null;

    await upgrade.runAll(['ws-1', 'ws-2', 'ws-3']);

    expect(
      decodeRunSettingsSetting(
        settings.values['ws-1']![defaultRunSettingsSettingKey],
      ),
      haiku,
    );
    expect(
      decodeRunSettingsSetting(
        settings.values['ws-2']![defaultRunSettingsSettingKey],
      ),
      opus,
    );
    // No lane offers a model: nothing is written, nothing is thrown.
    expect(settings.values['ws-3'], isNull);
  });

  test("a member's pick that lands while the lookup runs stands: the seed "
      'is a first write, never a replace', () async {
    final opus = RunSettings(adapterId: 'claude-code', modelId: 'opus');
    duringLookup = () =>
        WorkspaceDefaultRunSettings(store: settings).seed('ws-1', opus);

    await upgrade.run('ws-1');

    expect(
      decodeRunSettingsSetting(
        settings.values['ws-1']![defaultRunSettingsSettingKey],
      ),
      opus,
    );
  });

  test('a second boot writes nothing', () async {
    await upgrade.run('ws-1');
    final writes = settings.writes;
    await upgrade.run('ws-1');

    expect(conversion.calls, hasLength(1));
    expect(settings.writes, writes);
  });

  test('a failing settings store is logged, not thrown, and the next '
      'workspace still runs', () async {
    settings.fail = true;
    await upgrade.runAll(['ws-1', 'ws-2']);
    expect(discarded, ['ws-1']);
  });

  test('stops between workspaces once the server is stopping', () async {
    var stopping = false;
    conversion.onConvert = () => stopping = true;
    save('ws-2', 't-2', [_prompt('b-1', 'reviewer')]);

    await upgrade.runAll(['ws-1', 'ws-2'], stopping: () => stopping);

    expect(conversion.calls.map((c) => c.$1), ['ws-1']);
  });
}

AgentPromptToConvert _prompt(String id, String name) => AgentPromptToConvert(
  id: id,
  name: name,
  title: null,
  persona: 'Persona of $name',
  systemPrompt: null,
  skills: const [],
  settings: null,
  createdAt: DateTime.utc(2026, 12),
);

class _Conversion implements AgentPromptSkillConversion {
  final calls = <(String, List<AgentPromptSource>)>[];
  bool fail = false;
  void Function()? onConvert;

  /// While set, a conversion waits for it after recording its call.
  Completer<void>? hold;

  @override
  Future<List<String>> convert(
    String workspaceId,
    List<AgentPromptSource> agents,
  ) async {
    if (fail) {
      throw StateError('skills folder unwritable');
    }
    calls.add((workspaceId, agents));
    onConvert?.call();
    await hold?.future;
    return [for (final a in agents) a.name];
  }
}

class _Settings
    implements WorkspaceSettingsRepository, WorkspaceSettingFirstWrite {
  final values = <String, Map<String, String>>{};
  int writes = 0;
  bool fail = false;

  @override
  Future<bool> setIfAbsent(String workspaceId, String key, String value) async {
    if (fail) {
      throw StateError('settings store gone');
    }
    final current = values[workspaceId] ??= {};
    if (current.containsKey(key)) {
      return false;
    }
    writes++;
    current[key] = value;
    return true;
  }

  @override
  Future<String?> get(String workspaceId, String key) async {
    if (fail) {
      throw StateError('settings store gone');
    }
    return values[workspaceId]?[key];
  }

  @override
  Future<void> set(String workspaceId, String key, String? value) async {
    writes++;
    if (value == null) {
      values[workspaceId]?.remove(key);
    } else {
      (values[workspaceId] ??= {})[key] = value;
    }
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnimplementedError('${invocation.memberName}');
}
