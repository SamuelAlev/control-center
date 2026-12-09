import 'package:control_center/features/repos/presentation/settings/repo_link_remembered_section.dart';
import 'package:control_center/features/repos/presentation/settings/repos_settings_view.dart';
import 'package:control_center/features/repos/providers/repo_link_workspace_choices.dart';
import 'package:control_center/features/repos/providers/repo_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `repos` puts into settings as a page: the repository registry.
const List<SettingsBody> reposSettingsBodies = [
  SettingsBody(navItemId: 'workspace.repositories', builder: _buildRepos),
];

/// What `repos` puts onto You → General, under Links: the remembered
/// workspaces that a repository's external links open in.
const List<SettingsSectionContribution> reposSettingsSections = [
  SettingsSectionContribution(
    id: 'repos.link_choices',
    slot: SettingsSlot.userLinks,
    builder: _buildLinks,
  ),
];

/// What the settings search finds on the repositories page, and of the
/// links card on You → General.
const List<SettingsSearchEntry> reposSettingsSearchEntries = [
  SettingsSearchEntry(
    pageId: 'workspace.repositories',
    title: _addRepositoryLabel,
  ),
  SettingsSearchEntry(
    pageId: 'workspace.repositories',
    title: _githubLinkLabel,
  ),
  SettingsSearchEntry(
    pageId: 'you.general',
    sectionId: 'links',
    title: _rememberedLabel,
    detail: _rememberedLabelDetail,
  ),
];

/// The active workspace's repositories by the name the list shows, and the
/// repositories whose links the reader has a remembered workspace for.
const List<SettingsSearchSource> reposSettingsSearchSources = [
  SettingsSearchSource(pageId: 'workspace.repositories', names: _repoNames),
  SettingsSearchSource(
    pageId: 'you.general',
    sectionId: 'links',
    names: _rememberedRepoNames,
  ),
];

Iterable<String> _repoNames(Ref ref) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) {
    return;
  }
  final repos =
      ref.watch(reposForWorkspaceProvider(workspaceId)).value ?? const [];
  for (final repo in repos) {
    yield repo.name;
  }
}

Iterable<String> _rememberedRepoNames(Ref ref) =>
    ref.watch(repoLinkWorkspaceChoicesProvider).byRepo.keys;

Widget _buildRepos(BuildContext context) => const ReposSettingsView();

Widget _buildLinks(BuildContext context) => const RepoLinkRememberedSection();

// Tear-offs, so the search entries stay `const`.
String _addRepositoryLabel(AppLocalizations l) => l.addRepository;
String _githubLinkLabel(AppLocalizations l) => l.githubLink;
String _rememberedLabel(AppLocalizations l) => l.repoLinkRememberedTitle;

// The sentence each row prints under its label.
String _rememberedLabelDetail(AppLocalizations l) => l.repoLinkRememberedHint;
