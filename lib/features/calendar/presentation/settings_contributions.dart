import 'package:control_center/features/calendar/presentation/widgets/sections/calendar_section.dart';
import 'package:control_center/features/calendar/providers/google_auth_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `calendar` puts into settings: the Google Calendar card among the
/// connected accounts on You → Profile. Google accounts are the signed-in
/// person's, kept for the current workspace only, not a workspace-wide
/// calendar.
const List<SettingsSectionContribution> calendarSettingsSections = [
  SettingsSectionContribution(
    id: 'calendar.accounts',
    slot: SettingsSlot.userAccounts,
    order: 40,
    builder: _buildCalendar,
  ),
];

/// What the settings search finds of the calendar card under You → Profile.
const List<SettingsSearchEntry> calendarSettingsSearchEntries = [
  SettingsSearchEntry(
    pageId: 'you.profile',
    sectionId: 'accounts',
    title: _googleCalendarLabel,
    detail: _googleCalendarLabelDetail,
  ),
];

/// The Google accounts connected for the active workspace, by the address
/// each row is titled with.
const List<SettingsSearchSource> calendarSettingsSearchSources = [
  SettingsSearchSource(
    pageId: 'you.profile',
    sectionId: 'accounts',
    names: _googleAccounts,
  ),
];

// The provider reads the active workspace itself and lists nothing without
// one.
Iterable<String> _googleAccounts(Ref ref) sync* {
  final accounts = ref.watch(googleAccountsProvider).value ?? const [];
  for (final account in accounts) {
    yield account.accountEmail;
  }
}

Widget _buildCalendar(BuildContext context) => const CalendarSection();

// Tear-offs, so the search entries stay `const`.
String _googleCalendarLabel(AppLocalizations l) => l.calendarSettingsTitle;

// The sentence each row prints under its label.
String _googleCalendarLabelDetail(AppLocalizations l) =>
    l.calendarSettingsDescription;
