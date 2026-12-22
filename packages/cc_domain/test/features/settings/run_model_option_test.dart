import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:test/test.dart';

void main() {
  const low = ThinkingLevel(id: 'low', label: 'Low');
  const high = ThinkingLevel(id: 'high', label: 'High');

  RunModelOption opus({
    List<ThinkingLevel> levels = const [low, high],
    String? defaultEffort = 'high',
    int? contextWindow = 200000,
    String name = 'Opus',
  }) => RunModelOption(
    adapterId: 'claude-code',
    adapterName: 'Claude Code',
    modelId: 'opus',
    name: name,
    effortLevels: levels,
    defaultEffort: defaultEffort,
    contextWindow: contextWindow,
  );

  group('RunModelOption', () {
    test('refuses blank ids, a default it does not list and a bad window', () {
      expect(
        () => RunModelOption(
          adapterId: ' ',
          adapterName: 'x',
          modelId: 'm',
          name: 'm',
        ),
        throwsArgumentError,
      );
      expect(
        () => RunModelOption(
          adapterId: 'a',
          adapterName: 'a',
          modelId: '',
          name: 'm',
        ),
        throwsArgumentError,
      );
      expect(() => opus(defaultEffort: 'max'), throwsArgumentError);
      expect(
        () => opus(levels: const [], defaultEffort: 'low'),
        throwsArgumentError,
      );
      expect(() => opus(contextWindow: 0), throwsArgumentError);
    });

    test('ref is adapter/model and the levels cannot be changed', () {
      final option = opus();
      expect(option.ref, 'claude-code/opus');
      expect(() => option.effortLevels.add(low), throwsUnsupportedError);
    });

    test('matches the lane and model whatever the effort', () {
      final option = opus();
      expect(
        option.matches(
          RunSettings(adapterId: 'claude-code', modelId: 'opus', effort: 'low'),
        ),
        isTrue,
      );
      expect(
        option.matches(RunSettings(adapterId: 'builtin', modelId: 'opus')),
        isFalse,
      );
      expect(
        option.matches(RunSettings(adapterId: 'claude-code', modelId: 'haiku')),
        isFalse,
      );
    });

    test('settingsWith keeps an effort the model takes and drops others', () {
      final option = opus();
      expect(
        option.settingsWith(effort: 'low'),
        RunSettings(adapterId: 'claude-code', modelId: 'opus', effort: 'low'),
      );
      expect(
        option.settingsWith(effort: 'max'),
        RunSettings(adapterId: 'claude-code', modelId: 'opus'),
      );
      expect(
        option.settingsWith(),
        RunSettings(adapterId: 'claude-code', modelId: 'opus'),
      );
    });

    test('equality covers every field', () {
      expect(opus(), opus());
      expect(opus().hashCode, opus().hashCode);
      expect(opus(), isNot(opus(name: 'Opus 5')));
      expect(opus(), isNot(opus(levels: const [high])));
      expect(opus(), isNot(opus(levels: const [high, low])));
      expect(opus(), isNot(opus(defaultEffort: null)));
      expect(opus(), isNot(opus(contextWindow: null)));
    });
  });
}
