import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/remote_control/presentation/settings/remote_control_settings_view.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `remote_control` puts into settings: the pairing + devices page.
const List<SettingsBody> remoteControlSettingsBodies = [
  SettingsBody(navItemId: 'you.devices', builder: _buildDevices),
];

/// What the settings search finds on the devices page.
const List<SettingsSearchEntry> remoteControlSettingsSearchEntries = [
  SettingsSearchEntry(
    pageId: 'you.devices',
    title: _remoteControlLabel,
    detail: _remoteControlLabelDetail,
  ),
  SettingsSearchEntry(pageId: 'you.devices', title: _pairLabel),
  SettingsSearchEntry(pageId: 'you.devices', title: _pairingKeyLabel),
  SettingsSearchEntry(pageId: 'you.devices', title: _revokeLabel),
];

/// The reader's paired devices, by the label the list shows (its id when it
/// has none).
const List<SettingsSearchSource> remoteControlSettingsSearchSources = [
  SettingsSearchSource(pageId: 'you.devices', names: _deviceNames),
];

Iterable<String> _deviceNames(Ref ref) sync* {
  final devices = ref.watch(ownDevicesProvider).value ?? const [];
  for (final device in devices) {
    final label = device['label'] as String? ?? '';
    yield label.isEmpty ? device['device_id'] as String? ?? '' : label;
  }
}

Widget _buildDevices(BuildContext context) => const RemoteControlSettingsView();

// Tear-offs, so the search entries stay `const`.
String _remoteControlLabel(AppLocalizations l) => l.remoteControlAndDevices;
String _pairLabel(AppLocalizations l) => l.pairNewClient;
String _pairingKeyLabel(AppLocalizations l) => l.serverRemotePairingKey;
String _revokeLabel(AppLocalizations l) => l.revokeDeviceTitle;

// The sentence each row prints under its label.
String _remoteControlLabelDetail(AppLocalizations l) =>
    l.remoteControlAndDevicesSettingsDescription;
