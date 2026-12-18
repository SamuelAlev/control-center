import 'dart:convert';

import 'package:cc_domain/features/rigs/domain/value_objects/rig_budget.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_open_device_tool.dart';
import 'package:test/test.dart';

import 'rig_tool_fakes.dart';

void main() {
  late FakeRigPort rigs;
  late RigOpenDeviceTool tool;

  setUp(() {
    rigs = FakeRigPort();
    tool = RigOpenDeviceTool(rigs: rigs);
  });

  test('opens an iOS Simulator in the run space', () async {
    final result = await callAsRun(tool, const {
      'surface': 'ios',
      'space_id': 'elsewhere',
    });
    expect(result.isError, isFalse, reason: textOf(result));
    final spec = rigs.opened.single;
    expect(spec.surface, RigSurface.ios);
    expect(spec.conversationId, 'c1');
    expect(spec.slotId, isNull);
    expect(rigs.budgets.single, RigBudgetPolicy.refuse);
    final out = jsonDecode(textOf(result)) as Map;
    expect(out['surface'], 'ios');
    expect(out['reused'], isFalse);
  });

  test('reuses the device the space already has', () async {
    rigs.rigs.add(
      testRig(id: 'phone', workspaceId: 'ws1', surface: RigSurface.mobile),
    );
    final result = await callAsRun(tool, const {'surface': 'mobile'});
    expect((jsonDecode(textOf(result)) as Map)['rig_id'], 'phone');
    expect(rigs.opened, isEmpty);
  });

  test("another space's device is not reused", () async {
    rigs.rigs.add(
      testRig(
        id: 'their-phone',
        workspaceId: 'ws1',
        surface: RigSurface.mobile,
        conversationId: 'c2',
      ),
    );
    final result = await callAsRun(tool, const {'surface': 'mobile'});
    expect((jsonDecode(textOf(result)) as Map)['rig_id'], isNot('their-phone'));
  });

  test('a host without the simulator says why', () async {
    rigs.openFails = StateError('iOS Simulator is not configured.');
    final result = await callAsRun(tool, const {'surface': 'ios'});
    expect(result.isError, isTrue);
    expect(textOf(result), contains('not configured'));
  });

  test('only devices', () async {
    final result = await callAsRun(tool, const {'surface': 'computer'});
    expect(result.isError, isTrue);
    expect(textOf(result), contains('rig_open'));
    expect(rigs.opened, isEmpty);
  });

  test('opening a device is host execution', () {
    expect(tool.actionClasses, contains(ActionClass.hostExecution));
    expect(tool.actionClasses, contains(ActionClass.enclosureControl));
    expect(tool.executedContent(const {'surface': 'ios'}), isNull);
    expect(tool.requiresRunGrant, isTrue);
    expect(tool.resultNote, isNotNull);
  });

  test("a device carrying someone else's credentials is not reused", () async {
    rigs.rigs.add(
      testRig(
        id: 'pats-phone',
        workspaceId: 'ws1',
        surface: RigSurface.mobile,
        spec: RigSpec(
          surface: RigSurface.mobile,
          conversationId: 'c1',
          openedByUserId: 'pat',
          egressAllowlist: const ['github.com'],
        ),
      ),
    );
    final forNobody = await callAsRun(tool, const {'surface': 'mobile'});
    expect(
      (jsonDecode(textOf(forNobody)) as Map)['rig_id'],
      isNot('pats-phone'),
    );
    expect(rigs.opened, hasLength(1));
    expect(rigs.opened.single.openedByUserId, isNull);
  });

  test('a full budget is refused, not made room for', () async {
    rigs.openFails = RigBudgetFullException(
      wantedMb: 4096,
      committedMb: 15000,
      budgetMb: 16000,
      idleRigs: [testRig(id: 'old-desk', workspaceId: 'ws1')],
    );
    final result = await callAsRun(tool, const {'surface': 'ios'});
    expect(result.isError, isTrue);
    expect(textOf(result), contains('old-desk'));
    expect((result.structured! as Map)['kind'], 'rig_budget_full');
  });
}
