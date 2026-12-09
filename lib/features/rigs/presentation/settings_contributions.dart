import 'package:cc_domain/features/rigs/domain/value_objects/rig_egress_settings.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_image_settings.dart';
import 'package:control_center/features/rigs/presentation/settings/rigs_settings_view.dart';
import 'package:control_center/features/rigs/providers/rig_providers.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `rigs` puts into settings: the enclosure capabilities, base images and
/// running-machine page.
const List<SettingsBody> rigsSettingsBodies = [
  SettingsBody(navItemId: 'server.rigs', builder: _buildRigs),
];

/// What the settings search finds on the rigs page.
const List<SettingsSearchEntry> rigsSettingsSearchEntries = [
  SettingsSearchEntry(
    pageId: 'server.rigs',
    title: _baseImagesLabel,
    detail: _baseImagesLabelDetail,
  ),
  SettingsSearchEntry(pageId: 'server.rigs', title: _runningLabel),
  SettingsSearchEntry(
    pageId: 'server.rigs',
    title: _customImagesLabel,
    detail: _customImagesLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.rigs',
    title: _egressLabel,
    detail: _egressLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.rigs',
    title: _clipboardLabel,
    detail: _clipboardLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.rigs',
    title: _pasteLabel,
    detail: _pasteLabelDetail,
  ),
  SettingsSearchEntry(
    pageId: 'server.rigs',
    title: _copyLabel,
    detail: _copyLabelDetail,
  ),
];

/// The names this server reports: its enclosure backends ("iOS Simulator",
/// "QEMU") and what each can show ("browser", "computer"), the base images
/// it lists, and the workspace's own images and browser egress hosts.
const List<SettingsSearchSource> rigsSettingsSearchSources = [
  SettingsSearchSource(pageId: 'server.rigs', names: _backendNames),
  SettingsSearchSource(pageId: 'server.rigs', names: _imageNames),
  SettingsSearchSource(pageId: 'server.rigs', names: _workspaceImageNames),
];

Iterable<String> _backendNames(Ref ref) sync* {
  final backends = ref.watch(rigCapabilitiesProvider).value ?? const [];
  for (final backend in backends) {
    yield backend.label;
    yield* backend.surfaces;
  }
}

Iterable<String> _imageNames(Ref ref) sync* {
  final images = ref.watch(rigImagesProvider).value ?? const [];
  for (final image in images) {
    yield image.id;
  }
}

// Read through the active workspace's settings, so another workspace's
// images never show up here.
Iterable<String> _workspaceImageNames(Ref ref) sync* {
  for (final key in const [
    kRigExecImageSettingKey,
    kRigBrowserImageSettingKey,
  ]) {
    if (ref.watch(workspaceSettingProvider(key)) case final image?) {
      yield image;
    }
  }
  if (ref.watch(workspaceSettingProvider(kRigBrowserEgressHostsSettingKey))
      case final hosts?) {
    yield* parseRigEgressHostsSetting(hosts);
  }
}

Widget _buildRigs(BuildContext context) => const RigsSettingsView();

// Tear-offs, so the search entries stay `const`.
String _baseImagesLabel(AppLocalizations l) => l.rigsImagesTitle;
String _runningLabel(AppLocalizations l) => l.rigsRunningTitle;
String _customImagesLabel(AppLocalizations l) => l.rigsCustomImagesTitle;
String _egressLabel(AppLocalizations l) => l.rigsEgressTitle;
String _clipboardLabel(AppLocalizations l) => l.rigClipboardSettingsTitle;
String _pasteLabel(AppLocalizations l) => l.rigClipboardAlwaysPasteTitle;
String _copyLabel(AppLocalizations l) => l.rigClipboardAlwaysCopyTitle;

// The sentence each row prints under its label.
String _baseImagesLabelDetail(AppLocalizations l) => l.rigsImagesHint;
String _customImagesLabelDetail(AppLocalizations l) => l.rigsCustomImagesHint;
String _egressLabelDetail(AppLocalizations l) => l.rigsEgressHint;
String _clipboardLabelDetail(AppLocalizations l) => l.rigClipboardSettingsHint;
String _pasteLabelDetail(AppLocalizations l) =>
    l.rigClipboardAlwaysPasteDescription;
String _copyLabelDetail(AppLocalizations l) =>
    l.rigClipboardAlwaysCopyDescription;
