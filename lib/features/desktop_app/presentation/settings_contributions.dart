import 'package:control_center/features/desktop_app/presentation/settings/desktop_app_settings_view.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// What `desktop_app` puts into settings: the tray, closing and login page.
const List<SettingsBody> desktopAppSettingsBodies = [
  SettingsBody(navItemId: 'you.desktop', builder: _buildDesktopApp),
];

/// What the settings search finds on the desktop app page.
const List<SettingsSearchEntry> desktopAppSettingsSearchEntries = [
  SettingsSearchEntry(pageId: 'you.desktop', title: _closingLabel),
  SettingsSearchEntry(pageId: 'you.desktop', title: _closeLabel),
  SettingsSearchEntry(pageId: 'you.desktop', title: _startupLabel),
  SettingsSearchEntry(
    pageId: 'you.desktop',
    title: _openAtLoginLabel,
    detail: _openAtLoginLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'you.desktop',
    title: _startHiddenLabel,
    detail: _startHiddenLabelDetail,
  ),
  SettingsSearchEntry(pageId: 'you.desktop', title: _dictationLabel),
  SettingsSearchEntry(
    pageId: 'you.desktop',
    title: _dictationShortcutLabel,
    detail: _dictationShortcutLabelDetail,
  ),
];

Widget _buildDesktopApp(BuildContext context) => const DesktopAppSettingsView();

// Tear-offs, so the search entries stay `const`.
String _closingLabel(AppLocalizations l) => l.desktopSectionClosing;
String _closeLabel(AppLocalizations l) => l.desktopCloseTitle;
String _startupLabel(AppLocalizations l) => l.desktopSectionLogin;
String _openAtLoginLabel(AppLocalizations l) => l.desktopLoginTitle;
String _startHiddenLabel(AppLocalizations l) => l.desktopLoginStartHiddenTitle;

String _dictationLabel(AppLocalizations l) => l.desktopSectionDictation;
String _dictationShortcutLabel(AppLocalizations l) =>
    l.desktopDictationShortcutTitle;

// The sentence each row prints under its label.
String _openAtLoginLabelDetail(AppLocalizations l) => l.desktopLoginSubtitle;
String _startHiddenLabelDetail(AppLocalizations l) =>
    l.desktopLoginStartHiddenSubtitle;
String _dictationShortcutLabelDetail(AppLocalizations l) =>
    l.desktopDictationShortcutSubtitle;
