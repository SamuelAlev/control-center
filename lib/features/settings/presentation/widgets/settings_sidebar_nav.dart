import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/forge/providers/forge_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/settings_sidebar_search.dart';
import 'package:control_center/features/settings/providers/settings_search_providers.dart';
import 'package:control_center/features/settings/settings_nav.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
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
/// The search field is `SettingsSidebarSearch`, held above this list so it
/// never scrolls away (`/` focuses it). While it holds a query the groups
/// give way to what matched: pages by name, and the cards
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
  late final SettingsSidebarSearchController _search;
  // Keeps the shared search alive while the list is the only one watching.
  late final ProviderSubscription<SettingsSidebarSearchController> _searchSub;

  @override
  void initState() {
    super.initState();
    _searchSub = ref.listenManual(settingsSidebarSearchProvider, (_, _) {});
    _search = _searchSub.read()
      ..addListener(_onSearchChanged)
      ..onOpen = _open;
  }

  @override
  void dispose() {
    _search.removeListener(_onSearchChanged);
    if (_search.onOpen == _open) {
      _search
        ..onOpen = null
        ..results = const [];
    }
    _searchSub.close();
    super.dispose();
  }

  void _onSearchChanged() {
    if (mounted) {
      setState(() {});
    }
  }

  void _open(SettingsSearchResult result) {
    final page = result.item.route(widget.workspaceId);
    final section = result.sectionId;
    context.go(section == null ? page : settingsSectionRoute(page, section));
    _search.clear();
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
    final query = collapsed ? '' : _search.query.text;
    final searching = query.trim().isNotEmpty;
    final results = searching
        ? searchSettings(
            query: query,
            l10n: l10n,
            entries: ref.watch(settingsSearchEntriesProvider),
            isShown: shown,
          )
        : const <SettingsSearchResult>[];
    _search.results = results;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (searching)
          SettingsSidebarSearchResults(
            query: query,
            results: results,
            highlighted: _search.highlighted,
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
