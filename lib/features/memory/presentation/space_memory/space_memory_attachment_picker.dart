import 'dart:async';

import 'package:cc_domain/features/documents/domain/services/document_service.dart'
    show DocumentListFilter;
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/features/memory/presentation/space_memory/space_memory_picker_rows.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_visuals.dart'
    show ticketStatusLabel;
import 'package:control_center/features/ticketing/providers/ticketing_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// A ticket or document picked to attach.
typedef SpaceMemoryPick = ({SpaceMemoryAttachmentKind kind, String id});

/// Opens the picker of the workspace's tickets and documents the person can
/// read, and returns the one they picked. Rows already in [attached] are
/// marked and cannot be picked again.
Future<SpaceMemoryPick?> showSpaceMemoryAttachmentPicker(
  BuildContext context, {
  required String workspaceId,
  required Set<SpaceMemoryPick> attached,
}) => showCcDialog<SpaceMemoryPick>(
  context: context,
  presentation: CcDialogPresentation.immediate,
  builder: (context) =>
      SpaceMemoryAttachmentPicker(workspaceId: workspaceId, attached: attached),
);

/// The picker [showSpaceMemoryAttachmentPicker] opens: one search over two
/// sections, the workspace's tickets and its documents.
class SpaceMemoryAttachmentPicker extends ConsumerStatefulWidget {
  /// Creates a [SpaceMemoryAttachmentPicker].
  const SpaceMemoryAttachmentPicker({
    super.key,
    required this.workspaceId,
    required this.attached,
  });

  /// Workspace whose tickets and documents are listed.
  final String workspaceId;

  /// What the memory holds already.
  final Set<SpaceMemoryPick> attached;

  @override
  ConsumerState<SpaceMemoryAttachmentPicker> createState() =>
      _SpaceMemoryAttachmentPickerState();
}

class _SpaceMemoryAttachmentPickerState
    extends ConsumerState<SpaceMemoryAttachmentPicker> {
  /// Rows shown per section; the search narrows the rest.
  static const int _shown = 30;

  String _query = '';

  /// The query the document list was asked for: every distinct one is a
  /// server watch, so it follows typing only once typing pauses.
  String _documentQuery = '';
  Timer? _settle;

  @override
  void dispose() {
    _settle?.cancel();
    super.dispose();
  }

  void _onQuery(String value) {
    setState(() => _query = value.trim());
    _settle?.cancel();
    _settle = Timer(const Duration(milliseconds: 250), () {
      if (mounted) {
        setState(() => _documentQuery = _query);
      }
    });
  }

  void _pick(SpaceMemoryAttachmentKind kind, String id) =>
      Navigator.of(context).pop((kind: kind, id: id));

  List<Ticket> _tickets() {
    final all = ref.watch(workspaceTicketsProvider(widget.workspaceId)).value;
    final needle = _query.toLowerCase();
    final matches = [
      for (final ticket in all ?? const <Ticket>[])
        if (needle.isEmpty ||
            ticket.title.toLowerCase().contains(needle) ||
            ticket.displayKey.toLowerCase().contains(needle))
          ticket,
    ]..sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
    return matches.take(_shown).toList();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final ticketsLoading = ref
        .watch(workspaceTicketsProvider(widget.workspaceId))
        .isLoading;
    final documents = ref.watch(
      documentsListProvider((
        workspaceId: widget.workspaceId,
        filter: DocumentListFilter.recent,
        search: _documentQuery,
      )),
    );
    final tickets = _tickets();
    final docs = (documents.value ?? const []).take(_shown).toList();
    return CcDialog(
      title: l10n.spaceMemoryPickerTitle,
      maxWidth: 520,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CcTextField(
            autofocus: true,
            hintText: l10n.spaceMemoryPickerSearch,
            prefix: const Icon(AppIcons.search, size: 14),
            onChanged: _onQuery,
          ),
          const SizedBox(height: AppSpacing.sm),
          ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 380),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SpaceMemoryPickerSection(
                    title: l10n.spaceMemoryPickerTickets,
                    loading: ticketsLoading,
                    rows: [
                      for (final ticket in tickets)
                        SpaceMemoryPickerRow(
                          icon: AppIcons.ticket,
                          title: ticket.title,
                          detail:
                              '${ticket.displayKey} · '
                              '${ticketStatusLabel(l10n, ticket.status)}',
                          attached: widget.attached.contains((
                            kind: SpaceMemoryAttachmentKind.ticket,
                            id: ticket.id,
                          )),
                          onPick: () => _pick(
                            SpaceMemoryAttachmentKind.ticket,
                            ticket.id,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  SpaceMemoryPickerSection(
                    title: l10n.spaceMemoryPickerDocuments,
                    loading: documents.isLoading,
                    rows: [
                      for (final summary in docs)
                        SpaceMemoryPickerRow(
                          icon: summary.document.kind == DocumentKind.canvas
                              ? AppIcons.workflow
                              : AppIcons.fileText,
                          title: summary.document.title,
                          detail: summary.excerpt.isEmpty
                              ? null
                              : summary.excerpt,
                          attached: widget.attached.contains((
                            kind: SpaceMemoryAttachmentKind.document,
                            id: summary.document.id,
                          )),
                          onPick: () => _pick(
                            SpaceMemoryAttachmentKind.document,
                            summary.document.id,
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      actions: [
        CcButton(
          onPressed: () => Navigator.of(context).pop(),
          variant: CcButtonVariant.secondary,
          child: Text(l10n.cancel),
        ),
      ],
    );
  }
}
