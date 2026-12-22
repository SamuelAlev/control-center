import 'package:cc_domain/features/skills/domain/entities/listed_skill.dart';
import 'package:cc_domain/features/skills/domain/entities/skill_lock.dart';
import 'package:cc_domain/features/skills/domain/scanner/installed_skill_status.dart';
import 'package:cc_domain/features/skills/domain/scanner/skill_scan_types.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/settings/providers/skill_security_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:yaml/yaml.dart';

/// Parsed skill metadata (name, content, description) plus its antivirus
/// posture (PRD 23): lock provenance and the freshest scan verdict for the
/// CURRENT on-disk bytes. Security fields are nullable: an unmanaged skill has
/// no lock state, origin or trust tier, and unscanned bytes have no verdict.
class SkillInfo {
  /// Creates a [SkillInfo].
  const SkillInfo({
    required this.name,
    required this.content,
    required this.description,
    this.computedHash = '',
    this.lockState,
    this.origin,
    this.trustTier,
    this.scanVerdict,
    this.scanFindings = const [],
    this.scanLlmReviewed = false,
    this.scanRulesStale = false,
  });

  /// Skill file name.
  final String name;

  /// Raw skill file content.
  final String content;

  /// Skill description extracted from YAML front-matter.
  final String description;

  /// Exact current package hash supplied by the catalog.
  final String computedHash;

  /// How the skill relates to `skills-lock.json`.
  final InstalledSkillLockState? lockState;

  /// Lock-recorded origin (null when unmanaged).
  final SkillOrigin? origin;

  /// Lock-recorded provenance trust tier (null when unmanaged).
  final SkillTrustTier? trustTier;

  /// The freshest cached scan verdict for the current bytes (null = these
  /// exact bytes were never scanned).
  final SkillScanVerdict? scanVerdict;

  /// The findings of that cached scan.
  final List<SkillScanFinding> scanFindings;

  /// Whether the Layer 3 LLM review ran for that scan.
  final bool scanLlmReviewed;

  /// Whether the cached scan predates the current scanner rules version.
  final bool scanRulesStale;
}

/// Provides the list of skills for a workspace with their antivirus posture.
///
/// One `skills.installedList` round trip: metadata + content + verdicts.
final skillListProvider = FutureProvider.family<List<SkillInfo>, String>((
  ref,
  workspaceId,
) async {
  final dtos = await ref
      .watch(skillSecurityControlProvider)
      .listInstalled(workspaceId);
  final skills = <SkillInfo>[
    for (final d in dtos)
      if (d.content != null)
        SkillInfo(
          name: d.slug,
          computedHash: d.computedHash,
          content: d.content!,
          description: extractYamlField(d.content!, 'description') ?? '',
          lockState: d.lockState,
          origin: d.origin,
          trustTier: d.trustTier,
          scanVerdict: d.scanVerdict,
          scanFindings: d.scanFindings,
          scanLlmReviewed: d.scanLlmReviewed,
          scanRulesStale: d.scanRulesStale,
        ),
  ];
  skills.sort((a, b) => a.name.compareTo(b.name));
  return skills;
});

/// Extracts the value of [field] from a YAML front-matter block.
String? extractYamlField(String content, String field) {
  final trimmed = content.trim();
  if (!trimmed.startsWith('---')) {
    return null;
  }
  final secondDelim = trimmed.indexOf('---', 3);
  if (secondDelim == -1) {
    return null;
  }
  final yamlStr = trimmed.substring(3, secondDelim).trim();
  try {
    final parsed = loadYaml(yamlStr);
    if (parsed is YamlMap) {
      if (parsed.containsKey(field)) {
        return (parsed[field] ?? '').toString();
      }
      return null;
    }
  } on Object catch (_) {
    // Malformed skill front-matter — treat as absent.
  }
  return null;
}

/// Returns the Markdown body after stripping YAML front-matter.
String extractMarkdownBody(String content) {
  final trimmed = content.trim();
  if (!trimmed.startsWith('---')) {
    return trimmed;
  }
  final secondDelim = trimmed.indexOf('---', 3);
  if (secondDelim == -1) {
    return trimmed;
  }
  return trimmed.substring(secondDelim + 3).trim();
}

/// The skills the repositories linked to a workspace ship
/// (`skills.repoSkillsForWorkspace`), ordered by repository, then slug. A
/// repository the caller cannot read is left out.
final repoSkillsProvider = FutureProvider.autoDispose
    .family<List<ListedSkill>, String>(
      (ref, workspaceId) => ref
          .watch(repoSkillsRepositoryProvider)
          .repoSkillsForWorkspace(workspaceId),
    );
