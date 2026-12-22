import 'package:cc_domain/cc_domain.dart'
    show ConcurrencyConflictException, NotFoundException;
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document_repository.dart';
import 'package:cc_domain/features/messaging/domain/entities/conversation.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/todos/domain/repositories/todo_repository.dart';
import 'package:cc_infra/src/messaging/plan_decision_service.dart';
import 'package:test/test.dart';

const _ws = 'ws-1';
const _conversation = 'conv-plan';
const _space = 'space-room';
final _t0 = DateTime.utc(2026, 12, 21);

PlanDocument _plan(String id, {String conversationId = _conversation}) =>
    PlanDocument(
      id: id,
      workspaceId: _ws,
      conversationId: conversationId,
      goal: 'Ship the invoice importer',
      graph: const PlanGraph(
        nodes: [
          PlanNode(key: 'a', title: 'Parse', type: PlanNodeType.work),
          PlanNode(
            key: 'b',
            title: 'Store',
            description: 'One row per invoice.',
            type: PlanNodeType.work,
          ),
        ],
      ),
      clarifications: const [
        PlanClarification(question: 'Which format?', answer: 'CSV'),
      ],
      createdAt: _t0,
      updatedAt: _t0,
    );

class _Plans implements PlanDocumentRepository {
  final docs = <String, PlanDocument>{};
  String? latest;

  @override
  Future<PlanDocument?> getById(String workspaceId, String id) async =>
      docs[id];

  @override
  Future<PlanDocument?> latestForConversation(
    String workspaceId,
    String conversationId,
  ) async => latest == null ? null : docs[latest];

