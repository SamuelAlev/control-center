import 'dart:async';

import 'package:cc_domain/core/domain/value_objects/mode.dart';
import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_dispatch_port.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/prompt_builder.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/dispatch_agent_use_case.dart';
import 'package:cc_domain/features/memory/domain/ports/space_memory_port.dart';
import 'package:cc_domain/features/settings/domain/entities/adapter.dart';
import 'package:cc_infra/src/dispatch/agent_dispatch_service.dart';
import 'package:test/test.dart';

import '../helpers/test_run_actor.dart';

/// Records the space memory section it is handed.
class _UseCase implements DispatchAgentUseCase {
  final List<String?> seen = [];

  @override
  Future<PreparedDispatch> execute({
    required RunActor actor,
    required String prompt,
    required bool freshHistory,
    required WakeContext wakeContext,
    String? spaceId,
    String? spaceMemory,
    List<PromptSkill> skills = const [],
  }) async {
    seen.add(spaceMemory);
    return PreparedDispatch(
      effectivePrompt: prompt,
      promptParts: AgentPromptParts(
        userText: prompt,
        standing: '',
        turnContext: '',
        conversationContext: '',
        fullPrompt: prompt,
        standingRevision: '',
        conversationEntries: const [],
        turnSections: const [],
      ),
      actor: actor,
      adapter: const Adapter(
        id: 'cc-harness',
        name: 'cc',
        description: '',
        cliName: 'cc',
        transport: AdapterTransport.claudeCli,
      ),
      mode: Mode.chat,
      rawUserText: prompt,
    );
  }
}

class _Port implements AgentDispatchPort {
  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #start) {
      return DispatchHandle(
        dispatchId: 'd-1',
        events: const Stream<AgentProcessEvent>.empty(),
      );
    }
    return super.noSuchMethod(invocation);
  }
}

class _Memory implements SpaceMemoryPromptPort {
  _Memory({this.fail = false});

  final bool fail;
  final List<({String workspaceId, String conversationId, String? user})>
  asked = [];

  @override
  Future<String?> promptSectionFor({
    required String workspaceId,
    required String conversationId,
    required String? actingUserId,
  }) async {
    asked.add((
      workspaceId: workspaceId,
      conversationId: conversationId,
      user: actingUserId,
    ));
    if (fail) {
      throw StateError('database closed');
    }
    return 'Memory for ${actingUserId ?? 'nobody'}.';
  }
}

/// Every run of a space carries the space memory section, read as the
/// person the run acts for; a failed read leaves it out and the run starts.
void main() {
  Future<List<String?>> dispatch(
    SpaceMemoryPromptPort memory, {
    String? requestedByUserId,
    RunRole role = RunRole.agent,
  }) async {
    final useCase = _UseCase();
    await AgentDispatchService(
      agentDispatch: _Port(),
      dispatchUseCase: useCase,
      spaceMemory: memory,
    ).dispatch(
      actor: testRunActor(adapterId: 'cc-harness', role: role),
      prompt: 'Hello',
      freshHistory: false,
      requestedByUserId: requestedByUserId,
      wakeContext: const WakeContext.userMessage(),
    );
    return useCase.seen;
  }

  test('the section is read as the run\'s person, for any run role', () async {
    final memory = _Memory();
    expect(await dispatch(memory, requestedByUserId: 'u-1'), [
      'Memory for u-1.',
    ]);
    expect(await dispatch(memory, role: RunRole.checker), ['Memory for nobody.']);
    expect(memory.asked, [
      (workspaceId: 'ws-1', conversationId: 'conv-1', user: 'u-1'),
      (workspaceId: 'ws-1', conversationId: 'conv-1', user: null),
    ]);
  });

  test('after a failed read the run has none', () async {
    expect(await dispatch(_Memory(fail: true)), [null]);
  });
}
