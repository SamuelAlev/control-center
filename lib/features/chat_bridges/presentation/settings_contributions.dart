import 'package:cc_domain/features/chat_bridge/domain/value_objects/chat_provider.dart';
import 'package:control_center/features/chat_bridges/presentation/widgets/chat_account_status_line.dart';
import 'package:control_center/features/chat_bridges/presentation/widgets/sections/chat_bridges_section.dart';
import 'package:control_center/features/chat_bridges/presentation/widgets/sections/chat_ticket_drafts_section.dart';
import 'package:control_center/features/chat_bridges/providers/chat_bridge_providers.dart';
import 'package:control_center/features/settings/settings_extensions.dart';
import 'package:control_center/features/settings/settings_search.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What `chat_bridges` puts into settings: the SAME section twice, rendering
/// a different half of itself each time, plus the reader's ticket drafts
/// from chat.
///
/// Connecting the Slack app, running guided setup and customizing the bot is
/// workspace administration, so it is the Chat group on Workspace →
/// Integrations, after a line naming the reader's own linked account.
/// Linking *your* chat account to *your* user is yours, so it is among the
/// connected accounts on You → Profile, followed by your drafts: the bot
/// points people at that one page for both.
const List<SettingsSectionContribution> chatBridgesSettingsSections = [
  SettingsSectionContribution(
    id: 'chat_bridges.my-account-link',
    slot: SettingsSlot.userAccounts,
    order: 50,
    builder: _buildMyAccountLink,
    visible: _myAccountLinkApplies,
  ),
  SettingsSectionContribution(
    id: 'chat_bridges.ticket-drafts',
    slot: SettingsSlot.userAccounts,
    order: 51,
    builder: _buildTicketDrafts,
    visible: watchChatTicketDraftsApplies,
  ),
  SettingsSectionContribution(
    id: 'chat_bridges.account-status',
    slot: SettingsSlot.workspaceIntegrations,
    order: 50,
    builder: _buildAccountStatus,
    visible: watchChatAccountStatusApplies,
  ),
  SettingsSectionContribution(
    id: 'chat_bridges.workspace-setup',
    slot: SettingsSlot.workspaceIntegrations,
    order: 51,
    builder: _buildWorkspaceSetup,
    visible: _workspaceSetupApplies,
  ),
];

/// What the settings search finds of the chat cards: the person's link and
/// ticket drafts under You → Profile, the workspace's bot on Integrations,
/// and every chat product each names.
List<SettingsSearchEntry> get chatBridgesSettingsSearchEntries => [
  const SettingsSearchEntry(
    pageId: 'you.profile',
    sectionId: 'accounts',
    title: _ticketDraftsLabel,
    detail: _ticketDraftsLabelDetail,
  ),
  const SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _customizeBotLabel,
    detail: _customizeBotLabelDetail,
  ),
  const SettingsSearchEntry(
    pageId: 'workspace.integrations',
    title: _linkedAccountsLabel,
  ),
  for (final provider in ChatProvider.values) ...[
    SettingsSearchEntry.named(
      pageId: 'you.profile',
      sectionId: 'accounts',
      name: provider.displayName,
    ),
    SettingsSearchEntry.named(
      pageId: 'workspace.integrations',
      name: provider.displayName,
    ),
  ],
];

/// What the workspace's chat setup names once a chat app is connected: the
/// bot and the chat workspace it is in, and the members linked through it.
const List<SettingsSearchSource> chatBridgesSettingsSearchSources = [
  SettingsSearchSource(pageId: 'workspace.integrations', names: _chatNames),
];

// The links are the active workspace's: the provider reads it and lists
// nothing without one.
Iterable<String> _chatNames(Ref ref) sync* {
  final links = ref.watch(chatUserLinksProvider).value ?? const [];
  final views = ref.watch(chatProvidersProvider).value ?? const [];
  for (final view in views) {
    if (!view.status.isConnected) {
      continue;
    }
    yield* [?view.status.botName, ?view.status.teamName];
    for (final link in links) {
      if (link.provider == view.provider) {
        yield link.userLabel;
      }
    }
  }
}

Widget _buildMyAccountLink(BuildContext context) =>
    const ChatBridgesSection(surface: ChatBridgeSurface.myAccountLink);

Widget _buildTicketDrafts(BuildContext context) =>
    const ChatTicketDraftsSection();

Widget _buildAccountStatus(BuildContext context) =>
    const ChatAccountStatusLine();

Widget _buildWorkspaceSetup(BuildContext context) => const ChatBridgesSection();

// Tear-offs, so the contribution list stays `const`.
bool _myAccountLinkApplies(WidgetRef ref) =>
    watchChatBridgesApplies(ref, ChatBridgeSurface.myAccountLink);

bool _workspaceSetupApplies(WidgetRef ref) =>
    watchChatBridgesApplies(ref, ChatBridgeSurface.workspaceSetup);

String _ticketDraftsLabel(AppLocalizations l) => l.chatTicketDraftsTitle;
String _customizeBotLabel(AppLocalizations l) => l.chatCustomizeBot;
String _linkedAccountsLabel(AppLocalizations l) => l.chatLinkedAccounts;

// The sentence each row prints under its label.
String _ticketDraftsLabelDetail(AppLocalizations l) =>
    l.chatTicketDraftsDescription;
String _customizeBotLabelDetail(AppLocalizations l) =>
    l.chatCustomizeBotDescription;
