import 'package:cc_domain/cc_domain.dart' show SpaceMemoryConflictException;
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/memory/domain/repositories/space_memory_client_repository.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/memory/presentation/space_memory/space_memory_attachment_picker.dart';
import 'package:control_center/features/memory/presentation/space_memory/space_memory_attachments.dart';
import 'package:control_center/features/memory/presentation/space_memory/space_memory_conflict_view.dart';
import 'package:control_center/features/memory/presentation/space_memory/space_memory_editor.dart';
import 'package:control_center/features/memory/presentation/space_memory/space_memory_labels.dart';
import 'package:control_center/features/memory/presentation/space_memory/space_memory_reading.dart';
import 'package:control_center/features/memory/providers/space_memory_providers.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

/// A space's memory in one of three states: reading (the text and its
/// attachments), editing a draft, or a draft that met a newer version.
///
/// A save names the revision the draft started from; the server refuses it
/// when someone saved since, and the conflict state shows both texts.
class SpaceMemoryContent extends ConsumerStatefulWidget {
  /// Creates a [SpaceMemoryContent] for [snapshot] of [memoryRef].
  const SpaceMemoryContent({
    super.key,
    required this.memoryRef,
    required this.snapshot,
  });

  /// The space whose memory this is.
  final SpaceMemoryRef memoryRef;

  /// The memory as the server last sent it.
  final SpaceMemorySnapshot snapshot;

  @override
  ConsumerState<SpaceMemoryContent> createState() => _SpaceMemoryContentState();
}

class _SpaceMemoryContentState extends ConsumerState<SpaceMemoryContent> {
  /// The text the open editor started from; null while reading.
  String? _seed;

  /// The revision the draft is based on.
  int _baseRevision = 0;

  /// A draft a newer version refused; null without a conflict.
  String? _conflictDraft;

  /// The revision the refusal named. Until the live memory reaches it, the
  /// saved side is not the version that won, so overwriting waits.
  int _conflictRevision = 0;

  bool _saving = false;

  /// What the server answered the last change with, until the live memory
  /// sends something newer: the panel shows a change at once, not only once
  /// the watch delivers it.
  SpaceMemorySnapshot? _answered;

  SpaceMemorySnapshot get _snapshot => _answered ?? widget.snapshot;

  SpaceMemory get _memory => _snapshot.view.memory;

  @override
  void didUpdateWidget(SpaceMemoryContent oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.snapshot != oldWidget.snapshot) {
      _answered = null;
    }
  }

  void _answer(SpaceMemorySnapshot snapshot) {
    if (mounted) {
      setState(() => _answered = snapshot);
    }
  }

  SpaceMemoryActions get _actions =>
      ref.read(spaceMemoryActionsProvider(widget.memoryRef));

  void _edit(String text, int revision) => setState(() {
    _seed = text;
    _baseRevision = revision;
    _conflictDraft = null;
  });

  Future<void> _save(String draft) async {
    setState(() => _saving = true);
    try {
      final saved = await _actions.save(draft, revision: _baseRevision);
      if (mounted) {
        setState(() {
          _answered = saved;
          _seed = null;
          _conflictDraft = null;
        });
      }
    } on SpaceMemoryConflictException catch (conflict) {
      if (mounted) {
        setState(() {
          _seed = null;
          _conflictDraft = draft;
          _conflictRevision = conflict.currentRevision;
          _answered = null;
        });
        // The version that won may not have reached the live memory yet;
        // reading it again brings it without waiting for the watch.
        if (_memory.revision < conflict.currentRevision) {
          ref.invalidate(spaceMemoryProvider(widget.memoryRef));
        }
      }
    } on Object catch (error) {
      _toast(error);
    } finally {
      if (mounted) {
        setState(() => _saving = false);
      }
    }
  }

  Future<void> _cancel(String draft) async {
    if (draft != _seed && !await _confirmDiscard()) {
      return;
    }
    if (mounted) {
      setState(() => _seed = null);
    }
  }

  Future<bool> _confirmDiscard() async {
    final l10n = AppLocalizations.of(context);
    final discard = await showCcDialog<bool>(
      context: context,
      builder: (ctx) => CcDialog(
        title: l10n.discardChangesConfirm,
        content: const SizedBox.shrink(),
        actions: [
          CcButton(
            onPressed: () => Navigator.pop(ctx, false),
            variant: CcButtonVariant.ghost,
            child: Text(l10n.cancel),
          ),
          CcButton(
            onPressed: () => Navigator.pop(ctx, true),
            variant: CcButtonVariant.destructive,
            child: Text(l10n.discard),
          ),
        ],
      ),
    );
    return discard ?? false;
  }

  Future<void> _attach() async {
    final picked = await showSpaceMemoryAttachmentPicker(
      context,
      workspaceId: widget.memoryRef.workspaceId,
      attached: {
        for (final a in _memory.attachments) (kind: a.kind, id: a.refId),
      },
    );
    if (picked != null) {
      await _change(() => _actions.attach(picked.kind, picked.id));
    }
  }

  void _open(SpaceMemoryAttachmentView view) {
    final ws = widget.memoryRef.workspaceId;
    final id = view.attachment.refId;
    context.go(switch (view.attachment.kind) {
      SpaceMemoryAttachmentKind.ticket => ticketDetailRoute(ws, id),
      SpaceMemoryAttachmentKind.document => documentDetailRoute(ws, id),
    });
  }

  Future<void> _change(Future<SpaceMemorySnapshot> Function() action) async {
    try {
      _answer(await action());
    } on Object catch (error) {
      _toast(error);
    }
  }

  void _toast(Object error) {
    if (!mounted) {
      return;
    }
    CcToastScope.maybeOf(context)?.show(
      failureMessage(AppLocalizations.of(context), error),
      variant: CcToastVariant.danger,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ws = widget.memoryRef.workspaceId;
    final writer = spaceMemoryWriterLabel(
      _memory.updatedBy,
      ref.watch(usersByIdProvider).value ?? const {},
      conversationTitle: (id) => ref
          .watch(
            conversationByIdProvider((workspaceId: ws, conversationId: id)),
          )
          .value
          ?.title,
    );
    if (_conflictDraft case final draft?) {
      return SpaceMemoryConflictView(
        workspaceId: ws,
        savedText: _memory.content,
        savedBy: writer,
        draft: draft,
        saving: _saving || _memory.revision < _conflictRevision,
        onReload: () => _edit(_memory.content, _memory.revision),
        onOverwrite: () {
          _baseRevision = _memory.revision;
          _save(draft);
        },
      );
    }
    if (_seed case final seed?) {
      return SpaceMemoryEditor(
        workspaceId: ws,
        initialText: seed,
        saving: _saving,
        onSave: _save,
        onCancel: _cancel,
      );
    }
    final canEdit = _snapshot.canEdit;
    return SpaceMemoryReading(
      workspaceId: ws,
      memory: _memory,
      writer: writer,
      canEdit: canEdit,
      onEdit: () => _edit(_memory.content, _memory.revision),
      attachments: SpaceMemoryAttachments(
        attachments: _snapshot.view.attachments,
        canEdit: canEdit,
        onAttach: _attach,
        onOpen: _open,
        onRemove: (view) => _change(
          () => _actions.detach(view.attachment.kind, view.attachment.refId),
        ),
      ),
    );
  }
}
