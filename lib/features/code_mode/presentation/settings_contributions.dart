import 'package:control_center/features/code_mode/presentation/settings/code_mode_settings_view.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// What `code_mode` puts into settings: the workspace's code mode page (its
/// status on this server, the mode, and the limits a script runs under).
const List<SettingsBody> codeModeSettingsBodies = [
  SettingsBody(navItemId: 'workspace.code_mode', builder: _buildCodeMode),
];

/// What the settings search finds on the code mode page.
const List<SettingsSearchEntry> codeModeSettingsSearchEntries = [
  SettingsSearchEntry(pageId: 'workspace.code_mode', title: _runnerLabel),
  SettingsSearchEntry(
    pageId: 'workspace.code_mode',
    title: _viewExecutionsLabel,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.code_mode',
    title: _limitsLabel,
    detail: _limitsLabelDetail,
  ),
  SettingsSearchEntry(pageId: 'workspace.code_mode', title: _adjustLimitsLabel),
];

Widget _buildCodeMode(BuildContext context) => const CodeModeSettingsView();

// Tear-offs, so the search entries stay `const`.
String _runnerLabel(AppLocalizations l) => l.codeModeFactRunner;
String _viewExecutionsLabel(AppLocalizations l) => l.codeModeViewExecutions;
String _limitsLabel(AppLocalizations l) => l.codeModeLimitsLabel;
String _adjustLimitsLabel(AppLocalizations l) => l.codeModeLimitsDisclosure;

// The sentence each row prints under its label.
String _limitsLabelDetail(AppLocalizations l) => l.codeModeLimitsSubtitle;