  @override
  Future<bool> setStatus(
    String workspaceId,
    String id, {
    required Set<PlanDocumentStatus> from,
    required PlanDocumentStatus to,
  }) async {
    final doc = docs[id];
    if (doc == null || !from.contains(doc.status)) {
      return false;
    }
    docs[id] = doc.copyWith(status: to);
    return true;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

class _Conversations implements ConversationRepository {
  final modes = <String, Mode>{};

  @override
  Future<Conversation?> getById({
    required String workspaceId,
    required String conversationId,
  }) async => conversationId == _conversation
      ? Conversation(
          id: _conversation,
          workspaceId: _ws,
          spaceId: _space,
          title: 'Plan',
          createdAt: _t0,
          updatedAt: _t0,
        )
      : null;

  @override
  Future<void> setMode({
    required String workspaceId,
    required String conversationId,
    required Mode mode,
  }) async => modes[conversationId] = mode;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

class _Messages implements MessagingRepository {
  final List<Message> rows = [];
  final List<String> said = [];
  final Map<String, Map<String, dynamic>?> updated = {};

  @override
  Future<List<Message>> getMessages(
    String workspaceId,
    String spaceId, {
    String? conversationId,
  }) async => rows;

  @override
  Future<void> updateMessage(
    String workspaceId,
    String messageId, {
    String? content,
    Map<String, dynamic>? metadata,
    String? messageType,
    String? idempotencyKey,
  }) async => updated[messageId] = metadata;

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
    said.add(content);
    return 'm-${said.length}';
  }

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

class _Todos implements TodoRepository {
  final goals = <String, String>{};

  @override
  Future<void> setGoal(
    String workspaceId,
    String conversationId,
    String title,
  ) async => goals[conversationId] = title;

  @override
  dynamic noSuchMethod(Invocation invocation) =>
      throw UnsupportedError('${invocation.memberName}');
}

void main() {
  late _Plans plans;
  late _Conversations conversations;
  late _Messages messages;
  late _Todos todos;
  late List<({String spaceId, String prompt, String userId})> dispatched;
  Object? dispatchError;
  late PlanDecisionService service;

  setUp(() {
    plans = _Plans()..docs['p1'] = _plan('p1');
    conversations = _Conversations();
    messages = _Messages()
      ..rows.add(
        Message(
          id: 'msg-plan',
          spaceId: _space,
          conversationId: _conversation,
          senderId: _conversation,
          senderType: SenderType.agent,
          content: 'Here is the plan.',
          messageType: MessageType.plan,
          metadata: const {'planId': 'p1', 'planStatus': 'pending'},
          createdAt: _t0,
        ),
      );
    todos = _Todos();
    dispatched = [];
    dispatchError = null;
    service = PlanDecisionService(
      plans: plans,
      conversations: conversations,
      messages: messages,
      todos: todos,
      dispatch:
          ({
            required workspaceId,
            required spaceId,
            required conversationId,
            required prompt,
            required userId,
          }) async {
            if (dispatchError case final error?) {
              throw error;
            }
            dispatched.add((spaceId: spaceId, prompt: prompt, userId: userId));
            return 'run-1';
          },
    );
  });

  Future<String?> approve([String planId = 'p1']) => service.approve(
    workspaceId: _ws,
    conversationId: _conversation,
    planId: planId,
    userId: 'ada',
  );

  Matcher decided() => throwsA(
    isA<ConcurrencyConflictException>().having(
      (e) => e.code,
      'kind',
      PlanDecisionService.alreadyDecidedKind,
    ),
  );

  test('approval: the plan, the mode, the goal, the message, a system row, '
      "and a run of the conversation's own agent as the person", () async {
    expect(await approve(), 'run-1');
    expect(plans.docs['p1']!.status, PlanDocumentStatus.approved);
    expect(conversations.modes[_conversation], Mode.chat);
    expect(todos.goals[_conversation], 'Ship the invoice importer');
    expect(messages.updated['msg-plan'], {
      'planId': 'p1',
      'planStatus': 'approved',
    });
    expect(messages.said, [
      'Plan approved. The agent carries it out in this conversation.',
    ]);
    final run = dispatched.single;
    expect(run.spaceId, _space);
    expect(run.userId, 'ada');
    expect(run.prompt, PlanDecisionService.planTask(plans.docs['p1']!));
  });

  test('the task names the goal, the steps in order and the answers', () {
    expect(
      PlanDecisionService.planTask(_plan('p1')),
      'The person approved your plan. Carry it out now.\n'
      '\n'
      '## Goal\n'
      '\n'
      'Ship the invoice importer\n'
      '\n'
      '## Steps\n'
      '\n'
      '1. Parse\n'
      '2. Store\n'
      '   One row per invoice.\n'
      '\n'
      '## Answers\n'
      '\n'
      '- Which format?: CSV',
    );
  });

  test('a newer plan still proposed is superseded by the approval', () async {
    plans
      ..docs['p2'] = _plan('p2')
      ..latest = 'p2';
    await approve();
    expect(plans.docs['p2']!.status, PlanDocumentStatus.superseded);
  });

  test('a plan is decided once', () async {
    await approve();
    await expectLater(approve(), decided());
    await expectLater(
      service.reject(
        workspaceId: _ws,
        conversationId: _conversation,
        planId: 'p1',
      ),
      decided(),
    );
    expect(dispatched, hasLength(1));
  });

  test(
    'a plan of another conversation, or an unknown one, is not found',
    () async {
      plans.docs['p-other'] = _plan('p-other', conversationId: 'conv-other');
      await expectLater(approve('p-other'), throwsA(isA<NotFoundException>()));
      await expectLater(approve('p-none'), throwsA(isA<NotFoundException>()));
      expect(plans.docs['p-other']!.status, PlanDocumentStatus.proposed);
      expect(dispatched, isEmpty);
    },
  );

  test('a run that is refused stays approved and says why', () async {
    dispatchError = StateError('no run settings');
    expect(await approve(), isNull);
    expect(plans.docs['p1']!.status, PlanDocumentStatus.approved);
    expect(messages.said, hasLength(2));
  });

  test('rejection: the plan, a row with the reason, and no run', () async {
    await service.reject(
      workspaceId: _ws,
      conversationId: _conversation,
      planId: 'p1',
      reason: '  Too broad.  ',
    );
    expect(plans.docs['p1']!.status, PlanDocumentStatus.rejected);
    expect(messages.said, ['Plan rejected: Too broad.']);
    expect(dispatched, isEmpty);
    expect(conversations.modes, isEmpty);
  });
}
