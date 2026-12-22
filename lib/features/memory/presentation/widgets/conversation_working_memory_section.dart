import 'package:cc_domain/core/domain/entities/agent_working_memory.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/memory/providers/memory_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/collapsible_sidebar_section.dart';
import 'package:control_center/shared/widgets/source_control/scm_view.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

/// A conversation's working memory in the IDE General sidebar: the notes its
/// runs keep between turns, readable and editable by the people in it.
class ConversationWorkingMemorySection extends ConsumerStatefulWidget {
  /// Creates a [ConversationWorkingMemorySection].
  const ConversationWorkingMemorySection({
    super.key,
    required this.workspaceId,
    required this.conversationId,
  });

  /// Workspace the conversation belongs to.
  final String workspaceId;

  /// Conversation whose working memory is shown.
  final String conversationId;

  @override
  ConsumerState<ConversationWorkingMemorySection> createState() =>
      _ConversationWorkingMemorySectionState();
}

class _ConversationWorkingMemorySectionState
    extends ConsumerState<ConversationWorkingMemorySection> {
  final _controller = TextEditingController();
  bool _editing = false;
  bool _saving = false;

  @override
  void didUpdateWidget(ConversationWorkingMemorySection old) {
    super.didUpdateWidget(old);
    // Another conversation's notes are not this draft's.
    if (old.conversationId != widget.conversationId) {
      _editing = false;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final memory = ref.watch(
      conversationWorkingMemoryProvider((
        workspaceId: widget.workspaceId,
        conversationId: widget.conversationId,
      )),
    );
    final content = memory.asData?.value?.content ?? '';
    return CollapsibleSidebarSection(
      icon: AppIcons.notebook,
      label: l10n.workingMemory,
      trailing: _editing
          ? null
          : ScmIconAction(
              action: (
                icon: AppIcons.pencil,
                tooltip: l10n.edit,
                onPressed: memory.isLoading ? null : () => _edit(content),
              ),
            ),
      child: _editing
          ? _editor(l10n)
          : switch (memory) {
              AsyncValue(:final error?) => SidebarEmptyRow(
                message: failureMessage(l10n, error),
              ),
              _ when content.trim().isEmpty => SidebarEmptyRow(
                message: l10n.noWorkingMemory,
              ),
              _ => _viewer(context, content),
            },
    );
  }

  void _edit(String content) => setState(() {
    _controller.text = content;
    _editing = true;
  });

  Widget _viewer(BuildContext context, String content) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    return Padding(
      padding: const EdgeInsetsDirectional.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      child: SelectableRegion(
        selectionControls: emptyTextSelectionControls,
        child: Text(
          content,
          style: CcTypography.body.copyWith(
            color: t.textSecondary,
            height: 1.5,
          ),
        ),
      ),
    );
  }

  Widget _editor(AppLocalizations l10n) => Padding(
    padding: const EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.sm),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        CcTextArea(
          controller: _controller,
          hintText: l10n.conversationWorkingMemoryHint,
          minLines: 4,
          maxLines: 12,
          autofocus: true,
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            CcButton(
              onPressed: _saving
                  ? null
                  : () => setState(() => _editing = false),
              variant: CcButtonVariant.secondary,
              size: CcButtonSize.sm,
              child: Text(l10n.cancel),
            ),
            const SizedBox(width: AppSpacing.sm),
            CcButton(
              onPressed: _saving ? null : _save,
              size: CcButtonSize.sm,
              child: Text(l10n.save),
            ),
          ],
        ),
      ],
    ),
  );

  Future<void> _save() async {
    final l10n = AppLocalizations.of(context);
    final toasts = CcToastScope.maybeOf(context);
    setState(() => _saving = true);
    try {
      final repo = ref.read(agentWorkingMemoryRepositoryProvider);
      final existing = await repo.getByConversation(
        widget.workspaceId,
        widget.conversationId,
      );
      await repo.upsert(
        AgentWorkingMemory(
          id: existing?.id ?? const Uuid().v4(),
          workspaceId: widget.workspaceId,
          conversationId: widget.conversationId,
          content: _controller.text,
          updatedAt: DateTime.now(),
        ),
      );
      if (mounted) {
        setState(() => _editing = false);
      }
    } on Object catch (e) {
      toasts?.show(failureMessage(l10n, e), variant: CcToastVariant.danger);
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }
}
