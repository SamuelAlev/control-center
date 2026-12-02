import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation_tree.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_infra/src/pr_review/pr_static_scanner_service.dart';
import 'package:test/test.dart';

void main() {
  test('files staticRule findings once and deduplicates across re-runs', () async {
    final repo = _FakeMessaging();
    final scanner = PrStaticScannerService(messaging: repo);
    const patches = {
      'packages/cc_server_core/lib/src/bad.dart':
          '@@ -1,1 +1,2 @@\n+await Process.run("ls", const []);\n',
    };

    final first = await scanner.scanAndRecord(
      workspaceId: 'ws-1',
      spaceId: 'sp-1',
      patchByFile: patches,
    );
    expect(first, hasLength(1));
    expect(repo.sent, hasLength(1));
    final payload = ReviewNodePayload.fromMetadata(repo.sent.single.metadata);
    expect(payload?.provenance, ReviewFindingProvenance.staticRule);
    expect(payload?.ruleId, 'server_raw_process');

    // Second pass with same finding does not file a duplicate.
    final second = await scanner.scanAndRecord(
      workspaceId: 'ws-1',
      spaceId: 'sp-1',
      patchByFile: patches,
    );
    expect(second, isEmpty);
    expect(repo.sent, hasLength(1));
  });
}

class _FakeMessaging implements MessagingRepository {
  final List<Message> sent = [];

  @override
  Future<List<Message>> getSpaceMessages(String workspaceId, String spaceId) async =>
      List.of(sent);

  @override
  Future<String> sendMessage({
    required String workspaceId,
    required String spaceId,
    required String content,
    required String senderId,
    required String senderType,
    String? conversationId,
    String messageType = 'text',
    Map<String, dynamic>? metadata,
    String? id,
  }) async {
    final msgId = 'm-${sent.length + 1}';
    sent.add(
      Message(
        id: msgId,
        spaceId: spaceId,
        conversationId: conversationId ?? spaceId,
        senderId: senderId,
        senderType: SenderType.fromWire(senderType),
        content: content,
        messageType: MessageType.fromWire(messageType),
        metadata: metadata,
        createdAt: DateTime.utc(2026),
      ),
    );
    return msgId;
  }

  @override
  Future<ConversationTree> conversationTree({
    required String workspaceId,
    required String conversationId,
  }) async => throw UnimplementedError();

  @override
  Future<void> branchConversationAt({
    required String workspaceId,
    required String conversationId,
    required String messageId,
  }) async => throw UnimplementedError();

  @override
  Future<String> forkConversation({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    String? messageId,
    String? title,
  }) async => throw UnimplementedError();

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName} not stubbed');
}
