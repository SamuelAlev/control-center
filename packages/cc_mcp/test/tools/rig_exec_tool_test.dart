import 'dart:convert';

import 'package:cc_domain/core/domain/ports/credential_broker_port.dart'
    show ForgeTokenScope;
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_exec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_exec_tool.dart';
import 'package:cc_mcp/src/tools/rig_open_tool.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';
import 'package:test/test.dart';

import 'rig_tool_fakes.dart';

void main() {
  late FakeRigPort rigs;
  late RigExecTool tool;

  setUp(() {
    rigs = FakeRigPort(
      rigs: [
        testRig(
          id: 'term',
          workspaceId: 'ws1',
          spec: RigSpec.exec(
            conversationId: 'c1',
          ).copyWith(slotId: kAgentTerminalSlotId),
        ),
        testRig(id: 'theirs', workspaceId: 'ws1', conversationId: 'c2'),
        testRig(
          id: 'pats-term',
          workspaceId: 'ws1',
          spec: RigSpec.exec(
            conversationId: 'c1',
            forgeTokenScope: ForgeTokenScope.write,
            openedByUserId: 'pat',
          ),
          createdBy: const UserPrincipal('pat'),
        ),
      ],
    );
    tool = RigExecTool(rigs: rigs);
  });

  test('runs an argv and answers exit code and output', () async {
    rigs.execResult = const RigExecResult(
      exitCode: 3,
      stdout: 'out',
      stderr: 'err',
      stderrTruncated: true,
    );
    final result = await callAsRun(tool, const {
      'rig_id': 'term',
      'argv': ['npm', 'test', '--', 'a b'],
      'timeout_seconds': 30,
    });
    expect(result.isError, isFalse, reason: textOf(result));
    expect(rigs.execs.single, ['npm', 'test', '--', 'a b']);
    expect(rigs.actors.single, const AgentPrincipal(conversationId: 'conv-1'));
    expect(jsonDecode(textOf(result)), {
      'rig_id': 'term',
      'exit_code': 3,
      'timed_out': false,
      'stdout': 'out',
      'stdout_truncated': false,
      'stderr': 'err',
      'stderr_truncated': true,
    });
  });

  test('a rig of another space answers like a missing one', () async {
    final result = await callAsRun(tool, const {
      'rig_id': 'theirs',
      'argv': ['ls'],
    });
    expect(textOf(result), unknownRigRefusal('theirs'));
    expect(rigs.execs, isEmpty);
  });

  test("a person's terminal is not this run's to see", () async {
    // Somebody else's terminal reads as absent.
    final other = await callAsRun(tool, const {
      'rig_id': 'pats-term',
      'argv': ['ls'],
    });
    expect(textOf(other), unknownRigRefusal('pats-term'));
    expect(rigs.execs, isEmpty);
  });

  test(
    "the port's refusal (a person's terminal, a held rig) comes through",
    () async {
      rigs.execResult = const RigExecResult.refused(
        "Programs run only in a Linux machine an agent opened. A person's "
        'terminal does not run them.',
      );
      final result = await callAsRun(tool, const {
        'rig_id': 'pats-term',
        'argv': ['ls'],
      }, person: 'pat');
      expect(result.isError, isTrue);
      expect(textOf(result), contains("person's terminal"));
    },
  );

  test('bad argv and timeouts are refused before anything runs', () async {
    for (final args in [
      {'rig_id': 'term'},
      {'rig_id': 'term', 'argv': 'ls -la'},
      {
        'rig_id': 'term',
        'argv': ['ls', 3],
      },
      {'rig_id': 'term', 'argv': <String>[]},
      {
        'rig_id': 'term',
        'argv': ['ls'],
        'timeout_seconds': 0,
      },
      {
        'rig_id': 'term',
        'argv': ['ls'],
        'timeout_seconds': 601,
      },
    ]) {
      final result = await callAsRun(tool, args);
      expect(result.isError, isTrue, reason: '$args');
    }
    expect(rigs.execs, isEmpty);
  });

  test('states the argv it runs', () {
    expect(
      tool.executedContent(const {
        'argv': ['make', 'test'],
      }),
      '["make","test"]',
    );
    expect(tool.executedContent(const {'argv': 'make'}), isNull);
    expect(
      tool.executedContent(const {
        'argv': [1, 2],
      }),
      isNull,
    );
    expect(tool.executedContent(const {}), isNull);
  });

  test('declares what a program in a machine can do', () {
    expect(tool.actionClasses, {
      ActionClass.enclosureControl,
      ActionClass.processSpawn,
      ActionClass.packageInstall,
      ActionClass.networkEgress,
    });
    expect(tool.requiresRunGrant, isTrue);
    expect(tool.resultNote, contains('64 KiB'));
  });
}
