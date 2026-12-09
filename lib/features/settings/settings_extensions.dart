/// The seam that lets a FEATURE own its own settings surface.
/// Deliberately contract-only: this file imports `flutter/widgets.dart`, the shared kernel
/// and the l10n table, and nothing from `settings/presentation/`.
library;

import 'package:cc_domain/core/domain/entities/agent.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A named place in the settings UI that features can contribute sections to.
///
/// A slot is a PROMISE about page identity, not about layout: adding one means
/// committing that a page exists and that contributions belong on it. Keep the
/// set small — a slot per page is a registry, a slot per gap is a plugin
/// framework nobody asked for.
enum SettingsSlot {
  /// Settings → You → Profile, under its Connected accounts heading: the
  /// accounts a person connects for themself (code hosting sign-ins and
  /// tokens, their ticketing sign-in, calendar accounts, their chat link and
  /// the ticket drafts it sends them). Every one is stored against the
  /// person, never the workspace; each card says in one line whether it
  /// applies in every workspace on this server or only in the current one.
  /// The page's own cards are the profile; every card under the heading is
  /// contributed.
  ///
  /// Order bands match [workspaceIntegrations], so a provider sits at the
  /// same height on both pages: 20 code hosting, 30 tickets, 40 calendar,
  /// 50 chat.
  userAccounts,

  /// Settings → You → General, under its Newsfeed heading: the reader's feeds
  /// and how articles open. Every card is the `newsfeed` feature's.
  userNewsfeed,

  /// Settings → You → General, under its Links heading: where links from
  /// outside Control Center open. Every card is the `repos` feature's.
  userLinks,

  /// Settings → Workspace → Integrations: what this workspace decides about
  /// every provider it talks to (its Connect choice, its side of code
  /// hosting, tickets, calendar, chat and GIFs), grouped by provider through
  /// each contribution's `order`. The page has no built-in cards; everything
  /// on it is contributed. A group whose personal half is on
  /// [userAccounts] opens with one line naming the reader's own account
  /// there, linking to it.
  ///
  /// Order bands, one per provider group, so a provider's cards stay
  /// adjacent whichever feature owns them: 10 sign-in apps, 20 code hosting,
  /// 30 tickets, 40 calendar, 50 chat, 60 GIFs.
  workspaceIntegrations,

  /// Settings → Server → Single sign-on, after the SSO card: how this server
  /// signs people in to providers (Connect, then its own provider apps).
  /// Server-owner only, like the page.
  serverSignIn,
}

/// One feature's section card on a [SettingsSlot] page.
@immutable
class SettingsSectionContribution {
  /// Creates a [SettingsSectionContribution].
  const SettingsSectionContribution({
    required this.id,
    required this.slot,
    required this.builder,
    this.order = 0,
    this.visible,
  });

  /// Stable `<feature>.<section>` identifier. Tests address contributions by
  /// it, so it must not change when the widget behind it is renamed.
  final String id;

  /// Which page this card appears on.
  final SettingsSlot slot;

  /// Sort key within the slot, ascending. Ties keep registration order, so a
  /// feature that does not care can leave this at 0.
  final int order;

  /// Builds the card.
  final WidgetBuilder builder;

  /// Whether the card has anything to show right now. Null means always.
  ///
  /// The page stacks its cards with a gap between each pair, so a card that
  /// builds to nothing still leaves its gap behind, doubling the space between
  /// its neighbours. A card that is only sometimes relevant (a vendor the
  /// workspace does not use, an admin-only form, a line that waits for its
  /// first answer) declares that here and the page leaves it out, gap and
  /// all. Deciding it needs a [WidgetRef] because the answer usually depends
  /// on async server state (the reader's role, which providers are connected)
  /// rather than on anything the page knows — which is also why it is a
  /// predicate here and not a filter in `di/settings_registry.dart`, where the
  /// contribution list is `const`.
  ///
  /// Taking `WidgetRef` keeps this contract-only: riverpod is the app's state
  /// vocabulary, not settings UI, so declaring a card still pulls in no
  /// screen.
  final bool Function(WidgetRef ref)? visible;
}

