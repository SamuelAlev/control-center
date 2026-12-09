import 'package:cc_connect_core/cc_connect_core.dart' show ConnectOAuthLane;
import 'package:cc_domain/features/ticketing/domain/entities/ticket_provider.dart';
import 'package:control_center/features/auth/providers/oauth_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/features/ticketing/presentation/widgets/linear_account_card.dart';
import 'package:control_center/features/ticketing/presentation/widgets/linear_account_status_line.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticketing_connection_card.dart';
import 'package:control_center/features/ticketing/providers/ticketing_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `ticketing` puts into settings.
///
/// The vendor is a workspace property (two members must look at the same
/// board), so where this workspace's tickets live, and the automation actor
/// it acts through, open the Tickets group on Workspace → Integrations,
/// after a line naming the reader's own Linear account.
///
/// The credential for that vendor is the signed-in person's own: everyone
/// authenticates as themself against the one vendor the workspace chose. It
/// is stored against the person, so it is managed on You → Connected
/// accounts.
const List<SettingsSectionContribution> ticketingSettingsSections = [
  SettingsSectionContribution(
    id: 'ticketing.account',
    slot: SettingsSlot.userAccounts,
    order: 30,
    builder: _buildLinearAccount,
    visible: watchLinearAccountApplies,
  ),
  SettingsSectionContribution(
    id: 'ticketing.account-status',
    slot: SettingsSlot.workspaceIntegrations,
    order: 30,
    builder: _buildLinearAccountStatus,
    visible: watchLinearAccountStatusApplies,
  ),
  SettingsSectionContribution(
    id: 'ticketing.connection',
    slot: SettingsSlot.workspaceIntegrations,
    order: 31,
    builder: _buildTicketingConnection,
  ),
];

/// What the settings search finds of the ticketing cards: the person's
/// Linear sign-in under You → Profile, and the workspace's provider, every
/// one it lists by name, on Integrations.
const List<SettingsSearchEntry> ticketingSettingsSearchEntries = [
  SettingsSearchEntry(
    pageId: 'you.profile',
    sectionId: 'accounts',
    title: _ticketingLabel,
  ),
  SettingsSearchEntry.named(
    pageId: 'you.profile',
    sectionId: 'accounts',
    name: 'Linear',
  ),
  SettingsSearchEntry(pageId: 'workspace.integrations', title: _ticketingLabel),
  SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _providerLabel,
    detail: _providerLabelDetail,
  ),
  SettingsSearchEntry.named(pageId: 'workspace.integrations', name: 'Linear'),
  SettingsSearchEntry.named(pageId: 'workspace.integrations', name: 'Jira'),
  SettingsSearchEntry.named(pageId: 'workspace.integrations', name: 'ClickUp'),
];

/// The Linear accounts the ticketing cards name: the person's own sign-in
/// under You → Profile, and the workspace's automation account on
/// Integrations while its tickets live in Linear.
const List<SettingsSearchSource> ticketingSettingsSearchSources = [
  SettingsSearchSource(
    pageId: 'you.profile',
    sectionId: 'accounts',
    names: _personalLinearAccount,
  ),
  SettingsSearchSource(
    pageId: 'workspace.integrations',
    names: _automationLinearAccount,
  ),
];

Iterable<String> _personalLinearAccount(Ref ref) =>
    _linearAccount(ref, ConnectOAuthLane.linear);

Iterable<String> _automationLinearAccount(Ref ref) =>
    ref.watch(activeTicketProviderProvider) == TicketProvider.linear
    ? _linearAccount(ref, ConnectOAuthLane.linearApp)
    : const [];

Iterable<String> _linearAccount(Ref ref, ConnectOAuthLane lane) sync* {
  final workspaceId = ref.watch(activeWorkspaceIdProvider);
  if (workspaceId == null) {
    return;
  }
  final account =
      ref.watch(oauthConnectionsProvider(workspaceId)).value?[lane]?.account ??
      '';
  if (account.isNotEmpty) {
    yield account;
  }
}

Widget _buildLinearAccount(BuildContext context) => const LinearAccountCard();

Widget _buildLinearAccountStatus(BuildContext context) =>
    const LinearAccountStatusLine();

Widget _buildTicketingConnection(BuildContext context) =>
    const TicketingConnectionCard();

// Tear-offs, so the search entries stay `const`.
String _ticketingLabel(AppLocalizations l) => l.ticketing;
String _providerLabel(AppLocalizations l) => l.ticketingProvider;

// The sentence each row prints under its label.
String _providerLabelDetail(AppLocalizations l) => l.ticketingProviderHelp;
