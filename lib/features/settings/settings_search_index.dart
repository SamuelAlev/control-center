import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_harness/provider.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';

part 'settings_search_index_server.dart';
part 'settings_search_index_workspace.dart';
part 'settings_search_index_you.dart';

/// What the sidebar search knows about the pages settings itself owns: the
/// cards and rows on each, by the label the page shows, and the names its
/// data carries (the providers and runners, the speech models).
///
/// A page a feature contributes lists its own entries in that feature's
/// `settings_contributions.dart`. `settings_search_test.dart` fails when a
/// page has no entry at all.
List<SettingsSearchEntry> get settingsOwnSearchEntries => [
  ..._youEntries,
  ..._workspaceEntries,
  ..._serverEntries,
  ..._providerNameEntries,
];

/// The providers and runners the providers page lists, by the name it shows.
/// Read from their catalogs, so a provider added there is found here too.
List<SettingsSearchEntry> get _providerNameEntries => [
  for (final meta in harnessProviderMetas.values)
    SettingsSearchEntry.named(
      pageId: 'server.providers',
      name: meta.displayName,
    ),
  for (final adapter in predefinedAdapters)
    SettingsSearchEntry.named(pageId: 'server.providers', name: adapter.name),
];
