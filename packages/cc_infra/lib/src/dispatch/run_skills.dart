import 'dart:io';

import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/prompt_builder.dart'
    show PromptSkill;
import 'package:cc_infra/src/harness/skill_selection.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:path/path.dart' as p;

/// Where a run's overlay keeps the workspace skills it is offered, relative
/// to the overlay: one link per skill, into the workspace's `skills/`.
const String runSkillsDirName = '.agents/skills';

/// Whether the workspace skill `slug` may be offered to a run: false for a
/// skill the skills scanner quarantined.
typedef SkillLinkGate = Future<bool> Function(String workspaceId, String slug);

/// One workspace skill offered to a run.
class OfferedSkill {
  /// Creates an [OfferedSkill].
  const OfferedSkill({
    required this.slug,
    required this.description,
    required this.dir,
  });

  /// The skill's slug (its directory name under the workspace's `skills/`).
  final String slug;

  /// The `description` of its `SKILL.md` frontmatter, or empty.
  final String description;

  /// The skill's directory in the workspace.
  final String dir;

  /// The skill as the prompt's skills index lists it: the ref, what it is
  /// for, and where the run reads it.
  PromptSkill get promptSkill => PromptSkill(
    ref: slug,
    summary: [
      if (description.isNotEmpty) description,
      'Read $runSkillsDirName/$slug/SKILL.md.',
    ].join(' '),
  );
}

/// The workspace skills one run is offered: the actor's selection (every
/// workspace skill when it has none) less what the quarantine gate refuses,
/// read from the workspace's `skills/` and linked into the run's overlay.
class RunSkills {
  /// Creates a [RunSkills] over the workspace's directories (null offers
  /// nothing), behind `mayLink` (null: no skill is quarantined).
  const RunSkills(this._fs, {this._mayLink});

  final WorkspaceFilesystemPort? _fs;
  final SkillLinkGate? _mayLink;

  /// The workspace's skills directory, or null without a filesystem.
  Future<String?> workspaceSkillsDir(String workspaceId) async {
    final fs = _fs;
    if (fs == null) {
      return null;
    }
    try {
      return await fs.skillsDir(workspaceId);
    } on Object catch (e) {
      CcInfraLog.warning('run skills: no skills dir for $workspaceId: $e');
      return null;
    }
  }

  /// The workspace skills [actor]'s selection offers, by slug.
  Future<List<OfferedSkill>> workspaceSkillsFor(RunActor actor) async {
    final fs = _fs;
    if (fs == null) {
      return const [];
    }
    final selection = SkillSelection(actor.skills);
    final List<String> slugs;
    try {
      slugs = await fs.listSkillSlugs(actor.workspaceId);
    } on Object catch (e) {
      CcInfraLog.warning(
        'run skills: listing ${actor.workspaceId} skills failed: $e',
      );
      return const [];
    }
    final offered = <OfferedSkill>[];
    for (final slug in [...slugs]..sort()) {
      if (!selection.allowsWorkspace(slug) ||
          !await _admits(actor.workspaceId, slug)) {
        continue;
      }
      try {
        final body = await fs.readSkillFile(actor.workspaceId, slug);
        if (body == null) {
          continue;
        }
        offered.add(
          OfferedSkill(
            slug: slug,
            description: skillDescriptionOf(body),
            dir: await fs.skillDir(actor.workspaceId, slug),
          ),
        );
      } on Object catch (e) {
        CcInfraLog.warning('run skills: reading skill $slug failed: $e');
      }
    }
    return offered;
  }

  /// Whether the gate lets [slug] through; a gate that fails refuses it.
  Future<bool> _admits(String workspaceId, String slug) async {
    final gate = _mayLink;
    if (gate == null) {
      return true;
    }
    try {
      if (await gate(workspaceId, slug)) {
        return true;
      }
      CcInfraLog.warning('run skills: $slug is quarantined; not offered');
    } on Object catch (e) {
      CcInfraLog.warning('run skills: quarantine check of $slug failed: $e');
    }
    return false;
  }

  /// Makes `<overlay>/.agents/skills` hold exactly [offered]: a link per
  /// skill, nothing else. The overlay belongs to one agent of one
  /// conversation, so another agent's selection never shows here.
  Future<void> linkInto(String overlay, List<OfferedSkill> offered) async {
    final agentsDir = p.join(overlay, p.dirname(runSkillsDirName));
    final skillsDir = p.join(overlay, runSkillsDirName);
    try {
      // A `.agents` that is a link points somewhere else: replace it with a
      // real directory this run owns.
      if (FileSystemEntity.isLinkSync(agentsDir)) {
        Link(agentsDir).deleteSync();
      }
      if (FileSystemEntity.isLinkSync(skillsDir)) {
        Link(skillsDir).deleteSync();
      }
      final dir = Directory(skillsDir);
      if (!dir.existsSync()) {
        if (offered.isEmpty) {
          return;
        }
        dir.createSync(recursive: true);
      }
      final wanted = {for (final skill in offered) skill.slug: skill.dir};
      for (final entry in dir.listSync(followLinks: false)) {
        final name = p.basename(entry.path);
        final target = wanted[name];
        if (entry is Link && target != null && entry.targetSync() == target) {
          wanted.remove(name);
          continue;
        }
        entry.deleteSync(recursive: true);
      }
      for (final MapEntry(key: slug, value: target) in wanted.entries) {
        Link(p.join(skillsDir, slug)).createSync(target);
      }
    } on FileSystemException catch (e) {
      CcInfraLog.warning('run skills: linking skills into $overlay failed: $e');
    }
  }
}

/// The `description:` of a `SKILL.md` frontmatter block, or empty.
String skillDescriptionOf(String body) {
  final lines = body.split('\n');
  if (lines.isEmpty || lines.first.trim() != '---') {
    return '';
  }
  for (final line in lines.skip(1)) {
    final trimmed = line.trim();
    if (trimmed == '---') {
      break;
    }
    if (trimmed.startsWith('description:')) {
      var value = trimmed.substring('description:'.length).trim();
      if (value.length >= 2 &&
          ((value.startsWith('"') && value.endsWith('"')) ||
              (value.startsWith("'") && value.endsWith("'")))) {
        value = value.substring(1, value.length - 1);
      }
      return value;
    }
  }
  return '';
}