/// A whole settings destination's body, owned by the feature behind it.
///
/// Some settings destinations are not a stack of generic cards — the agent
/// registry is a master/detail surface with its own toolbar. Those belong to
/// their feature outright; settings keeps only the route and the nav entry.
@immutable
class SettingsBody {
  /// Creates a [SettingsBody].
  const SettingsBody({required this.navItemId, required this.builder});

  /// The `SettingsNavItem.id` this body fills (e.g. `workspace.agents`).
  ///
  /// `settings_registry_test.dart` asserts every contributed id exists in
  /// `kSettingsNav`, so a typo is a failing test rather than a blank page.
  final String navItemId;

  /// Builds the destination's content, beside the settings sidebar.
  final WidgetBuilder builder;
}

/// How far along a [SettingsLabsEntry] is.
enum SettingsLabsStage {
  /// May change shape or break; here for early feedback.
  alpha,

  /// Works end to end; still being tested before it becomes the default.
  beta,
}

/// One feature a person can try before it is finished, listed on Settings →
/// You → Labs.
///
/// Labs is the only place an unfinished feature gets a switch, so someone
/// deciding whether to try one finds them all together and nothing
/// half-finished hides on an ordinary page. A feature leaves this list when it
/// ships (the switch goes away with it) or is dropped.
@immutable
class SettingsLabsEntry {
  /// Creates a [SettingsLabsEntry].
  const SettingsLabsEntry({
    required this.id,
    required this.stage,
    required this.title,
    required this.description,
    required this.watch,
    required this.set,
  });

  /// Stable `<feature>.<name>` identifier.
  final String id;

  /// How far along the feature is.
  final SettingsLabsStage stage;

  /// Localized name of the feature.
  final String Function(AppLocalizations) title;

  /// Localized sentence or two: what turning it on gives, and what happens
  /// to work already started with it while it is off.
  final String Function(AppLocalizations) description;

  /// Reads whether the feature is on.
  final bool Function(WidgetRef ref) watch;

  /// Turns the feature on or off.
  final void Function(WidgetRef ref, {required bool enabled}) set;
}

/// One feature's tab in the agent registry's detail pane.
///
/// The pane is per-agent, so the builder receives the [Agent] rather than an
/// id: everything a tab needs (its workspace included) is on the entity, and
/// sourcing the workspace from it is what keeps a tab from reading the route.
@immutable
class AgentSettingsTab {
  /// Creates an [AgentSettingsTab].
  const AgentSettingsTab({
    required this.id,
    required this.label,
    required this.builder,
    this.order = 0,
    this.visible,
  });

  /// Stable `<feature>.<tab>` identifier.
  final String id;

  /// Localized tab label.
  final String Function(AppLocalizations) label;

  /// Sort key among the tabs, ascending.
  final int order;

  /// Builds the tab body for [Agent].
  final Widget Function(BuildContext context, Agent agent) builder;

  /// Whether this tab applies to [Agent] at all. Null means always.
  ///
  /// A tab whose body can only ever say "nothing here" is chrome that costs a
  /// click to disprove, and the reader cannot tell "not applicable to this
  /// agent" from "applicable and empty". Deciding it needs a [WidgetRef]
  /// because the answer usually depends on async server state (which accounts
  /// exist, which runners are installed) rather than on the entity alone —
  /// which is also why it is a predicate here and not a filter in
  /// `di/settings_registry.dart`, where the contribution list is `const`.
  ///
  /// Taking `WidgetRef` keeps this contract-only: riverpod is the app's state
  /// vocabulary, not settings UI, so declaring a tab still pulls in no screen.
  final bool Function(WidgetRef ref, Agent agent)? visible;
}

/// One feature's alternate whole-pane view in the agent registry.
///
/// Rendered instead of the roster + detail split while its toolbar toggle is
/// active — the org chart and the teams manager are both workspace-wide views
/// of the same fleet, so they replace the pane rather than hiding inside one
/// agent's tabs.
@immutable
class AgentRegistryView {
  /// Creates an [AgentRegistryView].
  const AgentRegistryView({
    required this.id,
    required this.label,
    required this.icon,
    required this.builder,
    this.order = 0,
    this.replacesRoster = false,
  });

