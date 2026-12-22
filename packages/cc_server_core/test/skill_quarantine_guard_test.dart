import 'package:cc_domain/features/skills/domain/entities/skill_lock.dart';
import 'package:cc_domain/features/skills/domain/ports/skill_bundle_port.dart';
import 'package:cc_domain/features/skills/domain/scanner/skill_scan_types.dart';
import 'package:cc_server_core/src/skill_quarantine_guard.dart';
import 'package:test/test.dart';

/// PRD 23 §6 enforcement: a skill whose lock verdict is `quarantine` is
/// never linked into a run; every run asks [SkillQuarantineGuard.mayLink]
/// when it links its skills.
void main() {
  SkillLock lockWith(Map<String, SkillScanVerdict> verdicts) => SkillLock(
    skills: {
      for (final e in verdicts.entries)
        e.key: SkillLockEntry(
          slug: e.key,
          source: 'ws',
          sourceType: SkillOrigin.manual,
          skillPath: 'skills/${e.key}/SKILL.md',
          computedHash: 'h-${e.key}',
          scanVerdict: e.value,
          rulesVersion: 1,
        ),
    },
  );

  final guard = SkillQuarantineGuard(
    bundles: _FakeBundles(
      lockWith({
        'bad': SkillScanVerdict.quarantine,
        'ok': SkillScanVerdict.pass,
      }),
    ),
  );

  test('isQuarantined reads the lock verdict', () async {
    expect(await guard.isQuarantined('ws-1', 'bad'), isTrue);
    expect(await guard.isQuarantined('ws-1', 'ok'), isFalse);
    expect(await guard.isQuarantined('ws-1', 'absent'), isFalse);
  });

  test(
    'mayLink allows a passing or unlocked skill and refuses quarantine',
    () async {
      // A missing lock row is the seeded-skill case and must stay linkable.
      expect(await guard.mayLink('ws-1', 'bad'), isFalse);
      expect(await guard.mayLink('ws-1', 'ok'), isTrue);
      expect(await guard.mayLink('ws-1', 'absent'), isTrue);
    },
  );
}

class _FakeBundles implements SkillBundlePort {
  _FakeBundles(this._lock);
  final SkillLock _lock;

  @override
  Future<SkillLock> readLock(String workspaceId) async => _lock;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}
