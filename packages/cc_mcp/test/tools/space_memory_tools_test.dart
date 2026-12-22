import 'dart:convert';

import 'package:cc_domain/cc_domain.dart'
    show
        AppException,
        NotFoundException,
        SpaceMemoryConflictException,
        SpaceMemoryRefusedException;
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_domain/features/memory/domain/ports/space_memory_port.dart';
import 'package:cc_domain/features/messaging/domain/ports/sub_agent_port.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/space_memory_tools.dart';
import 'package:test/test.dart';

final _t = DateTime.utc(2026, 12, 20);

const _scope = McpCallScope(
  workspaceId: 'ws1',
  conversationId: 'c1',
  runRole: RunRole.agent,
  attested: true,
  actingUserId: 'alice',
  runLogId: 'log-1',
);

SpaceMemoryView _view({
  String content = 'We ship on Fridays.',
  int revision = 3,
}) {
  SpaceMemoryAttachment attachment(SpaceMemoryAttachmentKind kind, String id) =>
      SpaceMemoryAttachment(
        spaceId: 'sp1',
        kind: kind,
        refId: id,
        addedBy: 'user:alice',
        addedAt: _t,
      );
  final ticket = attachment(SpaceMemoryAttachmentKind.ticket, 't1');
  final secret = attachment(SpaceMemoryAttachmentKind.document, 'd1');
  final gone = attachment(SpaceMemoryAttachmentKind.document, 'd2');
  return SpaceMemoryView(
    memory: SpaceMemory(
      workspaceId: 'ws1',
      spaceId: 'sp1',
      content: content,
      revision: revision,
      updatedBy: 'user:alice',
      updatedAt: _t,
      attachments: [ticket, secret, gone],
    ),
    attachments: [
      SpaceMemoryAttachmentView.readable(
        attachment: ticket,
        title: 'Fix login',
        state: 'inProgress',
        excerpt: 'x' * (SpaceMemoryLimits.excerptChars + 50),
      ),
      SpaceMemoryAttachmentView.notReadable(secret),
      SpaceMemoryAttachmentView.missing(gone),
    ],
  );
}

/// Records every call; [refuse] makes the next call throw.
class _Memory implements SpaceMemoryPort {
  final callers = <AgentCaller>[];
  final calls = <String>[];
  SpaceMemoryEdit? edit;
  (SpaceMemoryAttachmentKind, String)? target;
  AppException? refuse;

  SpaceMemoryView _record(AgentCaller caller, String call) {
    callers.add(caller);
    calls.add(call);
    if (refuse case final refusal?) {
      throw refusal;
    }
    return _view();
  }

  @override
  Future<SpaceMemoryView> readForRun(AgentCaller caller) async =>
      _record(caller, 'read');

  @override
  Future<SpaceMemoryView> editForRun(
    AgentCaller caller,
    SpaceMemoryEdit edit,
  ) async {
    this.edit = edit;
    return _record(caller, 'edit');
  }

