import 'package:cc_domain/features/skills/domain/ports/skill_bundle_port.dart';
import 'package:cc_domain/features/skills/domain/scanner/skill_scan_types.dart';

/// Enforces PRD 23 §6 quarantine on already-installed skills: a skill whose
/// authoritative (lock-recorded) verdict is `quarantine` is never linked into
/// a run's prompt-visible skills dir until the operator resolves the finding.
///
/// Every run links its skills when it starts, through [mayLink] (dispatch's
/// skill link gate), so a skill quarantined now is gone from every run that
/// starts after the verdict, and comes back on its own once the verdict
/// clears.
class SkillQuarantineGuard {
  /// Creates a [SkillQuarantineGuard].
  SkillQuarantineGuard({required this._bundles});

  final SkillBundlePort _bundles;

  /// Whether [slug] is quarantined in [workspaceId] per the lock.
  ///
  /// A skill with no lock entry is not quarantined. Seeded workspace skills
  /// predate the lock and must stay linkable.
  Future<bool> isQuarantined(String workspaceId, String slug) async {
    final lock = await _bundles.readLock(workspaceId);
    return lock.skills[slug]?.scanVerdict == SkillScanVerdict.quarantine;
  }

  /// Whether [slug] may be symlinked into a run's prompt-visible skills dir.
  ///
  /// This is the predicate the skill link gate expects: true keeps the link,
  /// false drops it. It is the inverse of [isQuarantined].
  Future<bool> mayLink(String workspaceId, String slug) async =>
      !await isQuarantined(workspaceId, slug);
}
