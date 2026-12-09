import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/keybindings/keybinding_dispatcher.dart';
import 'package:control_center/core/keybindings/keybinding_providers.dart';
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/settings_sidebar_search.dart';
import 'package:control_center/features/settings/providers/settings_search_providers.dart';
import 'package:control_center/features/settings/settings_nav.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// The settings destinations as sidebar groups, shown in place of the global
/// navigation while a settings route is open.
///
/// Rendered from `kSettingsNav`, the single source of truth for the settings
/// information architecture. Groups are SCOPES — You / Workspace / Server —
/// because "who does this affect?" is the question the old topic-based
/// grouping could not answer. In the collapsed rail the group labels drop out
/// and each item is its icon with a tooltip.
///
/// A search field sits above the groups (`/` focuses it). While it holds a
/// query the groups give way to what matched: pages by name, and the cards
/// and rows on them (`SettingsRegistry.searchEntries`), each naming the page
/// it is on. Arrows move the highlight, Enter opens it, Escape clears.
class SettingsSidebarNav extends ConsumerStatefulWidget {
  /// Creates a [SettingsSidebarNav].
  const SettingsSidebarNav({
    super.key,
    required this.location,
    required this.workspaceId,
  });

  /// The current matched router location, used to resolve the selected item.
  final String location;

  /// The active workspace id, used to build each destination's route.
  final String workspaceId;

  @override
  ConsumerState<SettingsSidebarNav> createState() => _SettingsSidebarNavState();
}

class _SettingsSidebarNavState extends ConsumerState<SettingsSidebarNav> {
  final _query = TextEditingController();
  late final FocusNode _searchFocus = FocusNode(
    debugLabel: 'settings search',
    onKeyEvent: _onSearchKey,
  );
  KeybindingScopeHandle? _shortcut;
  List<SettingsSearchResult> _results = const [];
  int _highlighted = 0;
  String _lastQuery = '';

  @override
  void initState() {
    super.initState();
    _query.addListener(_onQueryChanged);
    // `/` from anywhere in settings puts the caret in the field.
    _shortcut = ref.read(keybindingDispatcherProvider).registerScope({
      'settings.search': _searchFocus.requestFocus,
    });
  }

  @override
  void dispose() {
    _shortcut?.dispose();
    _query.dispose();
    _searchFocus.dispose();
    super.dispose();
  }

  // The controller also notifies when only the caret moves; that keeps the
  // results and the highlight the arrows chose.
  void _onQueryChanged() {
    if (_query.text == _lastQuery) {
      return;
    }
    _lastQuery = _query.text;
    setState(() => _highlighted = 0);
  }

  void _clear() {
    _query.clear();
    _searchFocus.unfocus();
  }

  void _open(SettingsSearchResult result) {
    final page = result.item.route(widget.workspaceId);
    final section = result.sectionId;
    context.go(section == null ? page : settingsSectionRoute(page, section));
    _clear();
  }

  KeyEventResult _onSearchKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent) {
      return KeyEventResult.ignored;
    }
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.escape) {
      // First Escape empties the query; with nothing typed it leaves the
      // field.
      if (_query.text.isEmpty) {
        _searchFocus.unfocus();
      } else {
        _query.clear();
      }
      return KeyEventResult.handled;
    }
    if (_results.isEmpty) {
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
    setState(() => _highlighted = (_highlighted + step) % _results.length);
    return KeyEventResult.handled;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final location = widget.location;
    final workspaceId = widget.workspaceId;
    // Install-wide destinations are the operator's; the server refuses every
    // other caller, so offering them is a form that ends in an error.
    final isServerOwner = ref.watch(isServerOwnerProvider);
    final isWorkspaceAdmin = ref.watch(isWorkspaceAdminAnywhereProvider);
    // "Any forge", not "GitHub": someone who works only on GitLab has a
    // complete setup, and dotting their sidebar forever would train them to
    // ignore the dot.
    final needsForgeAccount = !ref.watch(hasAnyForgeConnectedProvider);

    bool shown(SettingsNavItem entry) =>
        entry.availableHere &&
        entry.shownTo(
          isServerOwner: isServerOwner,
          isWorkspaceAdmin: isWorkspaceAdmin,
        );

    CcSidebarItem? item(SettingsNavItem entry) {
      if (!shown(entry)) {
        return null;
      }
      final route = entry.route(workspaceId);
      final selected = entry.matchesSubroutes
          ? (location == route || location.startsWith('$route/'))
          : location == route;
      // The only attention affordance: agents cannot reach a code host until
      // the person connects a forge, and they do that on their profile.
      final attention = needsForgeAccount && entry.id == 'you.profile';
      return CcSidebarItem(
        icon: entry.icon,
        label: entry.label(l10n),
        badge: attention
            ? _AttentionDot(
                semanticLabel: l10n.needsSetupLabel,
                selected: selected,
              )
            : null,
        selected: selected,
        onPressed: () => context.go(route),
      );
    }

    // The rail has no room for a field; the pages stay one click away there.
    final collapsed = CcSidebarScope.collapsedOf(context) ?? false;
    final query = collapsed ? '' : _query.text;
    final searching = query.trim().isNotEmpty;
    _results = searching
        ? searchSettings(
            query: query,
            l10n: l10n,
            entries: ref.watch(settingsSearchEntriesProvider),
            isShown: shown,
          )
        : const [];
    if (_highlighted >= _results.length) {
      _highlighted = 0;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (!collapsed)
          SettingsSidebarSearchField(
            controller: _query,
            focusNode: _searchFocus,
            onSubmitted: () {
              if (_results.isNotEmpty) {
                _open(_results[_highlighted]);
              }
            },
            onClear: _clear,
          ),
        if (searching)
          SettingsSidebarSearchResults(
            query: query,
            results: _results,
            highlighted: _highlighted,
            onOpen: _open,
          )
        else
          for (final group in kSettingsNav)
            if (group.items.map(item).whereType<CcSidebarItem>().toList()
                case final visible when visible.isNotEmpty)
              CcSidebarGroup(label: group.label(l10n), children: visible),
      ],
    );
  }
}

/// A small caution-amber dot that flags a settings category needing setup.
/// Paired with a [Semantics] label so it isn't status-by-color-alone.
class _AttentionDot extends StatelessWidget {
  const _AttentionDot({required this.semanticLabel, required this.selected});

  final String semanticLabel;

  /// On the selected row's solid brand fill the amber dot fails contrast, so
  /// it renders in `accentOn` like the row's other content.
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? (context.designSystem?.accentOn ?? const Color(0xFFFFFFFF))
        : (context.designSystem?.fgWarningPrimary ?? const Color(0xFFCA8504));
    return CcTooltip(
      message: semanticLabel,
      child: Semantics(
        label: semanticLabel,
        child: Container(
          width: 7,
          height: 7,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
      ),
    );
  }
}
