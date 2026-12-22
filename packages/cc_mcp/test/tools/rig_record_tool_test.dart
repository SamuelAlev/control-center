import 'dart:async';

import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/browser_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action_result.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/mcp_scoped_tool.dart';
import 'package:cc_mcp/src/tools/rig_record_tool.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';
import 'package:test/test.dart';

import 'rig_tool_fakes.dart';

void main() {
  late FakeRigPort rigs;
  late RigRecordTool tool;

  setUp(() {
    rigs = FakeRigPort(
      rigs: [
        testRig(id: 'web', workspaceId: 'ws1', surface: RigSurface.browser),
        testRig(id: 'theirs', workspaceId: 'ws1', conversationId: 'c2'),
        testRig(
          id: 'term',
          workspaceId: 'ws1',
          spec: RigSpec.exec(conversationId: 'c1'),
        ),
      ],
    );
    rigs.response = const RigActionResult(
      text: 'shot',
      imageBase64: 'aW1n',
      imageMediaType: 'image/jpeg',
    );
    tool = RigRecordTool(rigs: rigs);
  });

  test('takes the frames it was asked for, as images', () async {
    final result = await callAsRun(tool, const {
      'rig_id': 'web',
      'frames': 3,
      'interval_ms': 250,
    });
    expect(result.isError, isFalse, reason: textOf(result));
    expect(result.content.where((c) => c.type == 'image'), hasLength(3));
    expect(rigs.acted, hasLength(3));
    expect(rigs.acted.every((a) => a.action is BrowserScreenshot), isTrue);
    expect(textOf(result), contains('3 frames'));
  });

  test('bounds the frames and the span', () async {
    for (final args in [
      {'rig_id': 'web', 'frames': 21},
      {'rig_id': 'web', 'frames': 1},
      {'rig_id': 'web', 'frames': 20, 'interval_ms': 2000},
      {'rig_id': 'web', 'interval_ms': 100},
    ]) {
      expect((await callAsRun(tool, args)).isError, isTrue, reason: '$args');
    }
    expect(rigs.acted, isEmpty);
  });

  test('stops when the caller stops waiting', () async {
    final stop = Completer<void>();
    final scopeArgs = {'rig_id': 'web', 'frames': 10, 'interval_ms': 250};
    final pending = tool.callScoped(
      {
        'workspace_id': 'ws1',
        'space_id': 'c1',
        McpCallScope.callerConversationKey: 'conv-1',
        ...scopeArgs,
      },
      const McpCallContext(),
      abandoned: stop.future,
    );
    await Future<void>.delayed(const Duration(milliseconds: 300));
    stop.complete();
    final result = await pending;
    expect(rigs.acted.length, lessThan(10));
    expect(textOf(result), contains('stopped early'));
  });

  test('a rig of another space answers like a missing one', () async {
    final result = await callAsRun(tool, const {'rig_id': 'theirs'});
    expect(textOf(result), unknownRigRefusal('theirs'));
  });

  test('a terminal has no screen', () async {
    final result = await callAsRun(tool, const {'rig_id': 'term'});
    expect(result.isError, isTrue);
    expect(textOf(result), contains('no screen'));
  });

  test('a failing first screenshot is the answer', () async {
    rigs.response = RigActionResult.error('The rig is gone.');
    final result = await callAsRun(tool, const {'rig_id': 'web'});
    expect(result.isError, isTrue);
    expect(textOf(result), 'The rig is gone.');
  });

  test('declares enclosure control only', () {
    expect(tool.actionClasses, {ActionClass.enclosureControl});
    expect(tool.requiresRunGrant, isTrue);
    expect(tool.resultNote, isNotNull);
  });

  test("someone else's screen is the holder's", () async {
    rigs.rigs.add(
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
    );
    expect(
      textOf(await callAsRun(tool, const {'rig_id': 'pats', 'frames': 2})),
      rigHolderOnlyRefusal,
    );
    expect(rigs.acted, isEmpty);
    final forPat = await callAsRun(tool, const {
      'rig_id': 'pats',
      'frames': 2,
      'interval_ms': 250,
    }, person: 'pat');
    expect(forPat.isError, isFalse, reason: textOf(forPat));
    expect(rigs.acted, hasLength(2));
  });
}
