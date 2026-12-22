import 'package:cc_remote/app_icons.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/run_settings_providers.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The line under the sheet's models while some lanes' lists could not be
/// read (`failed_lanes`) and the others listed models: the sheet shows what
/// was read (for Claude Code, a failed check leaves its four family names),
/// so the person is told which lanes are incomplete, with **Retry** to read
/// them again now. Nothing is blocked: a model on such a lane can still be
/// picked, and the run decides.
///
/// Opening the sheet on an incomplete answer reads the list again by itself
/// ([refreshIncompletePhoneRunModels]).
class RunModelLanesNote extends ConsumerStatefulWidget {
  const RunModelLanesNote({super.key, required this.workspaceId});

  final String workspaceId;

  @override
  ConsumerState<RunModelLanesNote> createState() => _RunModelLanesNoteState();
}

class _RunModelLanesNoteState extends ConsumerState<RunModelLanesNote> {
  @override
  void initState() {
    super.initState();
    // After the first frame: the list may not be touched while it builds.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) refreshIncompletePhoneRunModels(ref, widget.workspaceId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final listing = ref.watch(phoneRunModelListingProvider(widget.workspaceId));
    final last = listing.value;
    if (listing.hasError ||
        last == null ||
        last.failedLanes.isEmpty ||
        last.models.isEmpty) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
      child: Row(
        children: [
          Icon(AppIcons.triangleAlert, size: 14, color: t.textSecondary),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              l10n.runSettingsLanesUnread(last.failedLanes.values.join(', ')),
              style: CcTypography.caption.copyWith(color: t.textSecondary),
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          CcButton(
            // A full touch target, as every phone action.
            size: CcButtonSize.lg,
            variant: CcButtonVariant.ghost,
            loading: listing.isLoading,
            onPressed: () => refreshPhoneRunModels(ref),
            child: Text(l10n.retry),
          ),
        ],
      ),
    );
  }
}
