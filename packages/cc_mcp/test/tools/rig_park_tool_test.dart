import 'dart:convert';

import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_park_tool.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';
import 'package:test/test.dart';

import 'rig_tool_fakes.dart';

void main() {
  late FakeRigPort rigs;
  late RigParkTool tool;

  setUp(() {
    rigs = FakeRigPort(
      rigs: [
        testRig(id: 'mine', workspaceId: 'ws1'),
        testRig(id: 'theirs', workspaceId: 'ws1', conversationId: 'c2'),
        testRig(
          id: 'pats',
          workspaceId: 'ws1',
          spec: RigSpec(
            surface: RigSurface.computer,
            conversationId: 'c1',
            openedByUserId: 'pat',
            egressAllowlist: const ['github.com'],
          ),
        ),
      ],
    );
    tool = RigParkTool(rigs: rigs);
  });

  test('parks a machine of its space', () async {
    final result = await callAsRun(tool, const {'rig_id': 'mine'});
    expect(result.isError, isFalse, reason: textOf(result));
    expect(jsonDecode(textOf(result)), {'rig_id': 'mine', 'phase': 'parked'});
    expect(rigs.parked, ['mine']);
  });

  test('a rig of another space answers like a missing one', () async {
    final result = await callAsRun(tool, const {'rig_id': 'theirs'});
    expect(textOf(result), unknownRigRefusal('theirs'));
    expect(rigs.parked, isEmpty);
  });

  test("someone else's machine is the holder's", () async {
    final result = await callAsRun(tool, const {'rig_id': 'pats'});
    expect(textOf(result), rigHolderOnlyRefusal);
    final forPat = await callAsRun(tool, const {
      'rig_id': 'pats',
    }, person: 'pat');
    expect(forPat.isError, isFalse);
  });

  test("the port's refusal (a person holding control) comes through", () async {
    rigs.parkRefusal = 'A person has taken control of this rig.';
    final result = await callAsRun(tool, const {'rig_id': 'mine'});
    expect(result.isError, isTrue);
    expect(textOf(result), contains('taken control'));
  });

  test('declares enclosure control only', () {
    expect(tool.actionClasses, {ActionClass.enclosureControl});
    expect(tool.requiresRunGrant, isTrue);
    expect(tool.resultNote, isNotNull);
    expect(tool.description, contains('frees no room'));
  });
}
