import 'package:cc_domain/features/mcp/domain/entities/mcp_server_definition.dart';
import 'package:cc_domain/features/mcp/domain/ports/workspace_mcp_server_control.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_server_draft.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_servers/mcp_secret_names_editor.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_servers/mcp_server_editor_fields.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_servers/mcp_server_editor_note.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_servers/mcp_server_form.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_servers/mcp_server_remote_fields.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_servers/mcp_server_words.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Opens the MCP server editor to add a server (no [existing]) or change
/// [existing]. [onSave] sends the draft and throws when the server refuses
/// it; the editor then shows why. Resolves true once saved.
Future<bool> showMcpServerEditor(
  BuildContext context, {
  required String workspaceId,
  required McpServerScope scope,
  required Future<void> Function(McpServerDraft draft) onSave,
  McpServerDefinition? existing,
}) async =>
    await showCcDialog<bool>(
      context: context,
      builder: (_) => McpServerEditorDialog(
        workspaceId: workspaceId,
        scope: scope,
        existing: existing,
        onSave: onSave,
      ),
    ) ??
    false;

/// One editor for workspace and personal MCP servers: name, transport, the
/// command or URL (with its OAuth client, when it needs one registered in
/// advance), write-only environment variables or headers, and whether it is
/// dialled. Checked with the server's own rules before anything is sent.
///
/// A personal server that runs a command is the server owner's alone to add,
/// so nobody else is offered that transport.
class McpServerEditorDialog extends ConsumerStatefulWidget {
  /// Creates the editor.
  const McpServerEditorDialog({
    super.key,
    required this.workspaceId,
    required this.scope,
    required this.onSave,
    this.existing,
  });

  /// The workspace it is configured in.
  final String workspaceId;

  /// Whose server it is.
  final McpServerScope scope;

  /// The server being changed, or null to add one.
  final McpServerDefinition? existing;

  /// Sends the draft.
  final Future<void> Function(McpServerDraft draft) onSave;

  @override
  ConsumerState<McpServerEditorDialog> createState() =>
      _McpServerEditorDialogState();
}

