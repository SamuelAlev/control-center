import 'package:cc_domain/core/domain/entities/agent_run_log.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/dispatch/domain/value_objects/run_end_reason.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/entities/space.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/agent_run_row.dart';
import 'package:control_center/features/observability/presentation/widgets/runs/run_labels.dart';
import 'package:control_center/features/observability/providers/runs_page_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// The Runs list: filters (space, conversation or its children, role,
/// model, status, how it ended) that live in the URL, then the matching runs newest first, fetched
/// from the server a page at a time, with runs that start or change while
/// the list is open shown live.
class RunsList extends ConsumerWidget {
  /// Creates the list for [filter].
  const RunsList({super.key, required this.filter});

  /// What the list shows.
  final RunsFilter filter;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final runs = ref.watch(runsListProvider(filter));
    final spaces =
        ref.watch(workspaceSpacesProvider(filter.workspaceId)).value ??
        const <Space>[];
    final spaceNames = {for (final s in spaces) s.id: s.name};
    void go(Map<String, Object?> change) =>
        context.go(runsLocationOf(filter.copyWith(change)));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Filters(filter: filter, spaces: spaces, onChange: go),
        const SizedBox(height: AppSpacing.md),
        Expanded(
          child: runs.when(
            loading: () => const Center(child: CcSpinner()),
            error: (e, _) => Center(
              child: Text(
                failureMessage(l10n, e),
                style: CcTypography.bodySm.copyWith(color: t.danger),
              ),
            ),
            data: (pages) {
              final shown = pages.runs;
              if (shown.isEmpty && pages.done) {
                return CcEmptyState(
                  icon: AppIcons.scrollText,
                  message: l10n.runsEmpty,
                  description: l10n.runsEmptyDescription,
                );
              }
              return ListView.builder(
                itemCount: shown.length + 1,
                itemBuilder: (context, i) {
                  if (i == shown.length) {
                    return _Footer(
                      pages: pages,
                      onMore: () => ref
                          .read(runsPagesProvider(filter).notifier)
                          .loadMore(),
                    );
                  }
                  final run = shown[i];
                  return AgentRunRow(
                    log: run,
                    workspaceId: filter.workspaceId,
                    where: filter.conversationId != null
                        ? null
                        : spaceNames[run.spaceId],
                    onOpen: () =>
                        context.go(runRoute(filter.workspaceId, run.id)),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}

/// The end of the list: the next page's button, its progress or its
/// failure, or a note that no older run matches.
class _Footer extends StatelessWidget {
  const _Footer({required this.pages, required this.onMore});

  final RunsPages pages;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final error = pages.moreError;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Column(
        spacing: AppSpacing.xs,
        children: [
          if (error != null)
            Text(
              l10n.runsLoadOlderFailed(failureMessage(l10n, error)),
              textAlign: TextAlign.center,
              style: CcTypography.caption.copyWith(color: t.danger),
            ),
          if (pages.done)
            Text(
              l10n.runsAllLoaded,
              style: CcTypography.caption.copyWith(color: t.textTertiary),
            )
          else
            CcButton(
              key: const ValueKey('runs-load-older'),
              variant: CcButtonVariant.secondary,
              size: CcButtonSize.sm,
              loading: pages.loadingMore,
              onPressed: pages.loadingMore ? null : onMore,
              child: Text(error == null ? l10n.runsLoadOlder : l10n.retry),
            ),
        ],
      ),
    );
  }
}

class _Filters extends ConsumerWidget {
  const _Filters({
    required this.filter,
    required this.spaces,
    required this.onChange,
  });

  final RunsFilter filter;
  final List<Space> spaces;
  final void Function(Map<String, Object?> change) onChange;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final values = ref.watch(runsFilterValuesProvider(filter));
    final conversations = filter.spaceId == null
        ? const <Conversation>[]
        : ref.watch(spaceConversationsProvider(filter.spaceId!)).value ??
              const <Conversation>[];
    final conversationValue = switch (filter.childOf) {
      final parent? => '$_childOfPrefix$parent',
      null => filter.conversationId,
    };
    final conversationOptions = _conversationOptions(l10n, conversations);
    // `''` is "all": a select always holds a value.
    Widget select(
      String label,
      String? value,
      List<(String, String)> options,
      void Function(String? v) onPick,
    ) => SizedBox(
      width: 180,
      child: CcSelect<String>(
        label: label,
        semanticLabel: label,
        value: value ?? '',
        options: [
          CcSelectOption(value: '', label: l10n.runsFilterAll),
          for (final (v, text) in options)
            CcSelectOption(value: v, label: text),
        ],
        onChanged: (v) => onPick(v.isEmpty ? null : v),
      ),
    );
    final any =
        filter.spaceId != null ||
        filter.conversationId != null ||
        filter.childOf != null ||
        filter.role != null ||
        filter.model != null ||
        filter.status != null ||
        filter.endReason != null;
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: [
        select(l10n.runsFilterSpace, filter.spaceId, [
          for (final s in spaces) (s.id, s.name),
        ], (v) => onChange({
          'spaceId': v,
          'conversationId': null,
          'childOf': null,
        })),
        if (filter.spaceId != null ||
            filter.conversationId != null ||
            filter.childOf != null)
          select(
            l10n.runsFilterConversation,
            conversationValue,
            [
              ...conversationOptions,
              // A conversation named by the URL that the list does not hold
              // (another space's, or archived) still shows as chosen.
              if (conversationValue case final v?
                  when !conversationOptions.any((o) => o.$1 == v))
                (v, v),
            ],
            (v) => onChange({
              'conversationId': v != null && !v.startsWith(_childOfPrefix)
                  ? v
                  : null,
              'childOf': v != null && v.startsWith(_childOfPrefix)
                  ? v.substring(_childOfPrefix.length)
                  : null,
            }),
          ),
        select(l10n.runsFilterRole, filter.role?.wire, [
          (RunRole.agent.wire, l10n.agent),
          (RunRole.checker.wire, l10n.checkerLabel),
        ], (v) => onChange({'role': RunRole.tryParse(v)})),
        select(l10n.runsFilterModel, filter.model, [
          for (final m in values.models) (m, m),
        ], (v) => onChange({'model': v})),
        select(
          l10n.runsFilterStatus,
          filter.status?.name,
          [for (final s in RunStatus.values) (s.name, runStatusLabel(l10n, s))],
          (v) => onChange({
            'status': RunStatus.values.where((s) => s.name == v).firstOrNull,
          }),
        ),
        select(
          l10n.runsFilterEndReason,
          filter.endReason?.wire,
          [
            for (final r in RunEndReason.values)
              (r.wire, runEndReasonLabel(l10n, r)),
          ],
          (v) => onChange({
            'endReason': RunEndReason.values
                .where((r) => r.wire == v)
                .firstOrNull,
          }),
        ),
        if (any)
          CcButton(
            variant: CcButtonVariant.ghost,
            size: CcButtonSize.sm,
            onPressed: () => context.go(runsRoute(filter.workspaceId)),
            child: Text(l10n.runsFilterClear),
          ),
      ],
    );
  }
}

/// The conversation filter's value for "the runs of this conversation's
/// children" (`child_of`), beside a plain conversation id.
const String _childOfPrefix = 'child_of:';

/// The conversation filter's options: every conversation of the space as a
/// tree (a child labelled `<parent> › <child>`), and after each that has
/// children, "Children of <title>".
List<(String, String)> _conversationOptions(
  AppLocalizations l10n,
  List<Conversation> conversations,
) {
  final titles = {for (final c in conversations) c.id: c.title};
  return [
    for (final (:c, :depth) in nestConversations(conversations)) ...[
      (
        c.id,
        depth == 0
            ? c.title
            : '${titles[c.parentConversationId] ?? ''} › ${c.title}',
      ),
      if (conversations.any((o) => o.parentConversationId == c.id))
        ('$_childOfPrefix${c.id}', l10n.runsFilterChildrenOf(c.title)),
    ],
  ];
}
