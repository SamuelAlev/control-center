import 'dart:convert';

import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_status.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_resume_tool.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';
import 'package:test/test.dart';

import 'rig_tool_fakes.dart';

void main() {
  late FakeRigPort rigs;
  late RigResumeTool tool;

  setUp(() {
    rigs = FakeRigPort(
      rigs: [
        testRig(id: 'mine', workspaceId: 'ws1', status: const RigParked()),
        testRig(id: 'theirs', workspaceId: 'ws2', status: const RigParked()),
      ],
    );
    tool = RigResumeTool(rigs: rigs);
  });

  test('wakes a parked machine of its space', () async {
    final result = await callAsRun(tool, const {'rig_id': 'mine'});
    expect(jsonDecode(textOf(result)), {'rig_id': 'mine', 'phase': 'ready'});
    expect(rigs.resumed, ['mine']);
  });

  test('a rig of another workspace answers like a missing one', () async {
    final result = await callAsRun(tool, const {'rig_id': 'theirs'});
    expect(textOf(result), unknownRigRefusal('theirs'));
    expect(rigs.resumed, isEmpty);
  });

  test("an environment's stopped machine is refused by the port", () async {
    rigs.parkRefusal = 'This machine was stopped with its environment.';
    final result = await callAsRun(tool, const {'rig_id': 'mine'});
    expect(result.isError, isTrue);
    expect(textOf(result), contains('environment'));
  });

  test('a rig_id is required', () async {
    final result = await callAsRun(tool, const {});
    expect(result.isError, isTrue);
    expect(textOf(result), contains('rig_id'));
  });

  test('declares enclosure control only', () {
    expect(tool.actionClasses, {ActionClass.enclosureControl});
    expect(tool.requiresRunGrant, isTrue);
    expect(tool.resultNote, isNotNull);
  });

  test(
    'a rig of another space of the workspace answers like a missing one',
    () async {
      rigs.rigs.add(
        testRig(
          id: 'next-door',
          workspaceId: 'ws1',
          conversationId: 'c2',
          status: const RigParked(),
        ),
      );
      final result = await callAsRun(tool, const {'rig_id': 'next-door'});
      expect(textOf(result), unknownRigRefusal('next-door'));
      expect(rigs.resumed, isEmpty);
    },
  );

  test("someone else's machine is the holder's", () async {
    rigs.rigs.add(
      testRig(
        id: 'pats',
        workspaceId: 'ws1',
        status: const RigParked(),
        spec: RigSpec(
          surface: RigSurface.computer,
          conversationId: 'c1',
          openedByUserId: 'pat',
          egressAllowlist: const ['github.com'],
        ),
      ),
    );
    expect(
      textOf(await callAsRun(tool, const {'rig_id': 'pats'})),
      rigHolderOnlyRefusal,
    );
    expect(
      textOf(await callAsRun(tool, const {'rig_id': 'pats'}, person: 'quinn')),
      rigHolderOnlyRefusal,
    );
    expect(rigs.resumed, isEmpty);
    final forPat = await callAsRun(tool, const {
      'rig_id': 'pats',
    }, person: 'pat');
    expect(forPat.isError, isFalse);
    expect(rigs.resumed, ['pats']);
  });
}
