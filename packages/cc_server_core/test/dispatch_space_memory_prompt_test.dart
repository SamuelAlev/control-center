import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/wake_context.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/dispatch/domain/ports/agent_dispatch_port.dart';
import 'package:cc_domain/features/dispatch/domain/prompts/prompt_builder.dart';
import 'package:cc_domain/features/dispatch/domain/usecases/dispatch_agent_use_case.dart';
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_infra/cc_infra.dart'
    show AgentDispatchService, SpaceMemoryActor;
import 'package:test/test.dart';

import 'helpers/space_memory_fixture.dart';

/// A run reads its space's memory as the person it acts for: the dispatch
/// service wired as the server wires it (the real memory service over the
/// memory tables and ReBAC) puts the fenced text and every attachment that
/// person may read into the prompt the run starts with, and names one they
/// may not read by kind and id only.
void main() {
  late SpaceMemoryFixture fixture;

  setUp(() async {
    fixture = await SpaceMemoryFixture.open(
      access:
          ({
            required workspaceId,
            required spaceId,
            required userId,
            required write,
          }) async {},
    );
    final me = SpaceMemoryActor.person('u-1');
    await fixture.service.save(
      workspaceId: 'ws-1',
      spaceId: 'space-1',
      actor: me,
      content: 'We release on Fridays.',
      expectedRevision: 0,
    );
    for (final (kind, id) in [
      (SpaceMemoryAttachmentKind.ticket, 't-1'),
      (SpaceMemoryAttachmentKind.document, 'd-private'),
    ]) {
      await fixture.service.attach(
        workspaceId: 'ws-1',
        spaceId: 'space-1',
        actor: me,
        kind: kind,
        refId: id,
      );
    }
  });

  tearDown(() => fixture.close());

  Future<String> promptOfRunFor(String? userId) async {
    final port = _Port();
    await AgentDispatchService(
      agentDispatch: port,
      dispatchUseCase: DispatchAgentUseCase(
        conversations: null,
        goalTurnText: null,
        codeExecutions: null,
      ),
      spaceMemory: fixture.service,
    ).dispatch(
      actor: RunActor(
        workspaceId: 'ws-1',
        conversationId: 'conv-1',
        settings: RunSettings(adapterId: 'cc-harness', modelId: 'model-a'),
      ),
      prompt: 'What day do we release?',
      freshHistory: false,
      requestedByUserId: userId,
      wakeContext: const WakeContext.userMessage(),
    );
    return port.prompts.single;
  }

  test('the run of the person who may read everything sees it all', () async {
    final prompt = await promptOfRunFor('u-1');
    expect(prompt, contains(PromptBuilder.spaceMemoryLabel));
    expect(
      prompt,
      matches(
        RegExp(r'<wake-data id="\w+">We release on Fridays\.</wake-data'),
      ),
    );
    expect(prompt, contains('Fix login'));
    expect(prompt, contains('Private plan'));
    expect(prompt, contains('Private plan body.'));
  });

  test('a run for someone else leaves out what they may not read', () async {
    for (final userId in ['u-2', null]) {
      final prompt = await promptOfRunFor(userId);
      expect(prompt, contains('We release on Fridays.'));
      expect(prompt, contains('Fix login'));
      expect(prompt, isNot(contains('Private plan')));
      expect(prompt, contains('`d-private`: not readable'));
    }
  });
}

/// Records the prompt every run starts with.
class _Port implements AgentDispatchPort {
  final List<String> prompts = [];

  @override
  dynamic noSuchMethod(Invocation invocation) {
    if (invocation.memberName == #start) {
      prompts.add(invocation.namedArguments[#prompt]! as String);
      return DispatchHandle(
        dispatchId: 'd-1',
        events: const Stream<AgentProcessEvent>.empty(),
      );
    }
    return super.noSuchMethod(invocation);
  }
}
