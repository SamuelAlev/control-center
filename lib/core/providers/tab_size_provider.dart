import 'package:control_center/core/constants/app_constants.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The tab sizes a person can choose from, in columns.
const List<int> kTabSizes = [2, 4, 8];

/// The tab size of a fresh install.
const int kDefaultTabSize = 4;

/// How many columns the Tab key indents by in Markdown fields (documents,
/// the composer, notes and comments).
final tabSizeProvider = NotifierProvider<TabSizeNotifier, int>(
  TabSizeNotifier.new,
);

/// Loads and persists the tab size.
class TabSizeNotifier extends Notifier<int> {
  late AppPreferences _prefs;

  @override
  int build() {
    _prefs = ref.watch(appPreferencesProvider);
    final saved = _prefs.getInt(tabSizeKey);
    return kTabSizes.contains(saved) ? saved! : kDefaultTabSize;
  }

  /// Sets the tab size to one of [kTabSizes] and persists it.
  Future<void> setSize(int size) async {
    assert(kTabSizes.contains(size), 'unknown tab size $size');
    await _prefs.setInt(tabSizeKey, size);
    state = size;
  }
}
