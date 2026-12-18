import 'dart:convert';

import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_ports_tool.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';
import 'package:test/test.dart';

import 'rig_tool_fakes.dart';

void main() {
  late FakeRigPort rigs;
  late FakeRigPorts ports;
  late RigPortsTool tool;

  setUp(() {
    rigs = FakeRigPort(
      rigs: [
        testRig(
          id: 'term',
          workspaceId: 'ws1',
          spec: RigSpec.exec(conversationId: 'c1'),
        ),
        testRig(
          id: 'theirs',
          workspaceId: 'ws1',
          spec: RigSpec.exec(conversationId: 'c2'),
          conversationId: 'c2',
        ),
        testRig(id: 'desk', workspaceId: 'ws1'),
      ],
    );
    ports = FakeRigPorts()
      ..forwards['term'] = {}
      ..forwards['theirs'] = {};
    tool = RigPortsTool(rigs: rigs, ports: ports);
  });

  Future<Map<String, dynamic>> ok(Map<String, dynamic> args) async {
    final result = await callAsRun(tool, args);
    expect(result.isError, isFalse, reason: textOf(result));
    return jsonDecode(textOf(result)) as Map<String, dynamic>;
  }

  Map<String, dynamic> onlyPort(Map<String, dynamic> out) =>
      (out['ports'] as List).single as Map<String, dynamic>;

  test('adds, names, lists and removes a forward', () async {
    var out = await ok(const {'rig_id': 'term', 'op': 'add', 'port': 3000});
    expect(onlyPort(out)['guest_port'], 3000);
    out = await ok(const {
      'rig_id': 'term',
      'op': 'set_domain',
      'port': 3000,
      'domain': 'myapp.test',
    });
    expect(onlyPort(out)['domain'], 'myapp.test');
    out = await ok(const {'rig_id': 'term'});
    expect(onlyPort(out)['host_port'], 43000);
    out = await ok(const {'rig_id': 'term', 'op': 'remove', 'port': 3000});
    expect(out['ports'], isEmpty);
  });

  test('a bad domain is refused with the reason', () async {
    await ok(const {'rig_id': 'term', 'op': 'add', 'port': 3000});
    final result = await callAsRun(tool, const {
      'rig_id': 'term',
      'op': 'set_domain',
      'port': 3000,
      'domain': 'evil.com',
    });
    expect(result.isError, isTrue);
    expect(textOf(result), contains('.test'));
  });

  test('a rig of another space answers like a missing one', () async {
    final result = await callAsRun(tool, const {
      'rig_id': 'theirs',
      'op': 'add',
      'port': 3000,
    });
    expect(textOf(result), unknownRigRefusal('theirs'));
    expect(ports.forwards['theirs'], isEmpty);
  });

  test('a machine that forwards nothing says so', () async {
    final listed = await callAsRun(tool, const {'rig_id': 'desk'});
    expect(listed.isError, isTrue);
    final added = await callAsRun(tool, const {
      'rig_id': 'desk',
      'op': 'add',
      'port': 80,
    });
    expect(added.isError, isTrue);
    expect(textOf(added), contains('not changed'));
  });

  test('ports and ops are validated', () async {
    for (final args in [
      {'rig_id': 'term', 'op': 'add'},
      {'rig_id': 'term', 'op': 'add', 'port': 70000},
      {'rig_id': 'term', 'op': 'expose_lan', 'port': 80},
    ]) {
      expect((await callAsRun(tool, args)).isError, isTrue, reason: '$args');
    }
  });

  test('declares what forwarding a port does', () {
    expect(tool.actionClasses, {
      ActionClass.enclosureControl,
      ActionClass.networkEgress,
    });
    final ops = (tool.inputSchema['properties'] as Map)['op'] as Map;
    expect(ops['enum'], isNot(contains('set_lan')));
    expect(tool.requiresRunGrant, isTrue);
    expect(tool.resultNote, isNotNull);
  });

  test("someone else's terminal is not this run's to see", () async {
    rigs.rigs.add(
      testRig(
        id: 'pats-term',
        workspaceId: 'ws1',
        spec: RigSpec.exec(conversationId: 'c1', openedByUserId: 'pat'),
      ),
    );
    ports.forwards['pats-term'] = {};
    final refused = await callAsRun(tool, const {
      'rig_id': 'pats-term',
      'op': 'add',
      'port': 3000,
    });
    expect(textOf(refused), unknownRigRefusal('pats-term'));
    expect(ports.forwards['pats-term'], isEmpty);
    final forPat = await callAsRun(tool, const {
      'rig_id': 'pats-term',
      'op': 'add',
      'port': 3000,
    }, person: 'pat');
    expect(forPat.isError, isFalse, reason: textOf(forPat));
  });

  test(
    'a person holding control keeps the forwards; listing still works',
    () async {
      rigs.rigs.add(
        testRig(
          id: 'held',
          workspaceId: 'ws1',
          spec: RigSpec.exec(conversationId: 'c1'),
          controller: const UserPrincipal('pat'),
        ),
      );
      ports.forwards['held'] = {};
      final add = await callAsRun(tool, const {
        'rig_id': 'held',
        'op': 'add',
        'port': 3000,
      });
      expect(textOf(add), kRigPortsHeldRefusal);
      expect(ports.forwards['held'], isEmpty);
      final list = await callAsRun(tool, const {'rig_id': 'held'});
      expect(list.isError, isFalse);
    },
  );
}
