import 'package:cc_domain/core/domain/ports/workspace_filesystem_port.dart';
import 'package:cc_domain/features/skills/domain/entities/skill_lock.dart';
import 'package:cc_domain/features/skills/domain/ports/skill_bundle_port.dart';
import 'package:cc_harness_runtime/cc_harness_runtime.dart'
    show MarkdownFrontmatter;
import 'package:cc_infra/src/skills/agent_prompt_skills.dart';
import 'package:test/test.dart';

class _Fs implements WorkspaceFilesystemPort {
  final Map<String, String> skills = {};

  @override
  Future<List<String>> listSkillSlugs(String workspaceId) async =>
      skills.keys.toList();

  @override
  Future<void> writeSkillFile(
    String workspaceId,
    String slug,
    String content,
  ) async => skills[slug] = content;

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Bundles implements SkillBundlePort {
  _Bundles(this.fs);

  final _Fs fs;
  SkillLock lock = SkillLock.empty;

  @override
  Future<SkillLock> readLock(String workspaceId) async => lock;

  @override
  Future<SkillLockEntry> pinLocal({
    required String workspaceId,
    required String slug,
    SkillOrigin origin = SkillOrigin.manual,
    String source = 'workspace',
  }) async {
    if (!fs.skills.containsKey(slug)) {
      throw StateError('not on disk');
    }
    final entry = SkillLockEntry(
      slug: slug,
      source: source,
      sourceType: origin,
      skillPath: 'skills/$slug/SKILL.md',
      computedHash: 'hash-$slug',
    );
    lock = lock.withEntry(entry);
    return entry;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _Fs fs;
  late _Bundles bundles;

  setUp(() {
    fs = _Fs();
    bundles = _Bundles(fs);
  });

  AgentPromptSkillConversion conversion({
    Map<String, Set<String>> seedHashes = kSeededAgentPromptHashes,
  }) => AgentPromptSkillConversion(
    filesystem: fs,
    bundles: bundles,
    seedHashes: seedHashes,
  );

  test('writes one manual skill per agent with instructions, front matter '
      'first, and records its agent in the lock', () async {
    final written = await conversion().convert('ws', const [
      AgentPromptSource(
        id: 'a1',
        name: 'Release Captain',
        title: 'Ships releases',
        persona: 'You are calm.',
        systemPrompt: 'Always tag the release.',
      ),
    ]);

    expect(written, ['release-captain']);
    expect(
      fs.skills['release-captain'],
      '---\n'
      'name: "release-captain"\n'
      'description: "Ships releases: instructions of the agent Release '
      'Captain"\n'
      '---\n\n'
      'Always tag the release.\n\nYou are calm.\n',
    );
    // The front-matter reader the skill loaders use reads it back as written.
    final front = MarkdownFrontmatter.parse(fs.skills['release-captain']!);
    expect(front['name'], 'release-captain');
    expect(
      front['description'],
      'Ships releases: instructions of the agent Release Captain',
    );
    final entry = bundles.lock.skills['release-captain']!;
    expect(entry.sourceType, SkillOrigin.manual);
    expect(entry.source, 'agent:a1');
  });

  test('quotes, backslashes and line breaks never reach the front matter', () {
    final md = AgentPromptSkillConversion.skillMarkdown(
      slug: 'x',
      agent: const AgentPromptSource(
        id: 'a1',
        name: 'The "Boss"',
        title: 'Line\none \\ two',
      ),
      body: 'Body.',
    );
    final front = MarkdownFrontmatter.parse(md);
    expect(
      front['description'],
      'Line one two: instructions of the agent The Boss',
    );
    expect(front.body.trim(), 'Body.');
  });

  test('an agent with no instructions writes nothing', () async {
    final written = await conversion().convert('ws', const [
      AgentPromptSource(id: 'a1', name: 'Empty', persona: '  '),
    ]);
    expect(written, isEmpty);
    expect(fs.skills, isEmpty);
  });

  test('a slug the workspace already has gets a suffix', () async {
    fs.skills['reviewer'] = 'existing';
    fs.skills['reviewer-2'] = 'existing too';

    final written = await conversion().convert('ws', const [
      AgentPromptSource(id: 'a1', name: 'Reviewer', persona: 'Be strict.'),
      AgentPromptSource(id: 'a2', name: 'reviewer!', persona: 'Be kind.'),
    ]);

    expect(written, ['reviewer-3', 'reviewer-4']);
    expect(fs.skills['reviewer'], 'existing');
    expect(fs.skills['reviewer-3'], contains('Be strict.'));
    expect(fs.skills['reviewer-4'], contains('Be kind.'));
  });

  test('a name with no usable characters becomes "agent"', () async {
    final written = await conversion().convert('ws', const [
      AgentPromptSource(id: 'a1', name: '???', persona: 'Hi.'),
    ]);
    expect(written, ['agent']);
  });

  test('running again converts nothing twice', () async {
    const agents = [
      AgentPromptSource(id: 'a1', name: 'Writer', persona: 'Write well.'),
    ];
    await conversion().convert('ws', agents);
    final again = await conversion().convert('ws', agents);

    expect(again, isEmpty);
    expect(fs.skills.keys, ['writer']);
  });

  test('a built-in agent with its seeded text is skipped; one edited is '
      'converted', () async {
    const seeded = 'You are the QA agent.';
    final hashes = {
      'qa': {agentPromptHash(seeded)},
    };

    final written = await conversion(seedHashes: hashes).convert('ws', const [
      AgentPromptSource(id: 'q1', name: 'qa', persona: '\r\n$seeded\n'),
      AgentPromptSource(
        id: 'q2',
        name: 'qa',
        persona: seeded,
        systemPrompt: 'Also check accessibility.',
      ),
    ]);

    expect(written, ['qa']);
    expect(fs.skills['qa'], contains('Also check accessibility.'));
  });

  test('the shipped seed hashes cover every built-in agent', () {
    expect(kSeededAgentPromptHashes.keys, {
      'ceo',
      'qa',
      'architect',
      'engineer',
      'librarian',
      'content-synthesizer',
    });
    for (final hashes in kSeededAgentPromptHashes.values) {
      expect(hashes, everyElement(matches(RegExp(r'^[0-9a-f]{64}$'))));
    }
  });
}
