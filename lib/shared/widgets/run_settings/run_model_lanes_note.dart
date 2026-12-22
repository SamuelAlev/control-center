import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The line under the model list while some lanes' lists could not be read
/// (`failed_lanes`) and the others listed models: the list shows what was
/// read (for Claude Code, a failed probe leaves its four family names), so
/// the person is told which lanes are incomplete, with **Retry** to read
/// them again now. Nothing is blocked: a model on such a lane can still be
/// picked, and the run decides.
///
/// Opening the picker on an incomplete answer reads the list again by
/// itself ([refreshIncompleteRunModels]), so a lane that has recovered
/// since (a CLI signed in, a provider back) shows its models.
class RunModelLanesNote extends ConsumerStatefulWidget {
  /// Creates the note for [workspaceId]'s model list.
  const RunModelLanesNote({super.key, required this.workspaceId});

  /// The workspace whose models are listed.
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
      if (mounted) {
        refreshIncompleteRunModels(ref, widget.workspaceId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final listing = ref.watch(runModelListingProvider(widget.workspaceId));
    final last = listing.value;
    if (listing.hasError ||
        last == null ||
        last.failedLanes.isEmpty ||
        last.models.isEmpty) {
      return const SizedBox.shrink();
    }
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    return Padding(
      padding: const EdgeInsetsDirectional.only(top: AppSpacing.sm),
      child: Row(
        children: [
          Icon(AppIcons.triangleAlert, size: 14, color: t.fgSecondary),
          const SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              l10n.runSettingsLanesUnread(last.failedLanes.values.join(', ')),
              style: CcTypography.caption.copyWith(color: t.textSecondary),
            ),
          ),
          const SizedBox(width: AppSpacing.xs),
          CcButton(
            size: CcButtonSize.sm,
            variant: CcButtonVariant.ghost,
            loading: listing.isLoading,
            onPressed: () => refreshRunModels(ref, widget.workspaceId),
            child: Text(l10n.retry),
          ),
        ],
      ),
    );
  }
}
