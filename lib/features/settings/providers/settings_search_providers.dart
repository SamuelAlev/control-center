import 'package:control_center/di/settings_registry.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Everything the settings search matches beyond page names: the labels each
/// page lists for itself, and the names its data holds right now.
///
/// Watched only while a query is typed, so opening settings does not load
/// every page's data; each source follows its own providers, and one that
/// fails costs its names, not the search.
final settingsSearchEntriesProvider =
    Provider.autoDispose<List<SettingsSearchEntry>>((ref) {
      final registry = ref.watch(settingsRegistryProvider);
      final live = <SettingsSearchEntry>[];
      for (final source in registry.searchSources) {
        try {
          for (final name in source.names(ref)) {
            if (name.trim().isNotEmpty) {
              live.add(
                SettingsSearchEntry.named(
                  pageId: source.pageId,
                  sectionId: source.sectionId,
                  name: name.trim(),
                ),
              );
            }
          }
        } on Object {
          // The page reports its own failures; the search has nothing to add.
          continue;
        }
      }
      return [...registry.searchEntries, ...live];
    });
