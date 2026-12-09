import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/field_placeholder.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/integrations/mcp_approval_mode_section.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The MCP approval posture's place on the MCP servers page.
///
/// The posture is the server owner's: they get [McpApprovalModeSection].
/// Everyone else sees the setting exist, disabled, with who can change it,
/// and never its value; a demo has none to change.
class McpApprovalModeSlot extends ConsumerWidget {
  /// Creates an [McpApprovalModeSlot].
  const McpApprovalModeSlot({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final String reason;
    if (ref.watch(isDemoServerProvider)) {
      reason = l10n.demoUnavailableServerAdmin;
    } else if (!ref.watch(canUseHostProvider)) {
      reason = l10n.serverOwnerOnly;
    } else {
      return const McpApprovalModeSection();
    }
    // Reads nothing: the posture is not this reader's to see, so the field
    // stands empty rather than showing a guessed value.
    return SectionCard(
      child: SettingsUnavailable(
        reason: reason,
        placement: SettingsReasonPlacement.below,
        child: SettingsField(
          label: l10n.mcpApprovalMode,
          description: l10n.mcpApprovalModeDescription,
          controlWidth: 220,
          trailingControl: true,
          child: FieldPlaceholder(text: l10n.notAvailable),
        ),
      ),
    );
  }
}
