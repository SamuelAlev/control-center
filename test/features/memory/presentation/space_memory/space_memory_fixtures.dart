import 'dart:async';

import 'package:cc_domain/cc_domain.dart' show UserDto;
import 'package:cc_domain/features/documents/domain/entities/document.dart';
import 'package:cc_domain/features/documents/domain/entities/document_access.dart';
import 'package:cc_domain/features/documents/domain/value_objects/document_kind.dart';
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/memory/domain/repositories/space_memory_client_repository.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/documents/providers/document_providers.dart';
import 'package:control_center/features/identity/providers/identity_providers.dart';
import 'package:control_center/features/messaging/providers/conversation_tree.dart';
import 'package:control_center/features/ticketing/providers/ticketing_providers.dart';
import 'package:riverpod/misc.dart' show Override;

const String kWs = 'ws1';
const String kSpace = 'space1';

final DateTime kSavedAt = DateTime.utc(2026, 12, 20, 9);

SpaceMemoryAttachment attachment(SpaceMemoryAttachmentKind kind, String id) =>
    SpaceMemoryAttachment(
      spaceId: kSpace,
      kind: kind,
      refId: id,
      addedBy: 'user:u1',
      addedAt: kSavedAt,
    );

/// A memory at [revision] with [content], saved by [by], holding [views].
SpaceMemorySnapshot snapshot({
  String content = '',
  int revision = 0,
  String? by,
  bool canEdit = true,
  List<SpaceMemoryAttachmentView> views = const [],
}) {
  final saved = revision > 0;
  return SpaceMemorySnapshot(
    view: SpaceMemoryView(
      memory: SpaceMemory(
        workspaceId: kWs,
        spaceId: kSpace,
        content: content,
        revision: revision,
        updatedBy: saved ? (by ?? 'user:u1') : null,
        updatedAt: saved ? kSavedAt : null,
        attachments: [for (final v in views) v.attachment],
      ),
      attachments: views,
    ),
    canEdit: canEdit,
  );
}

SpaceMemoryAttachmentView readableTicket(String id, String title) =>
    SpaceMemoryAttachmentView.readable(
      attachment: attachment(SpaceMemoryAttachmentKind.ticket, id),
      title: title,
      state: TicketStatus.inProgress.toStorageString(),
    );

SpaceMemoryAttachmentView readableDocument(String id, String title) =>
    SpaceMemoryAttachmentView.readable(
      attachment: attachment(SpaceMemoryAttachmentKind.document, id),
      title: title,
      state: DocumentKind.text.storageName,
    );

/// A [SpaceMemoryClientRepository] that serves [current] and records calls.
class FakeSpaceMemoryRepository implements SpaceMemoryClientRepository {
  FakeSpaceMemoryRepository(this.current);

  SpaceMemorySnapshot current;
  final StreamController<SpaceMemorySnapshot> _changes =
      StreamController.broadcast();

  final List<({String content, int revision})> saves = [];
  final List<(SpaceMemoryAttachmentKind, String)> attached = [];
  final List<(SpaceMemoryAttachmentKind, String)> detached = [];

  /// Answers the next save instead of storing it.
  Object? Function()? onSave;

  /// Answers the next attach instead of storing it.
  Object? Function()? onAttach;

  /// Whether a change reaches the watchers; off, only the call's answer
  /// carries it (a watch that lags behind).
  bool pushChanges = true;

  /// Pushes [next] to the watchers, as the server would after a change.
  void push(SpaceMemorySnapshot next) {
    current = next;
    if (pushChanges) {
      _changes.add(next);
    }
  }

  /// [current] with its attachments replaced by [views].
  SpaceMemorySnapshot _withViews(List<SpaceMemoryAttachmentView> views) {
    final memory = current.view.memory;
    return snapshot(
      content: memory.content,
      revision: memory.revision,
      by: memory.updatedBy,
      canEdit: current.canEdit,
      views: views,
    );
  }

  @override
  Stream<SpaceMemorySnapshot> watch({
    required String workspaceId,
    required String spaceId,
  }) async* {
    yield current;
    yield* _changes.stream;
  }

  @override
  Future<SpaceMemorySnapshot> save({
    required String workspaceId,
    required String spaceId,
    required String content,
    required int revision,
  }) async {
    saves.add((content: content, revision: revision));
    if (onSave?.call() case final Object error) {
      throw error;
    }
    push(snapshot(content: content, revision: revision + 1));
    return current;
  }

  @override
  Future<SpaceMemorySnapshot> attach({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) async {
    attached.add((kind, refId));
    if (onAttach?.call() case final Object error) {
      throw error;
    }
    final added = switch (kind) {
      SpaceMemoryAttachmentKind.ticket => readableTicket(
        refId,
        'Ticket $refId',
      ),
      SpaceMemoryAttachmentKind.document => readableDocument(
        refId,
        'Document $refId',
      ),
    };
    push(_withViews([...current.view.attachments, added]));
    return current;
  }

  @override
  Future<SpaceMemorySnapshot> detach({
    required String workspaceId,
    required String spaceId,
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) async {
    detached.add((kind, refId));
    push(
      _withViews([
        for (final v in current.view.attachments)
          if (v.attachment.kind != kind || v.attachment.refId != refId) v,
      ]),
    );
    return current;
  }
}

Ticket ticket(String id, String title, {String? key}) => Ticket(
  id: id,
  workspaceId: kWs,
  title: title,
  externalKey: key,
  status: TicketStatus.open,
  createdAt: kSavedAt,
  updatedAt: kSavedAt,
);

DocumentSummary documentSummary(String id, String title) => DocumentSummary(
  document: Document(
    id: id,
    workspaceId: kWs,
    kind: DocumentKind.text,
    title: title,
    content: '',
    createdByType: 'user',
    createdById: 'u1',
    updatedByType: 'user',
    updatedById: 'u1',
    createdAt: kSavedAt,
    updatedAt: kSavedAt,
  ),
  capabilities: const DocumentCapabilities(canView: true),
  excerpt: 'Opening words',
);

/// Overrides that put [repo] behind the panel and give the picker [tickets]
/// and [documents] (the document list filters by its search like the server).
List<Override> memoryOverrides(
  FakeSpaceMemoryRepository repo, {
  List<Ticket> tickets = const [],
  List<DocumentSummary> documents = const [],
}) => [
  spaceMemoryRepositoryProvider.overrideWithValue(repo),
  // The agent of conv1 writes as its conversation; any other is unknown.
  conversationByIdProvider.overrideWith(
    (ref, key) async => key.conversationId == 'conv1'
        ? Conversation(
            id: 'conv1',
            workspaceId: key.workspaceId,
            spaceId: 'space-1',
            title: 'Release prep',
            createdAt: DateTime(2026),
            updatedAt: DateTime(2026),
          )
        : null,
  ),
  usersByIdProvider.overrideWith(
    (ref) => Stream.value({
      'u1': UserDto(id: 'u1', handle: 'ada', displayName: 'Ada Park'),
    }),
  ),
  workspaceTicketsProvider.overrideWith((ref, ws) => Stream.value(tickets)),
  documentsListProvider.overrideWith(
    (ref, q) => Stream.value([
      for (final d in documents)
        if (d.document.title.toLowerCase().contains(q.search.toLowerCase())) d,
    ]),
  ),
];
