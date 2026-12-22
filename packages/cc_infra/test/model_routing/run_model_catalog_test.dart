import 'dart:async';

import 'package:cc_domain/core/domain/repositories/workspace_settings_repository.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:cc_domain/features/model_routing/domain/services/model_catalog.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_domain/features/settings/domain/services/harness_thinking_levels.dart';
import 'package:cc_harness/provider.dart' show HarnessModelInfo;
import 'package:cc_infra/src/detection/acp_models_service.dart';
import 'package:cc_infra/src/model_routing/run_model_catalog.dart';
import 'package:test/test.dart';

class _Lanes {
  _Lanes(this.byAdapter, {this.failing = const {}, this.unknown = const {}});

  final Map<String, List<AcpModel>> byAdapter;
  final Set<String> failing;

  /// Lanes that answer a stand-in list (a CLI whose probe failed).
  final Set<String> unknown;
  final calls = <({String adapterId, bool wait, bool fresh})>[];

  /// Held open, a fresh read waits for it.
  Future<void>? freshGate;

  Future<RunLaneModels> call(
    String adapterId, {
    bool wait = true,
    bool fresh = false,
  }) async {
    calls.add((adapterId: adapterId, wait: wait, fresh: fresh));
    if (fresh) {
      await freshGate;
    }
    if (failing.contains(adapterId)) {
      throw StateError('CLI missing');
    }
    return (
      models: byAdapter[adapterId] ?? const <AcpModel>[],
      known: !unknown.contains(adapterId),
    );
  }
}

class _Settings implements WorkspaceSettingsRepository {
  final Map<String, String> values = {};

