import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/messaging/presentation/ide/messaging_ide_tabs.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/agent_name_color.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/editor/editor_tab_opener.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/widgets/app_timestamp.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// One message of the agent bus between a conversation and its parent or
/// children, as a compact channel line: `from → to` by conversation title, a
/// marker for a question, answer, progress note or report, and the text. A
/// report (a child's final answer) is folded to a few lines and opens in
/// place. The other end's title opens its conversation in a tab.
///
/// The row reads `metadata['from']`, `['to']` (conversation ids) and
/// `['kind']`; the text is [Message.content]. It is data: shown as plain
/// text, never as markdown.
class AgentMessageRow extends ConsumerStatefulWidget {
  /// Creates the row of [message].
  const AgentMessageRow({super.key, required this.message});

  /// The `agent_message` row.
  final Message message;

  /// Lines a report shows while folded.
  static const int foldedReportLines = 4;

  @override
  ConsumerState<AgentMessageRow> createState() => _AgentMessageRowState();
}

class _AgentMessageRowState extends ConsumerState<AgentMessageRow> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final l10n = AppLocalizations.of(context);
    final meta = widget.message.metadata ?? const <String, dynamic>{};
    final from = meta['from'] as String? ?? '';
    final to = meta['to'] as String? ?? '';
    final kind = AgentMessageKind.fromWire(meta['kind'] as String?);
    final fromLabel = _title(from, l10n);
    final toLabel = _title(to, l10n);
    final marker = _marker(l10n, kind);
    final foldable = kind == AgentMessageKind.report;
    final folded = foldable && !_expanded;
    final caption = CcTypography.caption.copyWith(color: t.textTertiary);
    final nameStyle = CcTypography.caption.copyWith(
      fontWeight: CcTypography.semiboldWeight,
    );

    return Semantics(
      container: true,
      label: [
        l10n.agentMessageRowSemantics(fromLabel, toLabel),
        if (marker != null) marker.label,
      ].join(', '),
      child: Padding(
        padding: const EdgeInsetsDirectional.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.xs,
        ),
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: BorderDirectional(
              start: BorderSide(color: t.borderSecondary, width: 2),
            ),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: _Name(
                        label: fromLabel,
                        color: agentNameColor(fromLabel, t),
                        style: nameStyle,
                        onOpen: _opener(from),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsetsDirectional.symmetric(
                        horizontal: AppSpacing.xs,
                      ),
                      child: Icon(
                        AppIcons.arrowRight,
                        size: 12,
                        color: t.fgQuaternary,
                      ),
                    ),
                    Flexible(
                      child: _Name(
                        label: toLabel,
                        color: agentNameColor(toLabel, t),
                        style: nameStyle,
                        onOpen: _opener(to),
                      ),
                    ),
                    if (marker != null) ...[
                      const SizedBox(width: AppSpacing.sm),
                      ExcludeSemantics(
                        child: CcBadge(
                          label: marker.label,
                          variant: marker.variant,
                          compact: true,
                        ),
                      ),
                    ],
                    const SizedBox(width: AppSpacing.sm),
                    ExcludeSemantics(
                      child: AppTimestamp.relative(
                        widget.message.createdAt,
                        style: caption,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  widget.message.content,
                  maxLines: folded ? AgentMessageRow.foldedReportLines : null,
                  overflow: folded ? TextOverflow.fade : null,
                  style: CcTypography.bodySm.copyWith(color: t.textPrimary),
                ),
                if (foldable && _needsFold(context))
                  Padding(
                    padding: const EdgeInsetsDirectional.only(top: 2),
                    child: CcButton(
                      variant: CcButtonVariant.ghost,
                      size: CcButtonSize.sm,
                      onPressed: () => setState(() => _expanded = !_expanded),
                      child: Text(_expanded ? l10n.showLess : l10n.showMore),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// The title of conversation [id] in this space, "Agent" until it loads
  /// (or for one the space does not hold).
  String _title(String id, AppLocalizations l10n) {
    final title = ref
        .watch(
          spaceConversationProvider((
            spaceId: widget.message.spaceId,
            conversationId: id,
          )),
        )
        ?.title
        .trim();
    return title == null || title.isEmpty ? l10n.agent : title;
  }

  /// Opens conversation [id] in its own tab: the other end of the message,
  /// never the conversation whose feed shows it. Null where no editor layout
  /// can open a tab.
  VoidCallback? _opener(String id) {
    final opener = EditorTabOpenerScope.maybeOf(context);
    final conversation = ref.watch(
      spaceConversationProvider((
        spaceId: widget.message.spaceId,
        conversationId: id,
      )),
    );
    if (opener == null ||
        conversation == null ||
        id == widget.message.conversationId) {
      return null;
    }
    return () => opener.open(
      MessagingIdeTabs.chat(
        conversation.spaceId,
        conversationId: conversation.id,
        title: conversation.title,
      ),
    );
  }

  /// Whether the report is longer than its folded height. Counted in lines
  /// of text, which over-offers the toggle for one very long line; that is
  /// cheaper than a layout pass and never hides text.
  bool _needsFold(BuildContext context) =>
      '\n'.allMatches(widget.message.content).length >=
          AgentMessageRow.foldedReportLines ||
      widget.message.content.length > 320;

  static ({String label, CcBadgeVariant variant})? _marker(
    AppLocalizations l10n,
    AgentMessageKind kind,
  ) => switch (kind) {
    AgentMessageKind.message => null,
    AgentMessageKind.question => (
      label: l10n.agentMessageKindQuestion,
      variant: CcBadgeVariant.warning,
    ),
    AgentMessageKind.answer => (
      label: l10n.agentMessageKindAnswer,
      variant: CcBadgeVariant.brand,
    ),
    AgentMessageKind.progress => (
      label: l10n.agentMessageKindProgress,
      variant: CcBadgeVariant.neutral,
    ),
    AgentMessageKind.report => (
      label: l10n.agentMessageKindReport,
      variant: CcBadgeVariant.success,
    ),
  };
}

/// A conversation's title on a bus row: a link to its tab when [onOpen] is
/// set, else plain text.
class _Name extends StatelessWidget {
  const _Name({
    required this.label,
    required this.color,
    required this.style,
    required this.onOpen,
  });

  final String label;
  final Color color;
  final TextStyle style;
  final VoidCallback? onOpen;

  @override
  Widget build(BuildContext context) {
    final text = Text(
      label,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: style.copyWith(color: color),
    );
    final open = onOpen;
    if (open == null) {
      // The row's own label already says who wrote to whom.
      return ExcludeSemantics(child: text);
    }
    return CcTappable(
      onPressed: open,
      semanticLabel: AppLocalizations.of(
        context,
      ).agentMessageOpenConversation(label),
      builder: (context, states) => DefaultTextStyle.merge(
        style: TextStyle(
          decoration: states.contains(WidgetState.hovered)
              ? TextDecoration.underline
              : TextDecoration.none,
        ),
        child: text,
      ),
    );
  }
}
