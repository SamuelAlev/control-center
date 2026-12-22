import 'package:cc_domain/features/guardrails/domain/services/policy_templates.dart';
import 'package:cc_domain/features/guardrails/domain/value_objects/action_decision.dart';
import 'package:test/test.dart';

void main() {
  test('import skips an entry with an unknown scope', () {
    var n = 0;
    final rules = const PolicyTemplates().import(
      [
        {
          'scope_type': 'agent',
          'scope_id': 'a1',
          'command_prefix': 'git push',
          'decision': 'allow',
        },
        {
          'scope_type': 'space',
          'scope_id': 's1',
          'command_prefix': 'git push',
          'decision': 'allow',
        },
        {'command_prefix': 'rm', 'decision': 'deny'},
      ],
      workspaceId: 'ws',
      idFactory: () => 'r${n++}',
      now: DateTime.utc(2026, 12, 20),
    );
    expect(rules.map((r) => (r.scopeType, r.scopeId)), [
      (ActionScopeType.space, 's1'),
      (ActionScopeType.workspace, ''),
    ]);
  });
}
