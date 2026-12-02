import 'package:cc_domain/features/pr_review/domain/services/diff_static_rule_engine.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:test/test.dart';

void main() {
  const engine = DiffStaticRuleEngine();

  test('detects hardcoded tokens, raw Process calls, interpolated SQL, and debug statements on exact added line numbers', () {
    final findings = engine.scan(
      patchByFile: {
        'packages/cc_server_core/lib/src/foo.dart': '''
@@ -10,2 +10,6 @@
 final ok = 1;
+final token = 'ghp_1234567890abcdefghijklmnopqrstuvwxyz';
+await Process.run('ls', const []);
+await db.customStatement('DELETE FROM x WHERE id = \$id');
+print('debug');
''',
      },
    );

    expect(
      findings.map((f) => (f.ruleId, f.lineNumber)),
      containsAll([
        ('secret_github_token', 11),
        ('server_raw_process', 12),
        ('interpolated_sql', 13),
        ('debug_artifact', 14),
      ]),
    );
    expect(
      findings.first.toPayload().provenance,
      ReviewFindingProvenance.staticRule,
    );
  });

  test('skips test files for server/debug rules and respects cc-review-ignore', () {
    final findings = engine.scan(
      patchByFile: {
        'packages/cc_server_core/test/foo_test.dart': '''
@@ -1,1 +1,3 @@
+await Process.run('ls', const []);
+print('ok in test');
''',
        'lib/src/bar.dart': '''
@@ -5,1 +5,2 @@
+print('intentional'); // cc-review-ignore
''',
      },
    );

    expect(findings, isEmpty);
  });
}
