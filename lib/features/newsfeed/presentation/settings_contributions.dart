import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_feeds_section.dart';
import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_filter_list_section.dart';
import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_reader_preferences_section.dart';
import 'package:control_center/features/newsfeed/presentation/settings/newsfeed_trusted_sites_section.dart';
import 'package:control_center/features/newsfeed/providers/newsfeed_providers.dart';
import 'package:control_center/features/newsfeed/providers/site_allowlist_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `newsfeed` puts into settings: the cards under the Newsfeed heading
/// of You → General. The newsfeed is per person, so it follows them, not the
/// server: how articles open, content blocking with its filter lists and
/// trusted sites, and the feed registry.
const List<SettingsSectionContribution> newsfeedSettingsSections = [
  SettingsSectionContribution(
    id: 'newsfeed.reader',
    slot: SettingsSlot.userNewsfeed,
    order: 10,
    builder: _buildReader,
  ),
  SettingsSectionContribution(
    id: 'newsfeed.filter_lists',
    slot: SettingsSlot.userNewsfeed,
    order: 20,
    builder: _buildFilterLists,
  ),
  SettingsSectionContribution(
    id: 'newsfeed.trusted_sites',
    slot: SettingsSlot.userNewsfeed,
    order: 30,
    builder: _buildTrustedSites,
  ),
  SettingsSectionContribution(
    id: 'newsfeed.feeds',
    slot: SettingsSlot.userNewsfeed,
    order: 40,
    builder: _buildFeeds,
  ),
];

/// What the settings search finds of the newsfeed cards on You → General.
/// The feeds the reader adds are RSS or Atom, so those names find them too.
const List<SettingsSearchEntry> newsfeedSettingsSearchEntries = [
  SettingsSearchEntry(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    title: _readerLabel,
  ),
  SettingsSearchEntry(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    title: _openInAppLabel,
    detail: _openInAppLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    title: _blockAdsLabel,
    detail: _blockAdsLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    title: _filterListsLabel,
  ),
  SettingsSearchEntry(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    title: _trustedSitesLabel,
  ),
  SettingsSearchEntry(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    title: _addTrustedSiteLabel,
  ),
  SettingsSearchEntry(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    title: _addFeedLabel,
  ),
  SettingsSearchEntry(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    title: _refreshAllLabel,
  ),
  SettingsSearchEntry(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    title: _feedUrlLabel,
  ),
  SettingsSearchEntry(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    title: _userAgentLabel,
    detail: _userAgentLabelDetail,
  ),
  SettingsSearchEntry.named(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    name: 'RSS',
  ),
  SettingsSearchEntry.named(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    name: 'Atom',
  ),
];

/// The reader's feeds and trusted sites, by the name and domain each row
/// shows. The filter lists are a count of rules, with nothing to name.
const List<SettingsSearchSource> newsfeedSettingsSearchSources = [
  SettingsSearchSource(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    names: _feedNames,
  ),
  SettingsSearchSource(
    pageId: 'you.general',
    sectionId: 'newsfeed',
    names: _trustedSites,
  ),
];

Iterable<String> _feedNames(Ref ref) sync* {
  final feeds = ref.watch(feedsProvider).value ?? const [];
  for (final feed in feeds) {
    yield feed.name;
  }
}

Iterable<String> _trustedSites(Ref ref) =>
    ref.watch(siteAllowlistProvider).value ?? const <String>{};

Widget _buildReader(BuildContext context) =>
    const NewsfeedReaderPreferencesSection();

Widget _buildFilterLists(BuildContext context) =>
    const NewsfeedFilterListSection();

Widget _buildTrustedSites(BuildContext context) =>
    const NewsfeedTrustedSitesSection();

Widget _buildFeeds(BuildContext context) => const NewsfeedFeedsSection();

// Tear-offs, so the search entries stay `const`.
String _readerLabel(AppLocalizations l) => l.readerPreferences;
String _openInAppLabel(AppLocalizations l) => l.openArticlesInApp;
String _blockAdsLabel(AppLocalizations l) => l.blockAdsTrackers;
String _filterListsLabel(AppLocalizations l) => l.filterLists;
String _trustedSitesLabel(AppLocalizations l) => l.trustedSitesSectionTitle;
String _addTrustedSiteLabel(AppLocalizations l) => l.addTrustedSite;
String _addFeedLabel(AppLocalizations l) => l.addFeed;
String _refreshAllLabel(AppLocalizations l) => l.refreshAll;
String _feedUrlLabel(AppLocalizations l) => l.feedUrlLabel;
String _userAgentLabel(AppLocalizations l) => l.userAgent;

// The sentence each row prints under its label.
String _openInAppLabelDetail(AppLocalizations l) =>
    l.openArticlesInAppDescription;
String _blockAdsLabelDetail(AppLocalizations l) =>
    l.blockAdsTrackersDescription;
String _userAgentLabelDetail(AppLocalizations l) => l.userAgentDescription;
