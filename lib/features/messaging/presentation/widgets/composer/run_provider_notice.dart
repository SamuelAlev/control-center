import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/presentation/widgets/composer/conversation_run_settings_chip.dart';
import 'package:control_center/features/messaging/providers/run_provider_readiness.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The strip at the top of the composer while the model list says no model
/// can run here ([RunModelsReadiness.none]) or could not be read
/// ([RunModelsReadiness.unknown]).
///
/// With none, no agent can answer: the strip says so and what to do. The
/// server owner, the one person who may connect a provider, gets a link to
/// the providers in Settings; anyone else is told to ask the owner. With an
/// unreadable list nothing is blocked and the strip only offers to read it
/// again. Either way **Check again** reads the list fresh; the composer also
/// reads it again when the app comes back to the foreground
/// ([refreshIncompleteRunModels]), so a provider connected elsewhere (another
/// client, a CLI installed on the server) clears the strip by itself.
class RunProviderNotice extends ConsumerWidget {
  /// Creates the notice for [workspaceId] in [readiness].
  const RunProviderNotice({
    super.key,
    required this.workspaceId,
    required this.readiness,
  });

  /// The workspace whose models are listed and whose Settings the link
  /// opens.
  final String workspaceId;

  /// [RunModelsReadiness.none] or [RunModelsReadiness.unknown].
  final RunModelsReadiness readiness;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ds = context.ds;
    final l10n = AppLocalizations.of(context);
    final unknown = readiness == RunModelsReadiness.unknown;
    final owner = !unknown && ref.watch(isServerOwnerProvider);
    final text = unknown
        ? l10n.composerModelsUnknownNotice
        : owner
        ? l10n.composerProviderNoticeOwner
        : l10n.composerProviderNoticeMember;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              // Centres the glyph on the caption's first line.
              padding: const EdgeInsetsDirectional.only(top: 1),
              child: Icon(
                unknown ? AppIcons.triangleAlert : AppIcons.keyRound,
                size: 14,
                color: ds.fgSecondary,
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    text,
                    style: CcTypography.caption.copyWith(color: ds.fgSecondary),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  // Under the sentence, so a narrow composer wraps them
                  // instead of squeezing it.
                  Wrap(
                    spacing: AppSpacing.xs,
                    runSpacing: AppSpacing.xs,
                    children: [
                      if (owner)
                        CcButton(
                          size: CcButtonSize.sm,
                          variant: CcButtonVariant.secondary,
                          onPressed: () => openProviderSignIn(
                            context: context,
                            ref: ref,
                            workspaceId: workspaceId,
                          ),
                          child: Text(l10n.composerProviderNoticeAction),
                        ),
                      CcButton(
                        size: CcButtonSize.sm,
                        variant: CcButtonVariant.ghost,
                        onPressed: () => refreshRunModels(ref, workspaceId),
                        child: Text(l10n.composerProviderCheckAgain),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: AppSpacing.xs),
        const CcDivider(),
        // The gap to the field is the banner's own (see `Composer.banner`).
        const SizedBox(height: 6),
      ],
    );
  }
}
