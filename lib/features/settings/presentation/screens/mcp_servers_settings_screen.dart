import 'package:cc_domain/features/mcp/domain/ports/workspace_mcp_server_control.dart';
import 'package:control_center/features/settings/presentation/screens/settings_page.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_approval_mode_slot.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_section.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_servers/mcp_servers_section.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// Settings → MCP servers: the built-in MCP server, the reader's own MCP
/// servers in the current workspace, the workspace's, and the standing
/// tool-approval posture.
///
/// Every member manages their own servers; the workspace's are the admins'.
/// The approval posture is the server owner's; everyone else sees it
/// disabled, with who can change it (see [McpApprovalModeSlot]).
class McpServersSettingsScreen extends StatelessWidget {
  /// Creates an [McpServersSettingsScreen].
  const McpServersSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SettingsPage(
      title: l10n.mcpServers,
      subtitle: l10n.mcpServersSettingsSubtitle,
      sections: const [
        McpSection(),
        McpServersSection(scope: McpServerScope.personal),
        McpServersSection(scope: McpServerScope.workspace),
        McpApprovalModeSlot(),
      ],
    );
  }
}
