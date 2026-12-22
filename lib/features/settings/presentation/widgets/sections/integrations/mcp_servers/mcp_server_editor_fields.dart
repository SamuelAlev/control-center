import 'package:cc_domain/features/mcp/domain/entities/mcp_server_definition.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// The MCP server editor's transport picker: a command, HTTP or SSE. The
/// command is left out where the person may not add one ([allowStdio]).
class McpServerTransportPicker extends StatelessWidget {
  /// Creates the picker.
  const McpServerTransportPicker({
    super.key,
    required this.value,
    required this.onChanged,
    this.allowStdio = true,
  });

  /// The transport picked.
  final McpServerTransport value;

  /// Fired with a new pick; null disables the picker.
  final ValueChanged<McpServerTransport>? onChanged;

  /// Whether a server that runs a command is offered.
  final bool allowStdio;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          l10n.mcpServerTransportLabel,
          style: CcTypography.caption.copyWith(color: t.textSecondary),
        ),
        const SizedBox(height: AppSpacing.xs),
        CcSegmentedToggle<McpServerTransport>(
          semanticLabel: l10n.mcpServerTransportLabel,
          value: value,
          onChanged: onChanged,
          segments: [
            if (allowStdio)
              CcSegment(
                value: McpServerTransport.stdio,
                label: l10n.mcpServerTransportStdio,
              ),
            CcSegment(
              value: McpServerTransport.http,
              label: l10n.mcpServerTransportHttp,
            ),
            CcSegment(
              value: McpServerTransport.sse,
              label: l10n.mcpServerTransportSse,
            ),
          ],
        ),
      ],
    );
  }
}

/// The fields of a server that runs a command: the executable and its
/// arguments, one per line.
class McpServerCommandFields extends StatelessWidget {
  /// Creates the fields.
  const McpServerCommandFields({
    super.key,
    required this.command,
    required this.args,
    required this.enabled,
    this.commandError,
  });

  /// The executable.
  final TextEditingController command;

  /// The arguments, one per line.
  final TextEditingController args;

  /// Whether the fields accept input.
  final bool enabled;

  /// What is wrong with the command, if anything.
  final String? commandError;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        CcTextField(
          controller: command,
          label: l10n.mcpServerCommandLabel,
          hintText: 'npx',
          errorText: commandError,
          enabled: enabled,
        ),
        const SizedBox(height: AppSpacing.md),
        CcTextArea(
          controller: args,
          label: l10n.mcpServerArgsLabel,
          hintText: '-y\n@modelcontextprotocol/server-github',
          helperText: l10n.mcpServerArgsHelper,
          minLines: 2,
          maxLines: 6,
          enabled: enabled,
        ),
      ],
    );
  }
}

/// Whether the server is dialled at all, with what turning it off means.
class McpServerEnabledField extends StatelessWidget {
  /// Creates the field.
  const McpServerEnabledField({
    super.key,
    required this.value,
    required this.onChanged,
  });

  /// Whether it is on.
  final bool value;

  /// Fired with the new value; null disables the switch.
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                l10n.enabled,
                style: CcTypography.bodySm.copyWith(
                  color: t.textPrimary,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                l10n.mcpServerEnabledDescription,
                style: CcTypography.caption.copyWith(color: t.textTertiary),
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        CcSwitch(
          value: value,
          semanticLabel: l10n.enabled,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
