import 'package:cc_domain/features/environments/domain/entities/environment_definition_record.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pull_request.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/core/utils/app_log.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/environments/presentation/widgets/environment_attended_start.dart';
import 'package:control_center/features/environments/presentation/widgets/environment_feedback.dart';
import 'package:control_center/features/environments/presentation/widgets/environment_section.dart';
import 'package:control_center/features/environments/presentation/widgets/environment_start.dart';
import 'package:control_center/features/environments/providers/environment_actions.dart';
import 'package:control_center/features/environments/providers/environment_pr_providers.dart';
import 'package:control_center/features/environments/providers/environment_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/pr_review/providers/pr_space_provider.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _tag = 'PrEnvironment';

/// The environment of a pull request.
///
/// Merely viewing a PR must not provision a worktree, so this looks the space
/// up rather than ensuring it. Without one it offers Start from the workspace's
/// definitions, and Start is what creates the space.
class PrEnvironmentSection extends ConsumerStatefulWidget {
  /// Creates a [PrEnvironmentSection].
  const PrEnvironmentSection({
    super.key,
    required this.workspaceId,
    required this.pr,
    this.onOpenPanel,
  });

  /// The owning workspace.
  final String workspaceId;

  /// The pull request.
  final PullRequest pr;

  /// Opens the PR's Environment tab, when the page has one.
  final VoidCallback? onOpenPanel;

  @override
  ConsumerState<PrEnvironmentSection> createState() =>
      _PrEnvironmentSectionState();
}

/// Starts a pull request's environment: ensures the PR's space, waits for its
/// worktree, then ensures the environment in it. Shared by the PR sidebar and
/// the PR's Environment tab, which both offer Start before a space exists.
mixin PrEnvironmentStarting<T extends ConsumerStatefulWidget>
    on ConsumerState<T> {
  /// Whether a start is in flight.
  bool starting = false;

  /// Starts [definitionId] for [pr] in [workspaceId].
  Future<void> startPrEnvironment(
    BuildContext context, {
    required String workspaceId,
    required PullRequest pr,
    required String definitionId,
    required Map<String, dynamic> options,
  }) async {
    // Everything used after an await is taken now: the person can leave the
    // pull request mid-start, and the start they pressed still goes through.
    final toasts = CcToastScope.maybeOf(context);
    final l10n = AppLocalizations.of(context);
    final owner = ref.read(canUseHostProvider);
    final attendance = AttendedStart.of(context, ref);
    final repository = ref.read(environmentRepositoryProvider);
    final space = ref.read(prSpaceProvider(PrSpaceKey.of(pr)).future);
    final provisioned = ref.read(prSpaceProvisionedProvider);
    setState(() => starting = true);
    try {
      final spaceId = await space;
      final key = (workspaceId: workspaceId, spaceId: spaceId);
      if (!await provisioned(workspaceId, spaceId)) {
        AppLog.w(_tag, 'Start of $definitionId in $spaceId dropped');
        return;
      }
      Future<void> ensure() => repository.ensure(
        key.workspaceId,
        key.spaceId,
        definitionId: definitionId,
        options: options,
        attended: attendance.attended,
      );
      await attendance.follow(
        key,
        // Only a section still on screen shows the start as in flight.
        () => mounted
            ? ref
                  .read(environmentActionsProvider(key).notifier)
                  .run('start', (_) => ensure())
            : ensure(),
      );
    } on Object catch (error, stackTrace) {
      // A refusal nobody can see is logged, not toasted.
      if (mounted) {
        toasts?.show(
          environmentRefusalMessage(l10n, error, owner: owner),
          variant: CcToastVariant.danger,
        );
      } else {
        AppLog.e(_tag, 'Start of $definitionId refused', error, stackTrace);
      }
    } finally {
      if (mounted) {
        setState(() => starting = false);
      }
    }
  }
}

/// The definitions [pr] could start: those anchored on its repo.
List<EnvironmentDefinitionRecord> prStartableDefinitions(
  WidgetRef ref,
  String workspaceId,
  PullRequest pr,
) {
  final repoId = prRepoIdFor(ref, pr);
  final definitions =
      ref.watch(environmentDefinitionsProvider(workspaceId)).value ??
      const <EnvironmentDefinitionRecord>[];
  return [
    for (final record in definitions)
      if (environmentAnchoredOn(record, repoId)) record,
  ];
}

class _PrEnvironmentSectionState extends ConsumerState<PrEnvironmentSection>
    with PrEnvironmentStarting {
  /// Space under the section in the PR rail, so it sits apart from the next
  /// one like the rail's other sections. Only around a rendered section: an
  /// absent environment leaves no gap behind.
  static const _railGap = EdgeInsetsDirectional.only(bottom: AppSpacing.md);

  /// Whether [spaceId] has said both what it runs and what it could start.
  bool _answered(String spaceId) {
    final key = (workspaceId: widget.workspaceId, spaceId: spaceId);
    final eligible = ref.watch(eligibleDefinitionsProvider(key));
    final running = ref.watch(spaceEnvironmentsProvider(key));
    return (eligible.hasValue || eligible.hasError) &&
        (running.hasValue || running.hasError);
  }

  @override
  Widget build(BuildContext context) {
    if (ref.watch(isDemoServerProvider)) {
      return const SizedBox.shrink();
    }
    final spaceId = ref
        .watch(existingPrSpaceIdProvider(PrSpaceKey.of(widget.pr)))
        .value;
    final startable = prStartableDefinitions(
      ref,
      widget.workspaceId,
      widget.pr,
    );
    // A space that has not yet said what it runs or could start is not a
    // space with nothing: the Start the workspace's definitions already
    // offered stays up until it answers, rather than the section vanishing
    // and coming back a moment later.
    if (spaceId != null && (startable.isEmpty || _answered(spaceId))) {
      return Padding(
        padding: _railGap,
        child: EnvironmentSection(
          workspaceId: widget.workspaceId,
          spaceId: spaceId,
          onOpenPanel: widget.onOpenPanel,
        ),
      );
    }
    if (startable.isEmpty) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: _railGap,
      child: EnvironmentSectionShell(
        onOpenPanel: widget.onOpenPanel,
        child: EnvironmentStartPanel(
          workspaceId: widget.workspaceId,
          definitions: startable,
          onStart: (context, definitionId, options) => startPrEnvironment(
            context,
            workspaceId: widget.workspaceId,
            pr: widget.pr,
            definitionId: definitionId,
            options: options,
          ),
          busy: starting,
        ),
      ),
    );
  }
}
