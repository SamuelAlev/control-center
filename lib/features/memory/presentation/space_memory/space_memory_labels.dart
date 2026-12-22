import 'package:cc_domain/cc_domain.dart' show UserDto;
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/messaging/domain/services/agent_message_label.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_visuals.dart'
    show ticketStatusLabel;
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// Who saved a space memory last, as the panel names them: a person by their
/// display name, an agent by its conversation's title ([conversationTitle],
/// null until it loads), else the label an agent's messages carry
/// ([agentLabel]). Null when nobody saved it or the writer is unknown.
String? spaceMemoryWriterLabel(
  String? principal,
  Map<String, UserDto> usersById, {
  required String? Function(String conversationId) conversationTitle,
}) {
  switch (Principal.tryParse(principal)) {
    case UserPrincipal(:final id):
      return usersById[id]?.displayName ?? id;
    case AgentPrincipal(:final conversationId):
      return conversationTitle(conversationId) ?? agentLabel();
    case _:
      return null;
  }
}

/// The glyph of an attachment: a ticket, a text document or a board.
IconData spaceMemoryAttachmentIcon(SpaceMemoryAttachmentView view) =>
    switch (view.attachment.kind) {
      SpaceMemoryAttachmentKind.ticket => AppIcons.ticket,
      SpaceMemoryAttachmentKind.document =>
        view.state == DocumentKind.canvas.storageName
            ? AppIcons.workflow
            : AppIcons.fileText,
    };

/// The chip text of an attachment: its title with a ticket's status, or why
/// the person cannot open it.
String spaceMemoryAttachmentText(
  AppLocalizations l10n,
  SpaceMemoryAttachmentView view,
) {
  final kind = switch (view.attachment.kind) {
    SpaceMemoryAttachmentKind.ticket => l10n.spaceMemoryKindTicket,
    SpaceMemoryAttachmentKind.document => l10n.spaceMemoryKindDocument,
  };
  return switch (view.availability) {
    SpaceMemoryAttachmentAvailability.missing =>
      l10n.spaceMemoryAttachmentLabel(kind, l10n.spaceMemoryAttachmentMissing),
    SpaceMemoryAttachmentAvailability.notReadable =>
      l10n.spaceMemoryAttachmentLabel(
        kind,
        l10n.spaceMemoryAttachmentNotReadable,
      ),
    SpaceMemoryAttachmentAvailability.readable => switch (_ticketStatus(view)) {
      final status? => l10n.spaceMemoryAttachmentLabel(
        view.title!,
        ticketStatusLabel(l10n, status),
      ),
      null => view.title!,
    },
  };
}

TicketStatus? _ticketStatus(SpaceMemoryAttachmentView view) {
  if (view.attachment.kind != SpaceMemoryAttachmentKind.ticket) {
    return null;
  }
  try {
    return TicketStatus.fromStorage(view.state);
  } on ArgumentError {
    return null;
  }
}