class _McpServerEditorDialogState extends ConsumerState<McpServerEditorDialog> {
  McpServerDefinition? get _existing => widget.existing;
  late final _name = TextEditingController(text: _existing?.name);
  late final _command = TextEditingController(text: _existing?.command);
  late final _args = TextEditingController(
    text: formatMcpServerArgs(_existing?.args ?? const []),
  );
  late final _remote = McpRemoteEdits(
    url: _existing?.url,
    oauthClientId: _existing?.oauthClientId,
  );
  late final _env = McpSecretEdits(_existing?.envNames ?? const []);
  late final _headers = McpSecretEdits(_existing?.headerNames ?? const []);
  late McpServerTransport _transport =
      _existing?.transport ??
      (_mayAddStdio(ref.read(canUseHostProvider))
          ? McpServerTransport.stdio
          : McpServerTransport.http);
  late bool _enabled = _existing?.enabled ?? true;
  McpServerFormErrors _errors = const McpServerFormErrors();
  McpServerRefusalField? _refusedField;
  String? _refusal;
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_name, _command, _args]) {
      c.dispose();
    }
    _remote.dispose();
    _env.dispose();
    _headers.dispose();
    super.dispose();
  }

  McpServerFormInput get _input => McpServerFormInput(
    name: _name.text,
    transport: _transport,
    command: _command.text,
    argsText: _args.text,
    url: _remote.url.text,
    enabled: _enabled,
    env: _env,
    headers: _headers,
    oauthClientId: _remote.oauthClientId.text,
    oauthClientSecret: _remote.oauthClientSecret.text,
  );

  /// Whether [owner] may pick a server that runs a command here.
  bool _mayAddStdio(bool owner) =>
      widget.scope == McpServerScope.workspace || owner;

  bool get _storedCarriesOver =>
      (_existing?.transport ?? _transport) == _transport;

  Future<void> _save() async {
    final errors = validateMcpServerForm(_input);
    setState(() {
      _errors = errors;
      _refusal = null;
      _refusedField = null;
    });
    if (!errors.isEmpty) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    setState(() => _busy = true);
    try {
      await widget.onSave(buildMcpServerDraft(_input, existing: _existing));
      if (mounted) {
        Navigator.of(context).pop(true);
      }
    } on Object catch (e) {
      if (mounted) {
        setState(() {
          _busy = false;
          _refusedField = mcpServerRefusalField(e);
          _refusal = mcpServerRefusalMessage(l10n, e);
        });
      }
    }
  }

  String? _refusedAt(McpServerRefusalField field) =>
      _refusedField == field ? _refusal : null;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final existing = _existing;
    final owner = ref.watch(canUseHostProvider);
    final stdio = _transport == McpServerTransport.stdio;
    final storedNames = stdio ? existing?.envNames : existing?.headerNames;
    final droppingStored =
        !_storedCarriesOver &&
        existing != null &&
        (existing.envNames.isNotEmpty || existing.headerNames.isNotEmpty);
    final generalRefusal = _refusedField == null ? _refusal : null;
    return CcDialog(
      title: existing == null
          ? l10n.mcpServerEditorAddTitle
          : l10n.mcpServerEditorEditTitle(existing.name),
      maxWidth: 560,
      content: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.65,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              CcTextField(
                controller: _name,
                label: l10n.nameLabel,
                hintText: 'github',
                helperText: l10n.mcpServerNameHelper,
                errorText: _errors.name
                    ? l10n.mcpServerNameInvalid
                    : _refusedAt(McpServerRefusalField.name),
                enabled: !_busy,
                autofocus: existing == null,
              ),
              const SizedBox(height: AppSpacing.lg),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: McpServerTransportPicker(
                  value: _transport,
                  // A stored command server keeps its own segment.
                  allowStdio:
                      _mayAddStdio(owner) ||
                      existing?.transport == McpServerTransport.stdio,
                  onChanged: _busy
                      ? null
                      : (value) => setState(() => _transport = value),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              McpServerEditorNote(
                scope: widget.scope,
                transport: _transport,
                owner: owner,
              ),
              const SizedBox(height: AppSpacing.lg),
              if (stdio)
                McpServerCommandFields(
                  command: _command,
                  args: _args,
                  commandError: _errors.command
                      ? l10n.mcpServerCommandRequired
                      : _refusedAt(McpServerRefusalField.command),
                  enabled: !_busy,
                )
              else
                McpServerRemoteFields(
                  workspaceId: widget.workspaceId,
                  edits: _remote,
                  hasStoredSecret: existing?.hasOauthClientSecret ?? false,
                  urlError: _errors.url
                      ? l10n.mcpServerUrlInvalid
                      : _refusedAt(McpServerRefusalField.url),
                  oauthClientError: _errors.oauthClient
                      ? l10n.mcpServerOauthClientInvalid
                      : _refusedAt(McpServerRefusalField.oauthClient),
                  enabled: !_busy,
                ),
              const SizedBox(height: AppSpacing.lg),
              if (droppingStored) ...[
                McpServerNoteLine(text: l10n.mcpServerTransportDropsValues),
                const SizedBox(height: AppSpacing.sm),
              ],
              McpSecretNamesEditor(
                key: ValueKey(stdio),
                edits: stdio ? _env : _headers,
                title: stdio
                    ? l10n.mcpServerEnvLabel
                    : l10n.mcpServerHeadersLabel,
                addLabel: stdio
                    ? l10n.mcpServerEnvAdd
                    : l10n.mcpServerHeaderAdd,
                keyHint: stdio ? 'API_TOKEN' : 'Authorization',
                example: stdio ? null : l10n.mcpServerHeadersExample,
                showStored:
                    _storedCarriesOver && (storedNames?.isNotEmpty ?? false),
                enabled: !_busy,
                errorText: _secretError(l10n, stdio: stdio),
              ),
              const SizedBox(height: AppSpacing.lg),
              McpServerEnabledField(
                value: _enabled,
                onChanged: _busy
                    ? null
                    : (value) => setState(() => _enabled = value),
              ),
              if (generalRefusal != null) ...[
                const SizedBox(height: AppSpacing.md),
                CcAlert(variant: CcAlertVariant.danger, title: generalRefusal),
              ],
            ],
          ),
        ),
      ),
      actions: [
        CcButton(
          variant: CcButtonVariant.ghost,
          onPressed: _busy ? null : () => Navigator.of(context).pop(false),
          child: Text(l10n.cancel),
        ),
        CcButton(
          variant: CcButtonVariant.primary,
          loading: _busy,
          onPressed: _busy ? null : _save,
          child: Text(l10n.save),
        ),
      ],
    );
  }

  String? _secretError(AppLocalizations l10n, {required bool stdio}) {
    final bad = stdio ? _errors.envName : _errors.headerName;
    if (bad != null) {
      return stdio
          ? l10n.mcpServerEnvNameInvalid(bad)
          : l10n.mcpServerHeaderNameInvalid(bad);
    }
    return _refusedAt(
      stdio ? McpServerRefusalField.env : McpServerRefusalField.header,
    );
  }
}
