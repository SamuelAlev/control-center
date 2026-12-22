import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/mcp/providers/workspace_mcp_servers_provider.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_copy_field.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_disclosure.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// What the editor holds for a server reached at a URL: the URL, and the
/// OAuth client registered with its provider in advance, if any.
class McpRemoteEdits {
  /// Creates the edits over what is stored.
  McpRemoteEdits({String? url, String? oauthClientId})
    : url = TextEditingController(text: url),
      oauthClientId = TextEditingController(text: oauthClientId),
      _storedClientId = oauthClientId ?? '';

  /// The endpoint.
  final TextEditingController url;

  /// The client id; empty for none.
  final TextEditingController oauthClientId;

  /// A new client secret; empty keeps what is stored.
  final TextEditingController oauthClientSecret = TextEditingController();

  final String _storedClientId;

  /// Whether the client id is still the stored one, so its stored secret
  /// carries over.
  bool get keepsStoredClient =>
      _storedClientId.isNotEmpty &&
      oauthClientId.text.trim() == _storedClientId;

  /// Releases the controllers.
  void dispose() {
    url.dispose();
    oauthClientId.dispose();
    oauthClientSecret.dispose();
  }
}

/// The fields of a server reached at a URL: the URL, then, under "Advanced",
/// the OAuth client for a server that signs in no client it does not already
/// know, with the redirect URL that client has to allow.
///
/// Advanced starts open when the server has a client id, and opens for an
/// error in it: a closed section never hides a value that is set or wrong.
class McpServerRemoteFields extends ConsumerStatefulWidget {
  /// Creates the fields over [edits].
  const McpServerRemoteFields({
    super.key,
    required this.workspaceId,
    required this.edits,
    required this.hasStoredSecret,
    required this.enabled,
    this.urlError,
    this.oauthClientError,
  });

  /// The workspace the server is configured in.
  final String workspaceId;

  /// What is being typed.
  final McpRemoteEdits edits;

  /// Whether the server holds a secret for its stored client id.
  final bool hasStoredSecret;

  /// Whether the fields accept input.
  final bool enabled;

  /// What is wrong with the URL, if anything.
  final String? urlError;

  /// What is wrong with the OAuth client, if anything.
  final String? oauthClientError;

  @override
  ConsumerState<McpServerRemoteFields> createState() =>
      _McpServerRemoteFieldsState();
}

class _McpServerRemoteFieldsState extends ConsumerState<McpServerRemoteFields> {
  late bool _advanced = widget.edits.oauthClientId.text.trim().isNotEmpty;

  @override
  Widget build(BuildContext context) {
    final edits = widget.edits;
    final enabled = widget.enabled;
    final oauthClientError = widget.oauthClientError;
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final caption = CcTypography.caption.copyWith(color: t.textTertiary);
    final redirect =
        ref.watch(mcpOauthRedirectUriProvider(widget.workspaceId)).value ?? '';
    final oauthClient = _oauthClient(
      l10n,
      t,
      caption,
      redirect,
      edits: edits,
      enabled: enabled,
      oauthClientError: oauthClientError,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        CcTextField(
          controller: edits.url,
          label: l10n.mcpServerUrlLabel,
          hintText: 'https://mcp.example.com/mcp',
          keyboardType: TextInputType.url,
          errorText: widget.urlError,
          enabled: enabled,
        ),
        const SizedBox(height: AppSpacing.md),
        SettingsDisclosure(
          title: l10n.advanced,
          summary: l10n.mcpServerOauthClientTitle,
          expanded: _advanced || oauthClientError != null,
          onExpandedChanged: (open) => setState(() => _advanced = open),
          childPadding: const EdgeInsetsDirectional.only(top: AppSpacing.md),
          child: oauthClient,
        ),
      ],
    );
  }

  Widget _oauthClient(
    AppLocalizations l10n,
    DesignSystemTokens t,
    TextStyle caption,
    String redirect, {
    required McpRemoteEdits edits,
    required bool enabled,
    required String? oauthClientError,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(l10n.mcpServerOauthClientDescription, style: caption),
        const SizedBox(height: AppSpacing.sm),
        CcTextField(
          controller: edits.oauthClientId,
          label: l10n.providerClientId,
          errorText: oauthClientError,
          enabled: enabled,
        ),
        const SizedBox(height: AppSpacing.md),
        // The stored note follows the client id as it is typed: a different
        // id keeps no secret.
        ListenableBuilder(
          listenable: edits.oauthClientId,
          builder: (context, _) => CcTextField(
            controller: edits.oauthClientSecret,
            label: l10n.providerClientSecret,
            obscureText: true,
            helperText: widget.hasStoredSecret && edits.keepsStoredClient
                ? l10n.mcpServerOauthClientSecretStored
                : null,
            enabled: enabled,
          ),
        ),
        if (redirect.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.md),
          Text(
            l10n.ssoRedirectUriLabel,
            style: CcTypography.caption.copyWith(color: t.textSecondary),
          ),
          const SizedBox(height: AppSpacing.xs),
          SettingsCopyField(value: redirect),
          const SizedBox(height: AppSpacing.xs),
          Text(l10n.ssoRedirectUriDescription, style: caption),
        ],
      ],
    );
  }
}