  /// Stable `<feature>.<view>` identifier, also the toolbar toggle's state key.
  final String id;

  /// When true the view takes the whole registry body, roster included.
  ///
  /// The two shipped views want different things and the difference is real:
  /// the org chart is a second reading of the SAME roster, so keeping the list
  /// beside it lets you click through to an agent; the teams manager is its own
  /// surface with its own list and would be cramped next to a second one. A
  /// single behaviour would have had to be wrong for one of them.
  final bool replacesRoster;

  /// Localized toolbar-button label.
  final String Function(AppLocalizations) label;

  /// Toolbar-button glyph.
  final IconData icon;

  /// Sort key among the toolbar toggles, ascending.
  final int order;

  /// Builds the pane's content for the given workspace.
  final Widget Function(BuildContext context, String workspaceId) builder;
}

/// Everything the features have contributed to settings.
///
/// Immutable and built once in the composition root. The lookups sort on
/// access rather than at construction because the lists are a handful of
/// entries and a settings page is not a hot path — a sorted-at-build variant
/// would only add a second representation to keep honest.
@immutable
class SettingsRegistry {
  /// Creates a [SettingsRegistry].
  const SettingsRegistry({
    this.sections = const [],
    this.bodies = const [],
    this.agentTabs = const [],
    this.agentRegistryViews = const [],
    this.labs = const [],
    this.searchEntries = const [],
    this.searchSources = const [],
  });

  /// Section cards, across every slot.
  final List<SettingsSectionContribution> sections;

  /// Whole-destination bodies, keyed by nav item id.
  final List<SettingsBody> bodies;

  /// Tabs on the agent registry's detail pane.
  final List<AgentSettingsTab> agentTabs;

  /// Alternate whole-pane views in the agent registry.
  final List<AgentRegistryView> agentRegistryViews;

  /// Unfinished features with a switch on Settings → You → Labs, in display
  /// order.
  final List<SettingsLabsEntry> labs;

  /// What the sidebar search finds on the settings pages, beyond their
  /// names: cards, rows and the proper nouns in their data.
  final List<SettingsSearchEntry> searchEntries;

  /// Names the search finds that only exist in a page's data, read live.
  final List<SettingsSearchSource> searchSources;

  /// The sections contributed to [slot], in display order.
  List<SettingsSectionContribution> sectionsFor(SettingsSlot slot) => [
    for (final s in sections)
      if (s.slot == slot) s,
  ]..sort((a, b) => a.order.compareTo(b.order));

  /// The body contributed for [navItemId], or null when none is.
  SettingsBody? bodyFor(String navItemId) {
    for (final body in bodies) {
      if (body.navItemId == navItemId) {
        return body;
      }
    }
    return null;
  }

  /// The agent-detail tabs, in display order.
  List<AgentSettingsTab> get sortedAgentTabs =>
      [...agentTabs]..sort((a, b) => a.order.compareTo(b.order));

  /// The alternate registry views, in toolbar order.
  List<AgentRegistryView> get sortedAgentRegistryViews =>
      [...agentRegistryViews]..sort((a, b) => a.order.compareTo(b.order));
}

/// Applies [AgentSettingsTab.visible] to a tab list.
extension AgentSettingsTabVisibility on List<AgentSettingsTab> {
  /// The tabs that apply to [agent], in the order they were given.
  ///
  /// A tab that does not apply is DROPPED rather than rendered empty: the
  /// reader cannot tell "not applicable to this agent" from "applicable and
  /// currently empty", and disproving it costs a click either way. Callers
  /// clamp their selected index, so a tab disappearing mid-session is safe.
  List<AgentSettingsTab> visibleFor(WidgetRef ref, Agent agent) => [
    for (final tab in this)
      if (tab.visible?.call(ref, agent) ?? true) tab,
  ];
}
