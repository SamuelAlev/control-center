import 'package:cc_domain/cc_domain.dart'
    show RunSettingsMissingException, TicketAiStartRefusedException;
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/ticketing/providers/ticketing_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// Opens the conversation [conversationId] of [ticket]'s space.
void openTicketConversation(
  BuildContext context,
  Ticket ticket,
  String conversationId,
) {
  final spaceId = ticket.spaceId;
  if (spaceId == null) {
    return;
  }
  context.go(
    spaceRoute(
      ticket.workspaceId,
      spaceId,
      tab: conversationTabKey(conversationId),
    ),
  );
}

/// "Start with AI" on [ticket] (`tickets.startWithAi`): starts a
/// conversation in the ticket's space that works the ticket with the
/// workspace's default model, then opens it.
///
/// A ticket already started opens its conversation instead; a workspace
/// without a default model offers the Models settings page; any other
/// refusal is toasted in its localized words.
Future<void> startTicketWithAi(
  BuildContext context,
  WidgetRef ref,
  Ticket ticket,
) async {
  final l10n = AppLocalizations.of(context);
  final toasts = CcToastScope.of(context);
  try {
    final conversationId = await ref.read(ticketAiStarterProvider)(
      workspaceId: ticket.workspaceId,
      ticketId: ticket.id,
    );
    if (context.mounted) {
      openTicketConversation(context, ticket, conversationId);
    }
  } on TicketAiStartRefusedException catch (e) {
    final existing = e.conversationId;
    if (e.code == TicketAiStart.alreadyStartedKind &&
        existing != null &&
        context.mounted) {
      openTicketConversation(context, ticket, existing);
      return;
    }
    toasts.show(failureMessage(l10n, e), variant: CcToastVariant.danger);
  } on RunSettingsMissingException {
    if (context.mounted) {
      await _offerModelsSettings(context, ticket.workspaceId);
    }
  } on Object catch (e) {
    toasts.show(failureMessage(l10n, e), variant: CcToastVariant.danger);
  }
}

Future<void> _offerModelsSettings(
  BuildContext context,
  String workspaceId,
) async {
  final l10n = AppLocalizations.of(context);
  final open = await showCcDialog<bool>(
    context: context,
    builder: (dialogContext) => CcDialog(
      title: l10n.ticketStartNoModelTitle,
      content: Text(l10n.ticketStartNoModelBody),
      actions: [
        CcButton(
          variant: CcButtonVariant.secondary,
          onPressed: () => Navigator.pop(dialogContext, false),
          child: Text(l10n.cancel),
        ),
        CcButton(
          onPressed: () => Navigator.pop(dialogContext, true),
          child: Text(l10n.ticketStartOpenModels),
        ),
      ],
    ),
  );
  if (open == true && context.mounted) {
    context.go(settingsModelsRoute(workspaceId));
  }
}

/// The "Start with AI" control of a ticket: a button while the ticket can be
/// started, a link to its conversation once it has been. A ticket that
/// belongs to no space cannot be started: the button is off and says why.
class TicketStartWithAiButton extends ConsumerStatefulWidget {
  /// Creates a [TicketStartWithAiButton].
  const TicketStartWithAiButton({super.key, required this.ticket});

  /// The ticket.
  final Ticket ticket;

  @override
  ConsumerState<TicketStartWithAiButton> createState() =>
      _TicketStartWithAiButtonState();
}

class _TicketStartWithAiButtonState
    extends ConsumerState<TicketStartWithAiButton> {
  bool _starting = false;

  Future<void> _start() async {
    setState(() => _starting = true);
    try {
      await startTicketWithAi(context, ref, widget.ticket);
    } finally {
      if (mounted) {
        setState(() => _starting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ticket = widget.ticket;
    final conversationId = ticket.conversationId;
    if (conversationId != null) {
      return CcButton(
        key: const ValueKey('ticket-open-conversation'),
        variant: CcButtonVariant.secondary,
        size: CcButtonSize.sm,
        icon: AppIcons.messageSquare,
        onPressed: ticket.spaceId == null
            ? null
            : () => openTicketConversation(context, ticket, conversationId),
        child: Text(l10n.ticketOpenConversation),
      );
    }
    final noSpace = ticket.spaceId == null;
    final button = CcButton(
      key: const ValueKey('ticket-start-with-ai'),
      size: CcButtonSize.sm,
      icon: AppIcons.sparkles,
      loading: _starting,
      onPressed: _starting || ticket.isTerminal || noSpace ? null : _start,
      child: Text(l10n.ticketStartWithAi),
    );
    if (!noSpace) {
      return button;
    }
    return CcTooltip(
      message: l10n.refusalTicketSpaceMissing,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            l10n.ticketStartNeedsSpace,
            style: CcTypography.caption.copyWith(
              color: context.designSystem?.textTertiary,
            ),
          ),
          const SizedBox(width: 8),
          button,
        ],
      ),
    );
  }
}
