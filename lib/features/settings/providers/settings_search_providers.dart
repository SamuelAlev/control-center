import 'package:control_center/di/settings_registry.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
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

/// The settings sidebar's search: the query, the field's focus and the
/// highlighted result.
///
/// Shared because the field is held above the page list while the results
/// replace the list below it (`SettingsSidebarSearch`, `SettingsSidebarNav`).
final settingsSidebarSearchProvider =
    Provider.autoDispose<SettingsSidebarSearchController>((ref) {
      final controller = SettingsSidebarSearchController();
      ref.onDispose(controller.dispose);
      return controller;
    });

/// State of the settings sidebar search. Notifies when the query's text or
/// the highlight changes, not when only the caret moves: that keeps the
/// results and the highlight the arrows chose.
class SettingsSidebarSearchController extends ChangeNotifier {
  /// Creates a [SettingsSidebarSearchController].
  SettingsSidebarSearchController() {
    query.addListener(_onQueryChanged);
  }

  /// The query.
  final TextEditingController query = TextEditingController();

  /// The field's focus, which also carries the arrow and Escape keys.
  late final FocusNode focusNode = FocusNode(
    debugLabel: 'settings search',
    onKeyEvent: _onKey,
  );

  /// What the query matched, set by the list that shows it.
  List<SettingsSearchResult> results = const [];

  /// Opens a result, set by the list that shows them.
  ValueChanged<SettingsSearchResult>? onOpen;

  /// The index in [results] that Enter opens.
  int get highlighted => _highlighted < results.length ? _highlighted : 0;
  int _highlighted = 0;
  String _lastQuery = '';

  void _onQueryChanged() {
    if (query.text == _lastQuery) {
      return;
    }
    _lastQuery = query.text;
    _highlighted = 0;
    notifyListeners();
  }

  /// Empties the query and leaves the field.
  void clear() {
    query.clear();
    focusNode.unfocus();
  }

  /// Opens the highlighted result, if the query matched anything.
  void submit() {
    if (results.isNotEmpty) {
      onOpen?.call(results[highlighted]);
    }
  }

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.escape) {
      // First Escape empties the query; with nothing typed it leaves the
      // field.
      if (query.text.isEmpty) {
        focusNode.unfocus();
      } else {
        query.clear();
      }
      return KeyEventResult.handled;
    }
    if (results.isEmpty) {
      return KeyEventResult.ignored;
    }
    final step = key == LogicalKeyboardKey.arrowDown
        ? 1
        : key == LogicalKeyboardKey.arrowUp
        ? -1
        : 0;
    if (step == 0) {
      return KeyEventResult.ignored;
    }
    _highlighted = (highlighted + step) % results.length;
    notifyListeners();
    return KeyEventResult.handled;
  }

  @override
  void dispose() {
    query.dispose();
    focusNode.dispose();
    super.dispose();
  }
}
