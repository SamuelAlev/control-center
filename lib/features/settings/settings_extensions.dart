/// The seam that lets a FEATURE own its own settings surface.
/// Deliberately contract-only: this file imports `flutter/widgets.dart`, the shared kernel
/// and the l10n table, and nothing from `settings/presentation/`.
library;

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

  /// Settings → You → Newsfeed: the reader's feeds and how articles open.
  /// Every card is the `newsfeed` feature's.
  userNewsfeed,

  /// Settings → You → Desktop app, after the page's own cards: where links
  /// from outside Control Center open. Every card is the `repos` feature's.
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
/// Some settings destinations are not a stack of generic cards — a
/// master/detail surface with its own toolbar. Those belong to their feature
/// outright; settings keeps only the route and the nav entry.
@immutable
class SettingsBody {
  /// Creates a [SettingsBody].
  const SettingsBody({required this.navItemId, required this.builder});

  /// The `SettingsNavItem.id` this body fills (e.g. `workspace.models`).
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
    this.labs = const [],
    this.searchEntries = const [],
    this.searchSources = const [],
  });

  /// Section cards, across every slot.
  final List<SettingsSectionContribution> sections;

  /// Whole-destination bodies, keyed by nav item id.
  final List<SettingsBody> bodies;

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
}