  @override
  Future<SpaceMemoryView> attachForRun(
    AgentCaller caller, {
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) async {
    target = (kind, refId);
    return _record(caller, 'attach');
  }

  @override
  Future<SpaceMemoryView> detachForRun(
    AgentCaller caller, {
    required SpaceMemoryAttachmentKind kind,
    required String refId,
  }) async {
    target = (kind, refId);
    return _record(caller, 'detach');
  }
}

String _text(CallResult result) => result.content.first.text;

Map<String, dynamic> _json(CallResult result) {
  expect(result.isError, isFalse, reason: _text(result));
  return jsonDecode(_text(result)) as Map<String, dynamic>;
}

void main() {
  late _Memory memory;
  late Map<String, SpaceMemoryTool> tools;

  setUp(() {
    memory = _Memory();
    tools = {for (final t in spaceMemoryTools(memory)) t.name: t};
  });

  Future<CallResult> call(
    String name,
    Map<String, dynamic> args, {
    McpCallScope scope = _scope,
  }) => tools[name]!.callForRun({'workspace_id': 'ws1', ...args}, scope);

  test('the four tools, their classes and their scope', () {
    expect(tools.keys, [
      'read_space_memory',
      'update_space_memory',
      'attach_to_space_memory',
      'detach_from_space_memory',
    ]);
    expect(
      {for (final t in tools.values) t.name: t.actionClasses},
      {
        'read_space_memory': <ActionClass>{},
        'update_space_memory': {ActionClass.workspaceMutation},
        'attach_to_space_memory': {ActionClass.workspaceMutation},
        'detach_from_space_memory': {ActionClass.workspaceMutation},
      },
    );
    for (final tool in tools.values) {
      expect(tool.scriptCallable, isTrue, reason: tool.name);
      expect(tool.requiresRunGrant, isTrue, reason: tool.name);
      expect(tool.resultNote, isNotEmpty, reason: tool.name);
      expect(tool.requiredScopeKeys, {
        'workspace_id',
        'conversation_id',
        McpCallScope.runRoleKey,
      }, reason: tool.name);
      final properties = tool.inputSchema['properties'] as Map;
      expect(properties.keys, isNot(contains('space_id')));
      expect(properties.keys, isNot(contains('conversation_id')));
      expect(tool.inputSchema['required'], contains('workspace_id'));
    }
  });

  group('a caller that is not an attested agent run is refused', () {
    const scopes = {
      'no handle': McpCallScope(
        workspaceId: 'ws1',
        conversationId: 'c1',
        attested: true,
        runLogId: 'log-1',
      ),
      'not attested': McpCallScope(
        workspaceId: 'ws1',
        conversationId: 'c1',
        runRole: RunRole.agent,
      ),
      'no run': McpCallScope(
        workspaceId: 'ws1',
        conversationId: 'c1',
        runRole: RunRole.agent,
        attested: true,
      ),
    };
    for (final entry in scopes.entries) {
      test(entry.key, () async {
        for (final name in tools.keys) {
          final result = await call(name, {
            'mode': 'append',
            'text': 'x',
            'kind': 'ticket',
            'id': 't1',
          }, scope: entry.value);
          expect(result.isError, isTrue, reason: name);
          expect(_text(result), contains('can only be called by'));
        }
        expect(memory.calls, isEmpty);
      });
    }
  });

  test(
    'read_space_memory acts as the run and wraps what others wrote',
    () async {
      final json = _json(await call('read_space_memory', const {}));
      final caller = memory.callers.single;
      expect(caller.workspaceId, 'ws1');
      expect(caller.conversationId, 'c1');
      expect(caller.runId, 'log-1');
      expect(caller.requestedByUserId, 'alice');
      expect(json['space_id'], 'sp1');
      expect(json['revision'], 3);
      expect(json['text'], contains('We ship on Fridays.'));
      expect(json['text'], startsWith('<wake-data'));
      final [ticket, secret, gone] = (json['attachments'] as List)
          .cast<Map<String, dynamic>>();
      expect(ticket['availability'], 'readable');
      expect(ticket['title'], contains('Fix login'));
      expect(ticket['state'], 'inProgress');
      // The excerpt is cut to its cap.
      final excerpt = ticket['excerpt'] as String;
      expect(excerpt, contains('${'x' * SpaceMemoryLimits.excerptChars}…'));
      expect(
        excerpt,
        isNot(contains('x' * (SpaceMemoryLimits.excerptChars + 1))),
      );
      expect(secret['availability'], 'not_readable');
      expect(secret['title'], isNull);
      expect(secret['excerpt'], isNull);
      expect(gone['availability'], 'missing');
    },
  );

  group('update_space_memory', () {
    test('appends, with or without a revision', () async {
      _json(await call('update_space_memory', {'mode': 'append', 'text': 'A'}));
      expect(memory.edit, isA<SpaceMemoryAppend>());
      expect((memory.edit! as SpaceMemoryAppend).expectedRevision, isNull);
      _json(
        await call('update_space_memory', {
          'mode': 'append',
          'text': 'B',
          'expected_revision': 3,
        }),
      );
      final append = memory.edit! as SpaceMemoryAppend;
      expect(append.text, 'B');
      expect(append.expectedRevision, 3);
    });

    test('replaces only with a revision', () async {
      final refused = await call('update_space_memory', {
        'mode': 'replace',
        'text': 'All new.',
      });
      expect(refused.isError, isTrue);
      expect(_text(refused), contains('expected_revision'));
      expect(memory.calls, isEmpty);
      _json(
        await call('update_space_memory', {
          'mode': 'replace',
          'text': '',
          'expected_revision': 2,
        }),
      );
      final replace = memory.edit! as SpaceMemoryReplace;
      expect(replace.content, '');
      expect(replace.expectedRevision, 2);
    });

    test('refuses bad arguments without calling the port', () async {
      for (final args in [
        {'mode': 'rewrite', 'text': 'x'},
        {'mode': 'append'},
        {'mode': 'append', 'text': '  '},
        {'mode': 'append', 'text': 'x', 'expected_revision': -1},
        {'mode': 'append', 'text': 'x', 'expected_revision': 'one'},
      ]) {
        final result = await call('update_space_memory', args);
        expect(result.isError, isTrue, reason: '$args');
      }
      expect(memory.calls, isEmpty);
    });

    test('a conflict names its kind, the revision and what to do', () async {
      memory.refuse = const SpaceMemoryConflictException(currentRevision: 7);
      final result = await call('update_space_memory', {
        'mode': 'replace',
        'text': 'x',
        'expected_revision': 3,
      });
      expect(result.isError, isTrue);
      expect(_text(result), startsWith('space_memory_conflict: '));
      expect(_text(result), contains('revision 7'));
      expect(_text(result), contains('read_space_memory'));
    });

    test('a text over the limit is refused with its kind', () async {
      memory.refuse = const SpaceMemoryRefusedException(
        'Too long.',
        kind: SpaceMemoryRefusedException.tooLongKind,
      );
      final result = await call('update_space_memory', {
        'mode': 'append',
        'text': 'x',
      });
      expect(_text(result), startsWith('space_memory_too_long: '));
    });
  });

  group('attach and detach', () {
    test('pass the kind and id', () async {
      _json(
        await call('attach_to_space_memory', {
          'kind': 'document',
          'id': ' d1 ',
        }),
      );
      expect(memory.target, (SpaceMemoryAttachmentKind.document, 'd1'));
      _json(
        await call('detach_from_space_memory', {'kind': 'ticket', 'id': 't1'}),
      );
      expect(memory.target, (SpaceMemoryAttachmentKind.ticket, 't1'));
      expect(memory.calls, ['attach', 'detach']);
    });

    test('refuse a bad target without calling the port', () async {
      for (final name in [
        'attach_to_space_memory',
        'detach_from_space_memory',
      ]) {
        for (final args in [
          {'kind': 'canvas', 'id': 'x'},
          {'kind': 'ticket'},
          {'kind': 'ticket', 'id': ''},
        ]) {
          expect((await call(name, args)).isError, isTrue, reason: '$args');
        }
      }
      expect(memory.calls, isEmpty);
    });

    test('a full memory and an unreadable target are refusals', () async {
      memory.refuse = const SpaceMemoryRefusedException(
        'Full.',
        kind: SpaceMemoryRefusedException.attachmentsFullKind,
      );
      final full = await call('attach_to_space_memory', {
        'kind': 'ticket',
        'id': 't9',
      });
      expect(_text(full), startsWith('space_memory_attachments_full: '));
      expect(_text(full), contains('Detach'));
      memory.refuse = const NotFoundException('No ticket t9.');
      final hidden = await call('attach_to_space_memory', {
        'kind': 'ticket',
        'id': 't9',
      });
      expect(hidden.isError, isTrue);
    });
  });
}
