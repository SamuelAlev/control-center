import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/sub_agent_state.dart';
import 'package:cc_remote/conversation_feed.dart';
import 'package:cc_remote/conversation_progress_providers.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/operation_scope.dart';
import 'package:cc_remote/providers.dart';
import 'package:cc_remote/run_settings_providers.dart';
import 'package:cc_remote/widgets/conversation_progress/child_wait.dart';
import 'package:cc_remote/widgets/conversation_progress/progress_shared.dart';
import 'package:cc_remote/widgets/plan_goal/confirm_operation.dart';
import 'package:cc_remote/work_kind_text.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// The conversation's child conversations (the ones its agent started), from
/// the space's conversation watch: title, state, model and task. A row opens
/// the child's own conversation screen; a stopped child is dimmed; a member
/// who may write stops a child's live run.
class ProgressRoster extends ConsumerWidget {
  const ProgressRoster({super.key, required this.scope});

  final ProgressScope scope;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final children = ref.watch(progressChildrenProvider(scope));
    if (children.hasError) {
      return progressError(
        l,
        children.error!,
        () => ref.invalidate(remoteConversationsProvider(scope.spaceId)),
      );
    }
    if (children.isLoading) return const CcSpinner(size: 18);
    final list = children.value ?? const <Conversation>[];
    if (list.isEmpty) {
      return Text(
        l.progressNoChildConversations,
        style: CcTypography.bodySm.copyWith(color: t.textSecondary),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final child in list)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: _ChildRow(
              key: ValueKey(child.id),
              scope: scope,
              child: child,
            ),
          ),
      ],
    );
  }
}

class _ChildRow extends ConsumerStatefulWidget {
  const _ChildRow({super.key, required this.scope, required this.child});

  final ProgressScope scope;
  final Conversation child;

  @override
  ConsumerState<_ChildRow> createState() => _ChildRowState();
}

class _ChildRowState extends ConsumerState<_ChildRow> {
  bool _stopping = false;
  bool _closing = false;
  Object? _error;

  String _title(AppLocalizations l) {
    final title = widget.child.title.trim();
    return title.isEmpty ? l.agent : title;
  }

  /// Stops the child's live run ([close] false) or closes the child for
  /// good ([close] true), after the person confirms.
  Future<void> _act({required bool close}) async {
    final l = AppLocalizations.of(context);
    final scope = widget.scope;
    final confirmed = await confirmOperation(
      context,
      title: close
          ? l.progressCloseChildTitle(_title(l))
          : l.progressStopChildTitle(_title(l)),
      description: close ? l.progressCloseChildBody : l.progressStopChildBody,
      action: close ? l.progressCloseChild : l.progressStopSubAgent,
      destructive: true,
    );
    final client = ref.read(rpcClientProvider).value;
    if (!confirmed ||
        !mounted ||
        client == null ||
        ref.read(activeWorkspaceIdProvider).value != scope.workspaceId) {
      return;
    }
    setState(() {
      if (close) {
        _closing = true;
      } else {
        _stopping = true;
      }
      _error = null;
    });
    final actions = RpcChildConversationActions(client);
    try {
      if (close) {
        await actions.close(
          workspaceId: scope.workspaceId,
          conversationId: widget.child.id,
        );
      } else {
        await actions.stopRun(
          workspaceId: scope.workspaceId,
          conversationId: widget.child.id,
        );
      }
    } catch (e) {
      if (mounted) setState(() => _error = e);
    } finally {
      if (mounted) {
        setState(() {
          _stopping = false;
          _closing = false;
        });
      }
    }
  }

  void _open() => context.push(
    remoteSpaceLocation(
      workspaceId: widget.scope.workspaceId,
      spaceId: widget.child.spaceId,
      conversationId: widget.child.id,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = context.designSystem ?? DesignSystemTokens.light();
    final child = widget.child;
    final state = child.subAgentState ?? SubAgentState.idle;
    final options = ref
        .watch(phoneRunModelsProvider(widget.scope.workspaceId))
        .value;
    final writable = ref.watch(workspaceRoleProvider).value?.canWrite ?? false;
    final caption = CcTypography.caption.copyWith(color: t.textSecondary);
    final badge = childStateBadge(
      l,
      state,
      ref.watch(
        phoneChildWaitProvider((
          workspaceId: widget.scope.workspaceId,
          conversationId: child.id,
        )),
      ),
    );
    final settings = child.runSettings;
    final facts = [
      ?badge.reason,
      if (settings != null) runSettingsLabel(settings, options),
      if (child.readOnly) l.progressSubAgentReadOnly,
    ];
    final task = child.task?.trim() ?? '';
    final error = _error;
    final failure = error == null ? null : workFailure(l, error);
    final title = _title(l);
    final running = state == SubAgentState.running;
    final busy = _stopping || _closing;
    return Opacity(
      opacity: state == SubAgentState.stopped ? 0.6 : 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: t.bgPrimary,
          border: Border.all(color: t.borderSoft),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CcTappable(
              onPressed: _open,
              semanticLabel: l.progressOpenChild(title),
              builder: (context, _) => Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(12, 12, 12, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: CcTypography.bodySm.copyWith(
                              fontWeight: FontWeight.w600,
                              color: t.textPrimary,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        CcBadge(label: badge.label, variant: badge.variant),
                      ],
                    ),
                    if (facts.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(facts.join(' · '), style: caption),
                    ],
                    if (task.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Text(
                        task,
                        maxLines: 4,
                        overflow: TextOverflow.ellipsis,
                        style: CcTypography.bodySm.copyWith(
                          color: t.textPrimary,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(12, 0, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (failure != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      failure.code == null
                          ? failure.text
                          : '${failure.text} ${failure.code}',
                      style: CcTypography.bodySm.copyWith(
                        color: t.textErrorPrimary,
                      ),
                    ),
                  ],
                  // Stop ends the live run; Close ends the child for good.
                  if (writable && state != SubAgentState.stopped)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          if (running)
                            CcButton(
                              size: CcButtonSize.lg,
                              variant: CcButtonVariant.secondary,
                              loading: _stopping,
                              onPressed: busy ? null : () => _act(close: false),
                              child: Text(l.progressStopSubAgent),
                            ),
                          CcButton(
                            size: CcButtonSize.lg,
                            variant: CcButtonVariant.secondary,
                            loading: _closing,
                            onPressed: busy ? null : () => _act(close: true),
                            child: Text(l.progressCloseChild),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
