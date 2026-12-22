import 'dart:convert';

import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/core/domain/services/slugify.dart';
import 'package:cc_domain/features/skills/domain/entities/skill_lock.dart';
import 'package:cc_domain/features/skills/domain/ports/skill_bundle_port.dart';
import 'package:cc_domain/features/skills/domain/value_objects/skill_ref.dart';
import 'package:crypto/crypto.dart';

/// The instructions one agent of an older install carried: what the
/// workspace's agent rows held before the upgrade dropped them.
class AgentPromptSource {
  /// Creates an [AgentPromptSource].
  const AgentPromptSource({
    required this.id,
    required this.name,
    this.title,
    this.persona,
    this.systemPrompt,
  });

  /// The agent's id; the converted skill's lock entry records it.
  final String id;

  /// The agent's name; the skill's slug is derived from it.
  final String name;

  /// The agent's title, when it had one.
  final String? title;

  /// The agent's persona text.
  final String? persona;

  /// The agent's system prompt text.
  final String? systemPrompt;
}

/// SHA-256 (hex) of the trimmed, `\n`-normalized instruction texts the
/// built-in agents were seeded with, by agent name: the whole `AGENTS.md`
/// and its body without front matter (which a reset to the default copied
/// into the persona), and the content synthesizer's persona. An agent whose
/// every text is in its name's set was never edited and is not converted.
const Map<String, Set<String>> kSeededAgentPromptHashes = {
  'ceo': {
    '401ec3ba8b98686c0fe8f465b56b23a0b1f4a8c91b4f6ac7272370c3fcb7326b',
    '2855a0fb457c14b56be8809c1b013c154d27c2fdd3f538b08c72d23911e2d18a',
  },
  'qa': {
    '9c4384a87c8d7baa0a796b3e7aec5b968c7cfd2524e608792a4121034540d9f9',
    'e21377422a2172bf230931056c6dd9ed097dff2f4f10755968c0eb08a6e5f927',
  },
  'architect': {
    'ce2a25a29d9e901debb552020e473c9bf32e096cde10591753c5aa9cec857576',
    'fb286aa6aea2d25535fefb8b670dcfd633ee7fb87136ec18ce4e0a3183d3f8a3',
  },
  'engineer': {
    '5d910db0d3427a44543b0091a3d0d5d723bc0f9bf2889f5768e97e640d6112ab',
    '8a67083f5f1a966454c362800e9393b93b23d1858434eaa3d252fe55b505bd91',
  },
  'librarian': {
    'ceeb99e5cec941cbcb52ab7544c7480df44a43283973bb0ad14993c21cd41eb0',
    '61d54c6c39b3f1dbf63b4cd73727fd92f535a3f68f94af0fb463c2ee50e446ec',
  },
  'content-synthesizer': {
    'ecec0f3a5ca25aa39fe85cfbdb7eb0764f8bda187596ad4f80319a611cda9c48',
    '523d06eeab475b1bc21d94aa3b5d23e9fe6bc06ed0f3789f24ae09f2b569b909',
  },
};

/// The hash [kSeededAgentPromptHashes] holds for [text].
String agentPromptHash(String text) => sha256
    .convert(utf8.encode(text.replaceAll('\r\n', '\n').trim()))
    .toString();

/// Turns the instructions of the agents an older install had into workspace
/// skills, once, at the first boot after the upgrade.
///
/// Each agent with a persona or a system prompt becomes the skill
/// `<workspace>/skills/<slug>`: the slug comes from its name (made unique
/// against the workspace's skills), its `SKILL.md` carries `name` and
/// `description` front matter and the text as body, and the lock records it
/// as a [SkillOrigin.manual] skill whose source is `agent:<agentId>`. A
/// built-in agent whose text is still its seed's is skipped. An agent whose
/// source the lock already records is skipped, so a conversion interrupted
/// before the server discarded its rows converts nothing twice.
class AgentPromptSkillConversion {
  /// Creates an [AgentPromptSkillConversion].
  AgentPromptSkillConversion({
    required this._filesystem,
    required this._bundles,
    this._seedHashes = kSeededAgentPromptHashes,
  });

  final WorkspaceFilesystemPort _filesystem;
  final SkillBundlePort _bundles;
  final Map<String, Set<String>> _seedHashes;

  /// The lock source a converted agent's skill records.
  static String sourceOf(String agentId) => 'agent:$agentId';

  /// Converts [agents] of [workspaceId], in order. Returns the slugs written.
  Future<List<String>> convert(
    String workspaceId,
    List<AgentPromptSource> agents,
  ) async {
    final lock = await _bundles.readLock(workspaceId);
    final converted = {for (final e in lock.skills.values) e.source};
    final taken = {
      ...await _filesystem.listSkillSlugs(workspaceId),
      ...lock.skills.keys,
    };
    final written = <String>[];
    for (final agent in agents) {
      final texts = [
        for (final text in [agent.systemPrompt, agent.persona])
          if (text != null && text.trim().isNotEmpty) text.trim(),
      ];
      if (texts.isEmpty ||
          converted.contains(sourceOf(agent.id)) ||
          _isUnchangedSeed(agent.name, texts)) {
        continue;
      }
      final slug = _uniqueSlug(agent.name, taken);
      await _filesystem.writeSkillFile(
        workspaceId,
        slug,
        skillMarkdown(slug: slug, agent: agent, body: texts.join('\n\n')),
      );
      await _bundles.pinLocal(
        workspaceId: workspaceId,
        slug: slug,
        source: sourceOf(agent.id),
      );
      taken.add(slug);
      converted.add(sourceOf(agent.id));
      written.add(slug);
    }
    return written;
  }

  bool _isUnchangedSeed(String name, List<String> texts) {
    final seeded = _seedHashes[name];
    return seeded != null &&
        texts.every((text) => seeded.contains(agentPromptHash(text)));
  }

  static String _uniqueSlug(String name, Set<String> taken) {
    var base = slugify(name);
    if (!SkillRef.isValidPart(base)) {
      base = 'agent';
    }
    if (base.length > 120) {
      base = base.substring(0, 120).replaceAll(RegExp(r'-+$'), '');
    }
    var slug = base;
    for (var n = 2; taken.contains(slug); n++) {
      slug = '$base-$n';
    }
    return slug;
  }

  /// The `SKILL.md` of [agent]'s skill: front matter, then [body].
  ///
  /// Each value is one double-quoted line with no double quote or backslash
  /// in it, so the flat front-matter reader and a YAML reader both read it
  /// as written.
  static String skillMarkdown({
    required String slug,
    required AgentPromptSource agent,
    required String body,
  }) {
    final title = agent.title?.trim();
    final description = title == null || title.isEmpty
        ? 'Instructions of the agent ${agent.name}'
        : '$title: instructions of the agent ${agent.name}';
    return '---\n'
        'name: ${_frontMatterValue(slug)}\n'
        'description: ${_frontMatterValue(description)}\n'
        '---\n\n'
        '$body\n';
  }

  static String _frontMatterValue(String value) {
    final line = value
        .replaceAll(RegExp(r'["\\]'), '')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    return '"$line"';
  }
}
