import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_level.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_kit.dart';
import 'package:control_center/features/settings/providers/workspace_settings_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/section_card.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// The review fan-out a workspace gets when it never sets one; mirrors the
/// `Workspace` constructor's default.
const int _defaultReviewConcurrency = 3;

/// Settings → Workspace → General: the workspace's own policy fields.
/// The review level is the everyday row; the secret path exclusions and the
/// review fan-out sit under Advanced, whose header badges either one that is
/// not the default (no exclusions, a fan-out of three).
/// Two write lanes, deliberately: the review level rides `workspace_settings`
/// and saves on selection, while the two Advanced fields go through
/// `workspace.upsert` behind the Save button that sits with them.
/// Admin-gated: these are workspace policy, not preferences.
class WorkspacePolicySection extends ConsumerStatefulWidget {
  /// Creates a [WorkspacePolicySection].
  const WorkspacePolicySection({super.key, required this.workspaceId});

  /// The workspace being configured.
  final String workspaceId;

  @override
  ConsumerState<WorkspacePolicySection> createState() =>
      _WorkspacePolicySectionState();
}

class _WorkspacePolicySectionState
    extends ConsumerState<WorkspacePolicySection> {
  final TextEditingController _globs = TextEditingController();
  int? _concurrency;
  String? _seededFor;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    // The Advanced badge follows the exclusions as they are typed.
    _globs.addListener(_onGlobsChanged);
  }

  void _onGlobsChanged() => setState(() {});

  @override
  void dispose() {
    _globs.dispose();
    super.dispose();
  }

  /// Seeds the fields once per workspace, so a live update from another client
  /// does not stomp an edit in progress.
  void _seed(Workspace workspace) {
    if (_seededFor == workspace.id) {
      return;
    }
    _seededFor = workspace.id;
    _globs.text = workspace.secretExcludeGlobs.join('\n');
    _concurrency = workspace.reviewConcurrency;
  }

  List<String> get _parsedGlobs => _globs.text
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();

  Future<void> _save(Workspace workspace) async {
    setState(() => _saving = true);
    try {
      await ref
          .read(workspaceRepositoryProvider)
          .upsert(
            workspace.copyWith(
              secretExcludeGlobs: _parsedGlobs,
              reviewConcurrency: _concurrency ?? workspace.reviewConcurrency,
              updatedAt: DateTime.now(),
            ),
          );
      if (mounted) {
        CcToastScope.of(context).show(
          AppLocalizations.of(context).saved,
          variant: CcToastVariant.success,
        );
      }
    } on Object catch (e) {
      if (mounted) {
        CcToastScope.of(context).show(
          failureMessage(AppLocalizations.of(context), e),
          variant: CcToastVariant.danger,
        );
      }
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _saveReviewLevel(ReviewLevel level) async {
    try {
      await setWorkspaceSetting(ref, kReviewLevelSettingKey, level.wireName);
    } on Object catch (e) {
      if (mounted) {
        CcToastScope.of(context).show(
          failureMessage(AppLocalizations.of(context), e),
          variant: CcToastVariant.danger,
        );
      }
    }
  }

  String _reviewLevelLabel(AppLocalizations l10n, ReviewLevel level) =>
      switch (level) {
        ReviewLevel.light => l10n.reviewLevelLight,
        ReviewLevel.balanced => l10n.reviewLevelBalanced,
        ReviewLevel.thorough => l10n.reviewLevelThorough,
      };

  String _reviewLevelHint(AppLocalizations l10n, ReviewLevel level) =>
      switch (level) {
        ReviewLevel.light => l10n.reviewLevelLightHint,
        ReviewLevel.balanced => l10n.reviewLevelBalancedHint,
        ReviewLevel.thorough => l10n.reviewLevelThoroughHint,
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final workspace = ref.watch(activeWorkspaceProvider);
    final isAdmin =
        ref.watch(myWorkspaceRoleProvider(widget.workspaceId))?.isAdmin ??
        false;
    final reviewLevel = ref.watch(workspaceReviewLevelProvider);

    if (workspace == null) {
      return const SizedBox.shrink();
    }
    _seed(workspace);

    final concurrency = _concurrency ?? workspace.reviewConcurrency;
    final changed =
        (_parsedGlobs.isEmpty ? 0 : 1) +
        (concurrency == _defaultReviewConcurrency ? 0 : 1);

    Widget labelled(String label, String help, Widget control) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: CcTypography.body.copyWith(
            fontWeight: FontWeight.w500,
            color: t.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          help,
          style: CcTypography.caption.copyWith(
            color: t.textTertiary,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 8),
        control,
      ],
    );

    return SectionCard(
      label: l10n.settingsWorkspacePolicyLabel,
      subtitle: Text(l10n.settingsWorkspacePolicyDescription),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          labelled(
            l10n.settingsReviewLevelLabel,
            l10n.settingsReviewLevelHelp,
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Writes immediately rather than waiting for Save: this one
                // rides the `workspace_settings` lane, not the
                // `workspace.upsert` the Advanced fields share, and a single
                // Save button that persisted some of the card's controls and
                // not others would be worse than two honest behaviours.
                CcSegmentedToggle<ReviewLevel>(
                  value: reviewLevel,
                  semanticLabel: l10n.settingsReviewLevelLabel,
                  onChanged: isAdmin ? _saveReviewLevel : null,
                  segments: [
                    for (final level in ReviewLevel.values)
                      CcSegment(
                        value: level,
                        label: _reviewLevelLabel(l10n, level),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  _reviewLevelHint(l10n, reviewLevel),
                  style: CcTypography.caption.copyWith(color: t.textTertiary),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          SettingsAdvanced(
            changed: changed,
            children: [
              labelled(
                l10n.settingsSecretGlobsLabel,
                l10n.settingsSecretGlobsHelp,
                CcTextField(
                  controller: _globs,
                  enabled: isAdmin,
                  maxLines: 5,
                  hintText: '**/secrets/**\n**/*.internal.md',
                ),
              ),
              labelled(
                l10n.settingsReviewConcurrencyLabel,
                l10n.settingsReviewConcurrencyHelp,
                CcSlider(
                  value: concurrency.toDouble(),
                  min: 1,
                  max: 8,
                  divisions: 7,
                  semanticLabel: l10n.settingsReviewConcurrencyLabel,
                  semanticFormatter: (v) => '${v.round()}',
                  onChanged: isAdmin
                      ? (v) => setState(() => _concurrency = v.round())
                      : null,
                ),
              ),
              // Save commits only the two fields above, so it sits with them.
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: CcButton(
                  loading: _saving,
                  onPressed: isAdmin ? () => _save(workspace) : null,
                  child: Text(l10n.saveChanges),
                ),
              ),
            ],
          ),
          if (!isAdmin) ...[
            const SizedBox(height: AppSpacing.sm),
            Text(
              l10n.settingsWorkspaceAdminOnly,
              style: CcTypography.caption.copyWith(color: t.textTertiary),
            ),
          ],
        ],
      ),
    );
  }
}
