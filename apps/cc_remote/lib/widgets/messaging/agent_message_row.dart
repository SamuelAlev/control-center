import 'package:cc_domain/cc_domain.dart' show MessageDto;
import 'package:cc_domain/features/messaging/domain/entities/agent_message.dart';
import 'package:cc_remote/app_icons.dart';
import 'package:cc_remote/conversation_feed.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether [message] is one message of the conversation's agent bus.
bool isAgentMessageRow(MessageDto message) =>
    message.messageType == 'agent_message';

/// One message between a conversation's agent and a child conversation's,
/// as a compact channel line: `from → to` (each conversation by its title,
/// "Agent" when unknown), a marker for a question, answer, progress note or
/// report, then the text. A long report folds to a few lines and opens in
/// place.
///
/// Reads `metadata['from']` and `['to']` (conversation ids) and `['kind']`;
/// the text is the message's content, shown as plain text (it is data,
/// never markdown).
class AgentMessageRow extends ConsumerStatefulWidget {
  const AgentMessageRow({super.key, required this.message});

  final MessageDto message;

  /// Lines a report shows while folded.
  static const int foldedReportLines = 4;

  @override
  ConsumerState<AgentMessageRow> createState() => _AgentMessageRowState();
}

class _AgentMessageRowState extends ConsumerState<AgentMessageRow> {
  bool _expanded = false;

  bool get _long {
    final text = widget.message.content;
    return '\n'.allMatches(text).length >= AgentMessageRow.foldedReportLines ||
        text.length > 320;
  }

  @override
  Widget build(BuildContext context) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final l10n = AppLocalizations.of(context);
    final metadata = widget.message.metadata;
    final meta = metadata is Map ? metadata : const <Object?, Object?>{};
    final from = meta['from'] is String ? meta['from'] as String : '';
    final to = meta['to'] is String ? meta['to'] as String : '';
    final kind = AgentMessageKind.fromWire(meta['kind'] as String?);
    final fromLabel = _title(from, l10n);
    final toLabel = _title(to, l10n);
    final marker = switch (kind) {
      AgentMessageKind.message => null,
      AgentMessageKind.question => (
        l10n.agentMessageKindQuestion,
        CcBadgeVariant.warning,
      ),
      AgentMessageKind.answer => (
        l10n.agentMessageKindAnswer,
        CcBadgeVariant.brand,
      ),
      AgentMessageKind.progress => (
        l10n.agentMessageKindProgress,
        CcBadgeVariant.neutral,
      ),
      AgentMessageKind.report => (
        l10n.agentMessageKindReport,
        CcBadgeVariant.success,
      ),
    };
    final foldable = kind == AgentMessageKind.report && _long;
    final folded = foldable && !_expanded;
    final nameStyle = CcTypography.caption.copyWith(
      fontWeight: FontWeight.w600,
      color: t.textSecondary,
    );
    return Semantics(
      container: true,
      label: [
        l10n.agentMessageRowSemantics(fromLabel, toLabel),
        if (marker != null) marker.$1,
      ].join(', '),
      child: Padding(
        padding: const EdgeInsetsDirectional.only(start: 4, bottom: 10),
        child: DecoratedBox(
          decoration: BoxDecoration(
            border: BorderDirectional(
              start: BorderSide(color: t.borderSecondary),
            ),
          ),
          child: Padding(
            padding: const EdgeInsetsDirectional.only(start: AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                ExcludeSemantics(
                  child: Row(
                    children: [
                      Flexible(
                        child: Text(
                          fromLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: nameStyle,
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
                        child: Text(
                          toLabel,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: nameStyle,
                        ),
                      ),
                      if (marker != null) ...[
                        const SizedBox(width: AppSpacing.sm),
                        CcBadge(label: marker.$1, variant: marker.$2),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  widget.message.content,
                  maxLines: folded ? AgentMessageRow.foldedReportLines : null,
                  overflow: folded ? TextOverflow.fade : null,
                  style: CcTypography.bodySm.copyWith(color: t.textPrimary),
                ),
                if (foldable)
                  CcButton(
                    size: CcButtonSize.lg,
                    variant: CcButtonVariant.ghost,
                    onPressed: () => setState(() => _expanded = !_expanded),
                    child: Text(
                      _expanded
                          ? l10n.agentMessageShowLess
                          : l10n.agentMessageShowMore,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// The title of conversation [id] of this message's space, or "Agent".
  String _title(String id, AppLocalizations l10n) {
    final spaceId = widget.message.spaceId;
    final title = id.isEmpty || spaceId == null || spaceId.isEmpty
        ? null
        : ref.watch(
            remoteConversationTitleProvider((
              spaceId: spaceId,
              conversationId: id,
            )),
          );
    return title ?? l10n.agent;
  }
}
