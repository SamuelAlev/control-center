import 'package:cc_data/cc_data.dart' show RigBackendView;
import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:cc_domain/core/domain/value_objects/agent_skills.dart';
import 'package:cc_domain/features/mcp/domain/ports/workspace_mcp_server_control.dart';
import 'package:cc_domain/features/newsfeed/domain/entities/rss_feed.dart';
import 'package:cc_infra/cc_infra.dart'
    show DiarizationModelInfo, EmbeddingModelInfo, VoiceModelInfo;
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/di/settings_registry.dart';
import 'package:control_center/features/agents/providers/agent_providers.dart';
import 'package:control_center/features/mcp/providers/workspace_mcp_servers_provider.dart';
import 'package:control_center/features/newsfeed/providers/newsfeed_providers.dart';
import 'package:control_center/features/rigs/providers/rig_providers.dart';
import 'package:control_center/features/settings/providers/settings_search_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_nav.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/app_localizations_en.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/active_workspace.dart';
import 'presentation/widgets/sections/integrations/mcp_servers/fake_workspace_mcp_server_control.dart';

/// The sidebar search finds a page by what is on it, so every page has to
/// say what that is, in the registry the sidebar reads.
void main() {
  final l10n = AppLocalizationsEn();
  late List<SettingsSearchEntry> entries;

  setUp(() {
    final container = ProviderContainer();
    addTearDown(container.dispose);
    entries = container.read(settingsRegistryProvider).searchEntries;
  });

  List<SettingsSearchResult> search(
    String query, {
    bool Function(SettingsNavItem)? isShown,
  }) => searchSettings(
    query: query,
    l10n: l10n,
    entries: entries,
    isShown: isShown ?? (_) => true,
  );

  group('the index', () {
    test('every page lists what is on it', () {
      // Labs lists features that come and go, and has nothing of its own.
      const emptyByDesign = {'you.labs'};
      final indexed = {for (final e in entries) e.pageId};
      final missing = [
        for (final item in kSettingsNavItems)
          if (!emptyByDesign.contains(item.id) && !indexed.contains(item.id))
            item.id,
      ];
      expect(
        missing,
        isEmpty,
        reason: 'these pages are found only by their name: $missing',
      );
    });

    test('every entry names a real page and one of its subjects', () {
      final pages = {for (final item in kSettingsNavItems) item.id: item};
      final wrong = <String>[];
      for (final e in entries) {
        final page = pages[e.pageId];
        final where = '${e.pageId}/${e.sectionId} "${e.text(l10n)}"';
        if (page == null) {
          wrong.add('no such page: $where');
        } else if (e.sectionId != null &&
            !page.sections.any((s) => s.id == e.sectionId)) {
          wrong.add('no such subject: $where');
        }
      }
      expect(wrong, isEmpty, reason: wrong.join('\n'));
    });

    test('every entry has text to match', () {
      final blank = [
        for (final e in entries)
          if (e.text(l10n).trim().isEmpty) e.pageId,
      ];
      expect(blank, isEmpty);
    });

    // The speech and search models live in cc_infra, which the client cannot
    // import, so the index names them by hand. A model added there without a
    // name here would be on its page and unfindable.
    test('every model the server ships is found by its name', () {
      List<String> namedOn(String pageId) => [
        for (final e in entries)
          if (e.pageId == pageId && e.name != null) e.name!.toLowerCase(),
      ];
      final voice = namedOn('server.voice');
      final maintenance = namedOn('server.maintenance');
      final unnamed = [
        for (final m in VoiceModelInfo.all)
          if (!voice.any(m.displayName.toLowerCase().contains)) m.displayName,
        if (!voice.any(
          DiarizationModelInfo.pyannoteWespeaker.displayName
              .toLowerCase()
              .contains,
        ))
          DiarizationModelInfo.pyannoteWespeaker.displayName,
        if (!maintenance.any(
          EmbeddingModelInfo.allMiniLmL6V2.displayName.toLowerCase().contains,
        ))
          EmbeddingModelInfo.allMiniLmL6V2.displayName,
      ];
      expect(unnamed, isEmpty, reason: 'no entry names $unnamed');
    });
  });

  group('searchSettings', () {
    test('a model name finds the page that manages it', () {
      final results = search('parakeet');
      expect(results, isNotEmpty);
      expect(results.first.item.id, 'server.voice');
      expect(results.first.match, 'Parakeet');
    });

    test('a subject opens the page at it', () {
      expect(
        search('backup').any(
          (r) => r.item.id == 'server.maintenance' && r.sectionId == 'backup',
        ),
        isTrue,
      );
      expect(
        search(
          'newsfeed',
        ).any((r) => r.item.id == 'you.general' && r.sectionId == 'newsfeed'),
        isTrue,
      );
    });

    test('a button under a subject opens the page at that subject', () {
      final result = search('back up now').first;
      expect(result.item.id, 'server.maintenance');
      expect(result.sectionId, 'backup');
      expect(result.match, l10n.backupNowAction);
    });

    test('a row finds the page it is on', () {
      expect(search('ligatures').first.item.id, 'you.appearance');
      expect(search('quiet hours').first.item.id, 'you.notifications');
      expect(search('saml').first.item.id, 'server.sso');
    });

    test('a page the sidebar hides is never a result', () {
      final results = search(
        'parakeet',
        isShown: (item) => item.id != 'server.voice',
      );
      expect(results.where((r) => r.item.id == 'server.voice'), isEmpty);
    });

    test('an empty query finds nothing', () {
      expect(search(''), isEmpty);
      expect(search('   '), isEmpty);
    });

    test('a vague query stops at the limit', () {
      expect(search('e'), hasLength(kSettingsSearchLimit));
    });

    test('a word only the sentence under a row holds finds the row', () {
      // "programming" is in no label, subject or name: only in what the
      // ligatures switch says it does.
      final results = search('programming');
      expect(
        results.any(
          (r) =>
              r.item.id == 'you.appearance' &&
              r.match == l10n.codeFontLigatures,
        ),
        isTrue,
      );
      // The result shows the row's label, not the sentence.
      expect(results.every((r) => r.match != null), isTrue);
    });

    test('a row found by its sentence ranks after rows found by name', () {
      String alpha(AppLocalizations _) => 'Alpha';
      String zebraSentence(AppLocalizations _) => 'Paints a zebra crossing';
      final results = searchSettings(
        query: 'zebra',
        l10n: l10n,
        entries: [
          SettingsSearchEntry(
            pageId: 'server.voice',
            title: alpha,
            detail: zebraSentence,
          ),
          const SettingsSearchEntry.named(
            pageId: 'server.mcp',
            name: 'Zebra mode',
          ),
        ],
        isShown: (_) => true,
      );
      expect([for (final r in results) r.match], ['Zebra mode', 'Alpha']);
    });
  });

  group('names from the pages\' data', () {
    final agent = Agent(
      id: 'agent-1',
      name: 'Release Shepherd',
      title: 'Ships the train',
      agentMdPath: '.cc/agent-1.md',
      workspaceId: kTestWorkspaceId,
      skills: AgentSkills(const []),
      createdAt: DateTime(2026),
    );
    final feed = RssFeed(
      id: 'feed-1',
      name: 'Lobsters Daily',
      url: 'https://example.com/feed',
      description: '',
      enabled: true,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );
    final mcpServer = httpEntry(name: 'figmatic-bridge', userId: 'me');

    Future<List<SettingsSearchEntry>> liveEntries({
      SettingsRegistry? registry,
    }) async {
      final container = ProviderContainer(
        overrides: [
          activeWorkspaceIdOverride(),
          isDemoServerProvider.overrideWithValue(false),
          rigCapabilitiesProvider.overrideWith(
            (ref) async => const [
              RigBackendView(
                backend: 'ios_simulator',
                label: 'iOS Simulator',
                available: true,
                surfaces: ['computer'],
              ),
            ],
          ),
          workspaceAgentsProvider.overrideWith(
            (ref, workspaceId) => Stream.value([agent]),
          ),
          feedsProvider.overrideWith((ref) => Stream.value([feed])),
          workspaceMcpServersProvider.overrideWith(
            (ref, key) async =>
                key.scope == McpServerScope.personal ? [mcpServer] : null,
          ),
          if (registry != null)
            settingsRegistryProvider.overrideWithValue(registry),
        ],
      );
      addTearDown(container.dispose);
      // The provider is auto-dispose: hold it while the lists arrive.
      container.listen(settingsSearchEntriesProvider, (_, _) {});
      await container.read(rigCapabilitiesProvider.future);
      await container.read(workspaceAgentsProvider(kTestWorkspaceId).future);
      await container.read(feedsProvider.future);
      await container.read(
        workspaceMcpServersProvider((
          workspaceId: kTestWorkspaceId,
          scope: McpServerScope.personal,
        )).future,
      );
      return container.read(settingsSearchEntriesProvider);
    }

    List<SettingsSearchResult> searchIn(
      List<SettingsSearchEntry> live,
      String query,
    ) => searchSettings(
      query: query,
      l10n: l10n,
      entries: live,
      isShown: (_) => true,
    );

    test('a backend the server reports finds the rigs page', () async {
      final live = await liveEntries();
      final first = searchIn(live, 'iOS simu').first;
      expect(first.item.id, 'server.rigs');
      expect(first.match, 'iOS Simulator');
    });

    test('an agent, a feed and an MCP server find their pages', () async {
      final live = await liveEntries();

      final byAgent = searchIn(live, 'release shep').first;
      expect(byAgent.item.id, 'workspace.agents');
      expect(byAgent.match, 'Release Shepherd');

      final byFeed = searchIn(live, 'lobsters').first;
      expect(byFeed.item.id, 'you.general');
      expect(byFeed.sectionId, 'newsfeed');
      expect(byFeed.match, 'Lobsters Daily');

      final byServer = searchIn(live, 'figmatic').first;
      expect(byServer.item.id, 'server.mcp');
      expect(byServer.match, 'figmatic-bridge');
    });

    test('a source that throws costs only its own names', () async {
      final real = ProviderContainer();
      addTearDown(real.dispose);
      final registry = real.read(settingsRegistryProvider);
      final live = await liveEntries(
        registry: SettingsRegistry(
          searchEntries: registry.searchEntries,
          searchSources: [
            SettingsSearchSource(
              pageId: 'server.voice',
              names: (_) => throw StateError('refused'),
            ),
            SettingsSearchSource(
              pageId: 'server.voice',
              names: (_) sync* {
                yield 'Kestrel';
                throw StateError('refused halfway');
              },
            ),
            ...registry.searchSources,
          ],
        ),
      );
      expect(searchIn(live, 'iOS simu').first.match, 'iOS Simulator');
      expect(searchIn(live, 'parakeet').first.item.id, 'server.voice');
    });

    test('every source names a real page and one of its subjects', () {
      final container = ProviderContainer();
      addTearDown(container.dispose);
      final pages = {for (final item in kSettingsNavItems) item.id: item};
      final wrong = <String>[];
      for (final source
          in container.read(settingsRegistryProvider).searchSources) {
        final page = pages[source.pageId];
        if (page == null) {
          wrong.add('no such page: ${source.pageId}');
        } else if (source.sectionId != null &&
            !page.sections.any((s) => s.id == source.sectionId)) {
          wrong.add('no such subject: ${source.pageId}/${source.sectionId}');
        }
      }
      expect(wrong, isEmpty, reason: wrong.join('\n'));
    });

    test(
      'with no workspace selected, workspace names are not offered',
      () async {
        final container = ProviderContainer(
          overrides: [
            activeWorkspaceIdOverride(null),
            isDemoServerProvider.overrideWithValue(false),
            workspaceAgentsProvider.overrideWith(
              (ref, workspaceId) => Stream.value([agent]),
            ),
          ],
        );
        addTearDown(container.dispose);
        container
          ..listen(settingsSearchEntriesProvider, (_, _) {})
          // Loaded all the same: the source is what keeps them out.
          ..listen(workspaceAgentsProvider(kTestWorkspaceId), (_, _) {});
        await container.read(workspaceAgentsProvider(kTestWorkspaceId).future);
        final live = container.read(settingsSearchEntriesProvider);
        expect(live.where((e) => e.name == 'Release Shepherd'), isEmpty);
      },
    );
  });
}