  @override
  Future<String?> get(String workspaceId, String key) async =>
      values['$workspaceId|$key'];

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

final Adapter _claude = predefinedAdapters.firstWhere(
  (a) => a.id == 'claude-code',
);

const AcpModel _opus = AcpModel(
  id: 'opus',
  name: 'Opus',
  thinkingLevels: claudeThinkingLevels,
  defaultThinkingLevel: 'high',
);

const AcpModel _plain = AcpModel(id: 'plain', name: 'Plain');

void main() {
  late _Settings settings;
  setUp(() => settings = _Settings());

  RunModelCatalog catalog({
    List<HarnessModelInfo> harness = const [],
    bool unanswered = false,
    Map<String, List<AcpModel>> lanes = const {},
    Set<String> failing = const {},
    Set<String> unknown = const {},
    bool installed = true,
    List<String>? asked,
    List<bool>? harnessFresh,
    List<String>? resolved,
    _Lanes? laneLister,
    DateTime Function()? clock,
  }) {
    final lister =
        laneLister ?? _Lanes(lanes, failing: failing, unknown: unknown);
    return RunModelCatalog(
      harnessModels: (workspaceId, {fresh = false}) async {
        asked?.add(workspaceId);
        harnessFresh?.add(fresh);
        return (models: harness, unanswered: unanswered);
      },
      laneModels: lister.call,
      catalog: () async => ModelCatalog.empty,
      settings: settings,
      resolveBinary: (binary) async {
        resolved?.add(binary);
        return installed ? '/usr/local/bin/$binary' : null;
      },
      adapters: [builtInAdapter, _claude],
      clock: clock,
    );
  }

  const gpt = HarnessModelInfo(
    id: 'openai/gpt-5',
    providerId: 'openai',
    displayName: 'GPT-5',
    contextWindow: 400000,
  );

  test('lists the harness models of the workspace, then each lane\'s, as '
      'adapter/model refs with their effort levels', () async {
    final asked = <String>[];
    final models = await catalog(
      harness: const [gpt],
      lanes: {
        _claude.id: [_opus, _plain],
      },
      asked: asked,
    ).list('ws');

    expect(models.map((m) => m.ref), [
      '${builtInAdapter.id}/openai/gpt-5',
      'claude-code/opus',
      'claude-code/plain',
    ]);
    expect(asked, ['ws']);
    final harness = models.first.model;
    expect(harness.name, 'GPT-5');
    expect(harness.contextWindow, 400000);
    // Not in the models.dev catalog: every harness effort is offered.
    expect(
      harness.thinkingLevels?.map((l) => l.id),
      harnessEffortLevels.map((l) => l.id),
    );
    expect(harness.defaultThinkingLevel, 'medium');
  });

  test('a lane whose list fails is left out and named', () async {
    final listing = await catalog(
      harness: const [gpt],
      failing: {_claude.id},
    ).listing('ws');
    expect(listing.models.map((m) => m.adapterId), [builtInAdapter.id]);
    expect(listing.failedLanes, [_claude]);
  });

  test(
    'a CLI lane whose binary is not installed lists nothing, is not a '
    'failure, and runs nothing; its binary is looked up once in a while',
    () async {
      final resolved = <String>[];
      final c = catalog(
        lanes: {
          _claude.id: [_opus],
        },
        installed: false,
        resolved: resolved,
      );
      final listing = await c.listing('ws');
      expect(listing.models, isEmpty);
      expect(listing.failedLanes, isEmpty);
      expect(await c.firstUsable('ws'), isNull);
      final opus = RunSettings(adapterId: 'claude-code', modelId: 'opus');
      expect(await c.isAvailable('ws', opus), isFalse);
      expect(await c.mayRun('ws', opus), isFalse);
      expect(resolved, ['claude']);
    },
  );

  test('a harness whose connected providers all failed to answer is a '
      'failed lane, not an empty one, and is not judged', () async {
    final failed = await catalog(unanswered: true).listing('ws');
    expect(failed.models, isEmpty);
    expect(failed.failedLanes, [builtInAdapter]);
    expect(
      await catalog(unanswered: true).mayRun(
        'ws',
        RunSettings(adapterId: builtInAdapter.id, modelId: 'openai/gpt-5'),
      ),
      isTrue,
    );
    // One provider answered: the lane listed, nothing failed.
    final partial = await catalog(
      harness: const [gpt],
      unanswered: true,
    ).listing('ws');
    expect(partial.models, hasLength(1));
    expect(partial.failedLanes, isEmpty);
    // Nothing connected: nothing to run, nothing failed.
    expect((await catalog().listing('ws')).failedLanes, isEmpty);
  });

  test('find answers a usable ref and nothing else', () async {
    final c = catalog(
      lanes: {
        _claude.id: [_opus],
      },
    );
    expect((await c.find('ws', 'claude-code/opus'))?.model, _opus);
    expect(await c.find('ws', 'claude-code/haiku'), isNull);
    expect(await c.find('ws', 'nonsense'), isNull);
  });

  test('isAvailable checks the model and the effort it accepts', () async {
    final c = catalog(
      lanes: {
        _claude.id: [_opus, _plain],
      },
    );
    RunSettings s(String model, [String? effort]) =>
        RunSettings(adapterId: 'claude-code', modelId: model, effort: effort);

    expect(await c.isAvailable('ws', s('opus', 'high')), isTrue);
    expect(await c.isAvailable('ws', s('opus')), isTrue);
    expect(await c.isAvailable('ws', s('opus', 'ludicrous')), isFalse);
    expect(await c.isAvailable('ws', s('plain')), isTrue);
    expect(await c.isAvailable('ws', s('plain', 'high')), isFalse);
    expect(await c.isAvailable('ws', s('haiku')), isFalse);
  });

  test('mayRun refuses a lane this server lacks and a model or effort a '
      'listing lane does not offer; a lane that lists nothing (no catalog, '
      'or a list that failed) is not judged', () async {
    RunSettings s(String lane, String model, [String? effort]) =>
        RunSettings(adapterId: lane, modelId: model, effort: effort);
    final listed = catalog(
      lanes: {
        _claude.id: [_opus],
      },
    );
    expect(await listed.mayRun('ws', s('claude-code', 'opus', 'high')), isTrue);
    expect(await listed.mayRun('ws', s('claude-code', 'haiku')), isFalse);
    expect(
      await listed.mayRun('ws', s('claude-code', 'opus', 'ludicrous')),
      isFalse,
    );
    expect(await listed.mayRun('ws', s('no-such-lane', 'opus')), isFalse);
    // The harness lists nothing here, and the failing lane cannot answer.
    expect(await listed.mayRun('ws', s('cc-harness', 'any/model')), isTrue);
    expect(
      await catalog(
        failing: {_claude.id},
      ).mayRun('ws', s('claude-code', 'haiku')),
      isTrue,
    );
  });

  test('mayRun does not judge a harness model whose provider listed '
      'nothing (not answering now)', () async {
    final listed = catalog(harness: const [gpt]);
    RunSettings h(String model) =>
        RunSettings(adapterId: builtInAdapter.id, modelId: model);
    expect(await listed.mayRun('ws', h('openai/gpt-5')), isTrue);
    expect(await listed.mayRun('ws', h('openai/gone')), isFalse);
    expect(await listed.mayRun('ws', h('anthropic/claude-x')), isTrue);
  });

  test('firstUsable is the first model at its default effort', () async {
    expect(await catalog().firstUsable('ws'), isNull);
    expect(
      await catalog(
        lanes: {
          _claude.id: [_opus],
        },
      ).firstUsable('ws'),
      RunSettings(adapterId: 'claude-code', modelId: 'opus', effort: 'high'),
    );
  });

  test('a CLI lane whose list is not known (its probe failed) lists its '
      'stand-in models for picking, is a failed lane, accepts any settings '
      'on it, and seeds no default', () async {
    final c = catalog(
      lanes: {
        _claude.id: [_plain],
      },
      unknown: {_claude.id},
    );
    final listing = await c.listing('ws');
    expect(listing.models.map((m) => m.ref), ['claude-code/plain']);
    expect(listing.failedLanes, [_claude]);
    // Settings picked while the probe worked: an effort, a concrete id.
    final stored = RunSettings(
      adapterId: 'claude-code',
      modelId: 'claude-opus-5-5',
      effort: 'high',
    );
    expect(await c.mayRun('ws', stored), isTrue);
    expect(await c.isAvailable('ws', stored), isTrue);
    expect(await c.firstUsable('ws'), isNull);
    // A lane this server does not have is still refused.
    expect(
      await c.isAvailable(
        'ws',
        RunSettings(adapterId: 'no-such-lane', modelId: 'x'),
      ),
      isFalse,
    );
  });

  test(
    'the checks do not wait for a CLI\'s first read; the list does',
    () async {
      final lanes = _Lanes({
        _claude.id: [_opus],
      });
      final c = catalog(laneLister: lanes);
      await c.mayRun('ws', RunSettings(adapterId: 'claude-code', modelId: 'x'));
      await c.isAvailable(
        'ws',
        RunSettings(adapterId: 'claude-code', modelId: 'x'),
      );
      await c.listing('ws');
      expect([for (final call in lanes.calls) call.wait], [false, false, true]);
    },
  );

  test('refresh reads every lane again: the harness, the CLI binary and the '
      'CLI\'s own list, at most once per floor', () async {
    var now = DateTime(2026, 12, 22, 10);
    final lanes = _Lanes({
      _claude.id: [_opus],
    });
    final fresh = <bool>[];
    final resolved = <String>[];
    final c = catalog(
      laneLister: lanes,
      harnessFresh: fresh,
      resolved: resolved,
      clock: () => now,
    );
    await c.listing('ws');
    await c.listing('ws');
    // The binary answer is remembered.
    expect(resolved, ['claude']);
    await c.listing('ws', refresh: true);
    expect(resolved, ['claude', 'claude']);
    expect(fresh, [false, false, true]);
    expect(lanes.calls.last.fresh, isTrue);
    // Inside the floor a second forced relist reads what the first did.
    now = now.add(const Duration(seconds: 1));
    await c.listing('ws', refresh: true);
    expect(fresh.last, isFalse);
    expect(lanes.calls.last.fresh, isFalse);
    expect(resolved, hasLength(2));
    now = now.add(RunModelCatalog.refreshFloor);
    await c.listing('ws', refresh: true);
    expect(fresh.last, isTrue);
    expect(resolved, hasLength(3));
  });

  test('a forced read joins one in flight, and the floor counts from its '
      'end: members cannot stack probes', () async {
    var now = DateTime(2026, 12, 22, 10);
    final lanes = _Lanes({
      _claude.id: [_opus],
    });
    final gate = Completer<void>();
    lanes.freshGate = gate.future;
    final fresh = <bool>[];
    final c = catalog(laneLister: lanes, harnessFresh: fresh, clock: () => now);
    final first = c.listing('ws', refresh: true);
    await Future<void>.delayed(Duration.zero);
    final second = c.listing('ws', refresh: true);
    final third = c.listing('ws', refresh: true);
    await Future<void>.delayed(Duration.zero);
    // The read takes longer than the floor.
    now = now.add(RunModelCatalog.refreshFloor * 2);
    gate.complete();
    final listings = await Future.wait([first, second, third]);
    for (final listing in listings) {
      expect(listing.models.map((m) => m.ref), ['claude-code/opus']);
    }
    expect([for (final call in lanes.calls) call.fresh].where((f) => f), [
      true,
    ]);
    expect(fresh.where((f) => f), [true]);
    // Right after it ended: still inside the floor.
    await c.listing('ws', refresh: true);
    expect([for (final call in lanes.calls) call.fresh].where((f) => f), [
      true,
    ]);
  });

  test('a model or effort a CLI would read as an option, or with a control '
      'character, is never available or runnable, on any lane', () async {
    final c = catalog(
      lanes: {
        _claude.id: [_opus, const AcpModel(id: '-p', name: 'Option')],
      },
      unknown: {},
    );
    final unknownLane = catalog(
      lanes: {
        _claude.id: [_plain],
      },
      unknown: {_claude.id},
    );
    for (final settings in [
      RunSettings(adapterId: 'claude-code', modelId: '-p'),
      RunSettings(adapterId: 'claude-code', modelId: '--model=x'),
      RunSettings(adapterId: 'claude-code', modelId: 'opus', effort: '-x'),
      RunSettings(adapterId: 'claude-code', modelId: 'op\nus'),
      RunSettings(adapterId: 'claude-code', modelId: 'o' * 257),
    ]) {
      for (final catalog in [c, unknownLane]) {
        expect(await catalog.isAvailable('ws', settings), isFalse);
        expect(await catalog.mayRun('ws', settings), isFalse);
        expect(await catalog.isListed('ws', settings), isFalse);
      }
    }
  });

  test('isListed is a known lane listing the model at that effort; an '
      'unknown lane lists nothing', () async {
    final listed = catalog(
      lanes: {
        _claude.id: [_opus],
      },
    );
    final opus = RunSettings(
      adapterId: 'claude-code',
      modelId: 'opus',
      effort: 'high',
    );
    expect(await listed.isListed('ws', opus), isTrue);
    expect(
      await listed.isListed(
        'ws',
        RunSettings(adapterId: 'claude-code', modelId: 'haiku'),
      ),
      isFalse,
    );
    final unknown = catalog(
      lanes: {
        _claude.id: [_opus],
      },
      unknown: {_claude.id},
    );
    expect(await unknown.mayRun('ws', opus), isTrue);
    expect(await unknown.isListed('ws', opus), isFalse);
  });

  test('workspaceDefault reads default_run_settings', () async {
    expect(await catalog().workspaceDefault('ws'), isNull);
    final own = RunSettings(adapterId: 'claude-code', modelId: 'opus');
    settings.values['ws|$defaultRunSettingsSettingKey'] =
        encodeRunSettingsSetting(own);
    expect(await catalog().workspaceDefault('ws'), own);
  });
}
