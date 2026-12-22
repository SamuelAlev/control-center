import 'package:cc_domain/cc_domain.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/output_contract_mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_server_core/src/pr_review/pr_merge_conflict_service.dart';
import 'package:test/test.dart';

class _Messaging implements MessagingPort {
  final sent = <({String content, String? conversationId, String? user})>[];
  final dispatched = <({String? conversationId, String? user})>[];

  @override
  Future<void> sendUserMessage(
    String workspaceId,
    String spaceId,
    String content, {
    String? senderUserId,
    String? conversationId,
    Map<String, dynamic>? metadata,
  }) async => sent.add((
    content: content,
    conversationId: conversationId,
    user: senderUserId,
  ));

  @override
  Future<String?> dispatchAgent({
    required String workspaceId,
    required String spaceId,
    required String prompt,
    String? conversationId,
    String? ticketId,
    String? pipelineRunId,
    String? pipelineStepId,
    String? requestedByUserId,
    required WakeContext wakeContext,
    RunSettings? runSettings,
    String? instructions,
    List<String>? skills,
    Map<String, dynamic>? expectedOutputSchema,
    OutputContractMode outputContractMode = OutputContractMode.strict,
  }) async {
    dispatched.add((conversationId: conversationId, user: requestedByUserId));
    return 'run-1';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _Conversations implements ConversationRepository {
  final titles = <String>[];
  final modes = <Mode>[];

  @override
  Future<Conversation> create({
    required String workspaceId,
    required String spaceId,
    required String title,
    required Mode mode,
    required RunSettings? runSettings,
    required String? instructions,
    required List<String>? skills,
    String? anchorMessageId,
    String? createdByPrincipalId,
  }) async {
    titles.add(title);
    modes.add(mode);
    final now = DateTime.utc(2026);
    return Conversation(
      id: 'conv-1',
      workspaceId: workspaceId,
      spaceId: spaceId,
      title: title,
      createdAt: now,
      updatedAt: now,
    );
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  late _Messaging messaging;
  late _Conversations conversations;

  PrMergeConflictService build({
    Future<List<String>> Function()? files,
    PrMergeRefs? refs = (title: 'T', baseRef: 'main', headRef: 'feat'),
  }) => PrMergeConflictService(
    refs: (_, _, _, _) async => refs,
    conflictFiles:
        ({
          required workspaceId,
          required owner,
          required repo,
          required prNumber,
          required baseRef,
          required userId,
        }) => files?.call() ?? Future.value(const ['a.dart', 'b.dart']),
    ensureSpace:
        ({
          required workspaceId,
          required repoFullName,
          required prNumber,
          required title,
        }) async => 'space-1',
    conversations: conversations,
    messaging: messaging,
  );

  setUp(() {
    messaging = _Messaging();
    conversations = _Conversations();
  });

  test('conflicts reports the files against the PR base', () async {
    final result = await build().conflicts(
      workspaceId: 'ws',
      owner: 'o',
      repo: 'r',
      prNumber: 7,
    );
    expect(result.toWire(), {
      'files': ['a.dart', 'b.dart'],
      'base_ref': 'main',
      'head_ref': 'feat',
    });
  });

  test('a missing pull request is a not-found, not an internal error', () {
    expect(
      build(refs: null).conflicts(
        workspaceId: 'ws',
        owner: 'o',
        repo: 'r',
        prNumber: 7,
      ),
      throwsA(isA<NotFoundException>()),
    );
  });

  test('fix posts the request as the caller and starts the orchestrator of '
      'a new conversation, for the caller', () async {
    final result = await build().fixConflicts(
      workspaceId: 'ws',
      owner: 'o',
      repo: 'r',
      prNumber: 7,
      userId: 'u1',
    );

    expect(result['space_id'], 'space-1');
    expect(result['conversation_id'], 'conv-1');
    expect(result['run_id'], 'run-1');
    expect(result, isNot(contains('agent_id')));
    expect(conversations.titles, ['Resolve merge conflicts']);
    // A pull request's space reviews read-only; resolving a conflict commits
    // and pushes, so its conversation is opened writable.
    expect(conversations.modes, [Mode.chat]);
    expect(messaging.sent.single.user, 'u1');
    expect(messaging.sent.single.conversationId, 'conv-1');
    expect(messaging.sent.single.content, contains('- `a.dart`'));
    expect(messaging.dispatched.single, (conversationId: 'conv-1', user: 'u1'));
  });

  test('a failed conflict probe still starts the fix', () async {
    await build(files: () async => throw StateError('fetch failed'))
        .fixConflicts(workspaceId: 'ws', owner: 'o', repo: 'r', prNumber: 7);
    expect(messaging.dispatched, hasLength(1));
    expect(
      messaging.sent.single.content,
      contains('GitHub did not say which files conflict'),
    );
  });

  test('the prompt merges the base in and never rebases', () {
    final prompt = buildMergeConflictPrompt(
      prNumber: 7,
      baseRef: 'main',
      headRef: 'feat',
      files: const ['x.dart'],
    );
    expect(prompt, contains('merge it into this branch'));
    expect(prompt, contains('Do NOT rebase'));
    expect(prompt, contains('push it to `feat`'));
  });
}
