import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart';
import 'package:test/test.dart';

RunSettings _lane(String model, {String adapter = 'claude-code'}) =>
    RunSettings(adapterId: adapter, modelId: model);

void main() {
  group('RunSettings', () {
    test('validates its fields', () {
      expect(
        () => RunSettings(adapterId: ' ', modelId: 'm'),
        throwsArgumentError,
      );
      expect(
        () => RunSettings(adapterId: 'a', modelId: ''),
        throwsArgumentError,
      );
      expect(
        () => RunSettings(adapterId: 'a', modelId: 'm', effort: ' '),
        throwsArgumentError,
      );
    });

    test('round-trips its wire form; a half-written value is none', () {
      final full = RunSettings(
        adapterId: 'claude-code',
        modelId: 'opus',
        effort: 'high',
      );
      expect(full.toJson(), {
        'adapter_id': 'claude-code',
        'model_id': 'opus',
        'effort': 'high',
      });
      expect(RunSettings.tryFromJson(full.toJson()), full);
      expect(_lane('opus').toJson().containsKey('effort'), isFalse);
      expect(RunSettings.tryFromJson(null), isNull);
      expect(RunSettings.tryFromJson({'adapter_id': 'claude-code'}), isNull);
      expect(RunSettings.tryFromJson({'model_id': 'opus'}), isNull);
      expect(
        RunSettings.tryOf(adapterId: 'a', modelId: 'm', effort: ' '),
        RunSettings(adapterId: 'a', modelId: 'm'),
      );
    });

    test('equality covers the effort; copyWith can clear it', () {
      final high = _lane('opus').copyWith(effort: 'high');
      expect(high, isNot(_lane('opus')));
      expect(high.copyWith(removeEffort: true), _lane('opus'));
      expect(high.hashCode, _lane('opus').copyWith(effort: 'high').hashCode);
    });
  });

  test('a model or effort a CLI would read as an option, with a control '
      'character or overlong is stored as given but never runnable', () {
    RunSettings s(String model, [String? effort]) =>
        RunSettings(adapterId: 'claude-code', modelId: model, effort: effort);
    expect(s('opus', 'high').isRunnable, isTrue);
    expect(s('openai/gpt-5.1-codex').isRunnable, isTrue);
    expect(s('o' * RunSettings.maxValueLength).isRunnable, isTrue);
    for (final bad in [
      s('-p'),
      s('--model'),
      s('opus', '-x'),
      s('op\tus'),
      s('opus', 'hi\u007fgh'),
      s('o' * (RunSettings.maxValueLength + 1)),
    ]) {
      expect(bad.isRunnable, isFalse, reason: '$bad');
    }
  });

  group('workspace run settings', () {
    test('a stored setting decodes, anything else is no setting', () {
      final lane = _lane('sonnet').copyWith(effort: 'low');
      expect(decodeRunSettingsSetting(encodeRunSettingsSetting(lane)), lane);
      for (final raw in [
        null,
        '',
        '  ',
        'not json',
        '[1]',
        '{"model_id":"x"}',
      ]) {
        expect(decodeRunSettingsSetting(raw), isNull, reason: '$raw');
      }
    });

    test('a short task falls back to the small model, then the default', () {
      final setting = _lane('haiku');
      final small = _lane('small');
      final fallback = _lane('opus');
      expect(
        smallTaskRunSettings(
          setting: setting,
          smallModel: small,
          workspaceDefault: fallback,
        ),
        setting,
      );
      expect(
        smallTaskRunSettings(
          setting: null,
          smallModel: small,
          workspaceDefault: fallback,
        ),
        small,
      );
      expect(
        smallTaskRunSettings(
          setting: null,
          smallModel: null,
          workspaceDefault: fallback,
        ),
        fallback,
      );
      expect(
        smallTaskRunSettings(
          setting: null,
          smallModel: null,
          workspaceDefault: null,
        ),
        isNull,
      );
    });

    test('a model ref splits at its first slash', () {
      expect(splitModelRef(' claude-code/opus '), (
        adapterId: 'claude-code',
        modelId: 'opus',
      ));
      expect(splitModelRef('cc-harness/openrouter/anthropic/claude'), (
        adapterId: 'cc-harness',
        modelId: 'openrouter/anthropic/claude',
      ));
      for (final bad in ['opus', '/opus', 'claude-code/', '']) {
        expect(splitModelRef(bad), isNull, reason: bad);
      }
      expect(modelRefOf(_lane('opus')), 'claude-code/opus');
    });
  });

  group('RunActor', () {
    RunActor actor({
      RunRole role = RunRole.agent,
      String? task,
      List<String>? skills,
    }) => RunActor(
      workspaceId: 'ws',
      conversationId: 'conv',
      role: role,
      task: task,
      skills: skills,
      settings: _lane('opus'),
    );

    test('validates who it is', () {
      expect(
        () => RunActor(
          workspaceId: '',
          conversationId: 'c',
          settings: _lane('opus'),
        ),
        throwsArgumentError,
      );
      expect(
        () => RunActor(
          workspaceId: 'ws',
          conversationId: '',
          settings: _lane('opus'),
        ),
        throwsArgumentError,
      );
      expect(() => actor(task: '  '), throwsArgumentError);
    });

    test("the conversation's agent or its checker", () {
      expect(actor().isChecker, isFalse);
      expect(actor().role, RunRole.agent);
      expect(actor(role: RunRole.checker).isChecker, isTrue);
      expect(RunRole.fromWire('checker'), RunRole.checker);
      expect(RunRole.fromWire('main'), RunRole.agent);
      expect(RunRole.tryParse('main'), isNull);
    });

    test('equality compares skills by value; withSettings keeps the rest', () {
      expect(actor(skills: ['a']), actor(skills: ['a']));
      expect(actor(skills: ['a']).hashCode, actor(skills: ['a']).hashCode);
      expect(actor(skills: ['a']), isNot(actor()));
      expect(actor(role: RunRole.checker), isNot(actor()));
      final moved = actor(
        skills: ['a'],
        role: RunRole.checker,
      ).withSettings(_lane('sonnet'));
      expect(moved.settings, _lane('sonnet'));
      expect(moved.skills, ['a']);
      expect(moved.role, RunRole.checker);
    });
  });
}
