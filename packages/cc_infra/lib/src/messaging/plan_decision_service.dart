import 'package:cc_domain/cc_domain.dart'
    show ConcurrencyConflictException, NotFoundException;
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/conversation_repository.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/messaging/domain/value_objects/message_lifecycle_states.dart';
import 'package:cc_domain/features/todos/domain/repositories/todo_repository.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/messaging/dispatch_or_say.dart';

/// Starts the run that carries out an approved plan: the agent of
/// [conversationId], as [userId], with [prompt]. Returns the run id, or null
/// when no run started; throws when it was refused.
typedef PlanRunDispatch =
    Future<String?> Function({
      required String workspaceId,
      required String spaceId,
      required String conversationId,
      required String prompt,
      required String userId,
    });

/// A person's answer to a plan a conversation's agent delivered
/// (`submit_plan`): approval hands the plan to the conversation's own agent,
/// rejection closes it. Both are a compare-and-set on the plan's status, so a
/// plan is decided once (`plan_already_decided` otherwise).
class PlanDecisionService {
  /// Creates the service.
  PlanDecisionService({
    required this._plans,
    required this._conversations,
    required this._messages,
    required this._todos,
    required this._dispatch,
  });

  /// The refusal kind of a plan that is no longer `proposed`.
  static const String alreadyDecidedKind = 'plan_already_decided';

  final PlanDocumentRepository _plans;
  final ConversationRepository _conversations;
  final MessagingRepository _messages;
  final TodoRepository _todos;
  final PlanRunDispatch _dispatch;

  /// Approves plan [planId] of [conversationId]: the plan becomes
  /// `approved` (a newer plan still proposed is superseded), the
  /// conversation leaves plan mode, its goal becomes the plan's goal, a
  /// system row says so, the plan's message reads `approved`, and the
  /// conversation's own agent starts on the plan as [userId]. Returns the
  /// run id, null when the run could not start (a system row says why).
  Future<String?> approve({
    required String workspaceId,
    required String conversationId,
    required String planId,
    required String userId,
  }) async {
    final (plan, spaceId) = await _proposed(
      workspaceId,
      conversationId,
      planId,
    );
    if (!await _plans.setStatus(
      workspaceId,
      plan.id,
      from: {PlanDocumentStatus.proposed},
      to: PlanDocumentStatus.approved,
    )) {
      throw _decided();
    }
    final latest = await _plans.latestForConversation(
      workspaceId,
      conversationId,
    );
    if (latest != null &&
        latest.id != plan.id &&
        latest.status == PlanDocumentStatus.proposed) {
      await _plans.setStatus(
        workspaceId,
        latest.id,
        from: {PlanDocumentStatus.proposed},
        to: PlanDocumentStatus.superseded,
      );
    }
    await _conversations.setMode(
      workspaceId: workspaceId,
      conversationId: conversationId,
      mode: Mode.chat,
    );
    await _todos.setGoal(workspaceId, conversationId, plan.goal);
    await _markMessage(
      workspaceId,
      spaceId,
      conversationId,
      plan.id,
      PlanMessageStatus.approved,
    );
    await _say(
      workspaceId,
      spaceId,
      conversationId,
      'Plan approved. The agent carries it out in this conversation.',
    );
    try {
      return await _dispatch(
        workspaceId: workspaceId,
        spaceId: spaceId,
        conversationId: conversationId,
        prompt: planTask(plan),
        userId: userId,
      );
    } on Object catch (e) {
      CcInfraLog.warning('plan ${plan.id}: the approved run failed: $e');
      await sayRunNotStarted(
        _messages,
        workspaceId,
        spaceId,
        conversationId,
        e,
      );
      return null;
    }
  }

  /// Rejects plan [planId] of [conversationId]: the plan becomes `rejected`
  /// and a system row says so, with [reason] when given. No run starts.
  Future<void> reject({
    required String workspaceId,
    required String conversationId,
    required String planId,
    String? reason,
  }) async {
    final (plan, spaceId) = await _proposed(
      workspaceId,
      conversationId,
      planId,
    );
    if (!await _plans.setStatus(
      workspaceId,
      plan.id,
      from: {PlanDocumentStatus.proposed},
      to: PlanDocumentStatus.rejected,
    )) {
      throw _decided();
    }
    final why = reason?.trim();
    await _say(
      workspaceId,
      spaceId,
      conversationId,
      why == null || why.isEmpty ? 'Plan rejected.' : 'Plan rejected: $why',
    );
  }

  /// The plan as the task of the run that carries it out: its goal, its
  /// steps in order and the answers the person gave.
  static String planTask(PlanDocument plan) {
    final steps = plan.graph.workNodes;
    final out = StringBuffer()
      ..writeln('The person approved your plan. Carry it out now.')
      ..writeln()
      ..writeln('## Goal')
      ..writeln()
      ..writeln(plan.goal);
    if (steps.isNotEmpty) {
      out
        ..writeln()
        ..writeln('## Steps')
        ..writeln();
      for (final (i, step) in steps.indexed) {
        out.writeln('${i + 1}. ${step.title}');
        final detail = step.description.trim();
        if (detail.isNotEmpty) {
          out.writeln('   $detail');
        }
      }
    }
    if (plan.clarifications.isNotEmpty) {
      out
        ..writeln()
        ..writeln('## Answers')
        ..writeln();
      for (final c in plan.clarifications) {
        out.writeln('- ${c.question}: ${c.answer}');
      }
    }
    return out.toString().trimRight();
  }

  /// The plan [planId] of [conversationId] and the conversation's space.
  /// Throws when either is unknown in [workspaceId], or the plan belongs to
  /// another conversation; a plan that is no longer proposed is refused.
  Future<(PlanDocument, String)> _proposed(
    String workspaceId,
    String conversationId,
    String planId,
  ) async {
    final conversation = await _conversations.getById(
      workspaceId: workspaceId,
      conversationId: conversationId,
    );
    final plan = await _plans.getById(workspaceId, planId);
    if (conversation == null ||
        plan == null ||
        plan.workspaceId != workspaceId ||
        plan.conversationId != conversationId) {
      throw NotFoundException('No plan $planId in this conversation.');
    }
    if (plan.status != PlanDocumentStatus.proposed) {
      throw _decided();
    }
    return (plan, conversation.spaceId);
  }

  static ConcurrencyConflictException _decided() =>
      const ConcurrencyConflictException(
        'This plan was already approved, rejected or replaced.',
        code: alreadyDecidedKind,
      );

  /// Sets `planStatus` on the message that delivered plan [planId].
  Future<void> _markMessage(
    String workspaceId,
    String spaceId,
    String conversationId,
    String planId,
    PlanMessageStatus status,
  ) async {
    final messages = await _messages.getMessages(
      workspaceId,
      spaceId,
      conversationId: conversationId,
    );
    final Message? delivered = messages.reversed
        .where((m) => m.isPlan && m.metadata?['planId'] == planId)
        .firstOrNull;
    if (delivered == null) {
      return;
    }
    await _messages.updateMessage(
      workspaceId,
      delivered.id,
      content: delivered.content,
      metadata: {...?delivered.metadata, 'planStatus': status.wire},
    );
  }

  Future<void> _say(
    String workspaceId,
    String spaceId,
    String conversationId,
    String text,
  ) => _messages.sendMessage(
    workspaceId: workspaceId,
    spaceId: spaceId,
    content: text,
    senderId: 'system',
    senderType: 'system',
    messageType: 'system',
    conversationId: conversationId,
  );
}
