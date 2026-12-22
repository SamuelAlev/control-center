import 'package:cc_domain/features/skills/domain/value_objects/skill_ref.dart';
import 'package:cc_harness_runtime/cc_harness_runtime.dart'
    show HarnessSkillPick;

/// Which skills one run is offered: every workspace and repository skill
/// (no selection), or exactly the refs a pipeline's Agent node or a
/// `spawn_agent` call named.
///
/// A workspace ref is `slug`; a repository ref is `repo:<repoId>:<slug>`.
/// A run sees a repository's skills under the worktree's directory name, not
/// the repository id, so a repository ref is matched on its slug.
class SkillSelection {
  /// Creates a selection from [refs]; null offers every skill. Refs that are
  /// neither shape are ignored.
  SkillSelection(List<String>? refs)
    : _all = refs == null,
      _refs = [
        for (final raw in refs ?? const <String>[]) ?SkillRef.tryParse(raw),
      ],
      _workspace = {
        for (final raw in refs ?? const <String>[])
          if (SkillRef.tryParse(raw) case final ref? when ref.isWorkspace)
            ref.slug,
      },
      _repo = {
        for (final raw in refs ?? const <String>[])
          if (SkillRef.tryParse(raw) case final ref? when ref.isRepo) ref.slug,
      };

  final bool _all;
  final List<SkillRef> _refs;
  final Set<String> _workspace;
  final Set<String> _repo;

  /// Whether every skill is offered.
  bool get offersEverything => _all;

  /// The refs the selection names, or null when it offers every skill.
  List<SkillRef>? get refs => _all ? null : List.unmodifiable(_refs);

  /// Whether the workspace skill [slug] is offered.
  bool allowsWorkspace(String slug) => _all || _workspace.contains(slug);

  /// Whether a repository skill named [name] is offered. [name] is the name
  /// the run sees: the slug, or `<repo>:<slug>` (`<repo>__<slug>` on
  /// Windows) when two repositories ship the same slug.
  bool allowsRepo(String name) {
    if (_all) {
      return true;
    }
    final colon = name.lastIndexOf(':');
    final underscore = name.lastIndexOf('__');
    final slug = colon >= 0
        ? name.substring(colon + 1)
        : underscore >= 0
        ? name.substring(underscore + 2)
        : name;
    return _repo.contains(slug);
  }

  /// The repository ids the selection names a skill of.
  Set<String> get repoIds => {for (final ref in _refs) ?ref.repoId};

  /// The selection as the skill scanner's picks: null offers every skill; a
  /// workspace ref picks its slug wherever it is found; a repository ref
  /// picks its slug under that repository's checkout, given by
  /// [checkoutOf] (repository id to checkout directory). A repository with
  /// no checkout offers nothing.
  List<HarnessSkillPick>? picks(Map<String, String> checkoutOf) {
    if (_all) {
      return null;
    }
    final picks = <HarnessSkillPick>[];
    for (final ref in _refs) {
      final repoId = ref.repoId;
      if (repoId == null) {
        picks.add(HarnessSkillPick(ref.slug));
        continue;
      }
      final checkout = checkoutOf[repoId];
      if (checkout != null) {
        picks.add(HarnessSkillPick(ref.slug, base: checkout));
      }
    }
    return picks;
  }
}
