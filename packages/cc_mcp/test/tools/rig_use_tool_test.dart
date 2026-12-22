import 'dart:convert';

import 'package:cc_domain/core/domain/ports/credential_broker_port.dart'
    show ForgeTokenScope;
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action_result.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_budget.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_status.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';
import 'package:test/test.dart';

import 'rig_tool_fakes.dart';

void main() {
  late FakeRigPort rigs;
  late ComputerUseTool tool;

  setUp(() {
    rigs = FakeRigPort();
    tool = ComputerUseTool(rigs: rigs);
  });

  test('missing workspace_id is refused', () async {
    final result = await tool.run({'action': 'screenshot'});
    expect(result.isError, isTrue);
    expect(result.content.first.text, contains('workspace_id'));
  });

  test('missing action is refused', () async {
    final result = await callAsRun(tool, const {});
    expect(result.isError, isTrue);
    expect(result.content.first.text, contains('action'));
  });

  test('invalid action is refused', () async {
    final result = await callAsRun(tool, const {'action': 'explode'});
    expect(result.isError, isTrue);
    expect(result.content.first.text, contains('action'));
  });

  test('an open it makes closes nothing to make room', () async {
    await callAsRun(tool, const {'action': 'screenshot'});
    expect(rigs.budgets.single, RigBudgetPolicy.refuse);
    expect(rigs.opened.single.openedByUserId, isNull);
    expect(rigs.opened.single.forgeTokenScope, ForgeTokenScope.read);
    expect(
      rigs.actors.single,
      const AgentPrincipal(conversationId: 'conv-1'),
    );
  });

  test('a full budget names only the idle machines of its own space', () async {
    rigs.openFails = RigBudgetFullException(
      wantedMb: 4096,
      committedMb: 12000,
      budgetMb: 14000,
      idleRigs: [
        testRig(id: 'idle-mine', workspaceId: 'ws1'),
        testRig(
          id: 'idle-other-space',
          workspaceId: 'ws1',
          conversationId: 'c2',
        ),
        testRig(id: 'idle-other-ws', workspaceId: 'ws2'),
      ],
    );
    final result = await callAsRun(tool, const {'action': 'screenshot'});
    expect(result.isError, isTrue);
    expect(textOf(result), contains('idle-mine'));
    expect(textOf(result), isNot(contains('idle-other-space')));
    expect(textOf(result), isNot(contains('idle-other-ws')));
    expect(textOf(result), contains('rig_close'));
    final structured = result.structured! as Map;
    expect(structured['kind'], RigBudgetFullException.kind);
    expect(structured['idle_rig_ids'], ['idle-mine']);
    expect(rigs.acted, isEmpty);
  });

  for (final (surface, deviceTool) in [
    (RigSurface.mobile, MobileUseTool(rigs: FakeRigPort())),
    (RigSurface.ios, IosUseTool(rigs: FakeRigPort())),
  ]) {
    test('${surface.wire} never opens a device itself', () async {
      final result = await callAsRun(deviceTool, const {
        'action': 'screenshot',
      });
      expect(result.isError, isTrue);
      expect(textOf(result), contains('rig_open_device'));
      expect(textOf(result), contains('"${surface.wire}"'));
    });
  }

  test('a device opened in the space is driven', () async {
    final port = FakeRigPort(
      rigs: [
        testRig(id: 'phone', workspaceId: 'ws1', surface: RigSurface.mobile),
      ],
    );
    final result = await callAsRun(MobileUseTool(rigs: port), const {
      'action': 'screenshot',
    });
    expect(result.isError, isFalse);
    expect(port.acted.single.rigId, 'phone');
    expect(port.opened, isEmpty);
  });

  test('the person a run acts for comes from its grant', () async {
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
    final forPat = await callAsRun(tool, const {
      'rig_id': 'pats',
      'action': 'screenshot',
    }, person: 'pat');
    expect(forPat.isError, isFalse);
    final forNobody = await callAsRun(tool, const {
      'rig_id': 'pats',
      'action': 'screenshot',
    });
    expect(textOf(forNobody), rigHolderOnlyRefusal);
    expect(rigs.acted, hasLength(1));
  });

  test('a person holding control blocks input through the port', () async {
    rigs.rigs.add(
      testRig(
        id: 'held',
        workspaceId: 'ws1',
        controller: const UserPrincipal('pat'),
        status: const RigReady(),
      ),
    );
    // The take-over rule is the port's (RigService.act); the tool passes its
    // refusal through.
    rigs.response = RigActionResult.error(
      'A person has taken control of this rig.',
    );
    final result = await callAsRun(tool, const {
      'rig_id': 'held',
      'action': 'left_click',
      'coordinate': [1, 1],
    });
    expect(result.isError, isTrue);
    expect(textOf(result), contains('taken control'));
  });

  test('a browser evaluate states its script; other actions state none', () {
    final browser = BrowserUseTool(rigs: rigs);
    expect(
      browser.executedContent(const {
        'action': 'evaluate',
        'script': 'document.title',
      }),
      'document.title',
    );
    expect(browser.executedContent(const {'action': 'screenshot'}), isNull);
    expect(browser.executedContent(const {'action': 'evaluate'}), isNull);
  });

  test('the browser schema offers the page verbs', () {
    final browser = BrowserUseTool(rigs: rigs);
    final props = browser.inputSchema['properties'] as Map;
    final verbs = (props['action'] as Map)['enum'] as List;
    expect(
      verbs,
      containsAll(['evaluate', 'tabs', 'network', 'cookies_clear']),
    );
    expect(props.keys, containsAll(['script', 'tab_id', 'limit']));
    expect(
      props.keys,
      contains('caller_conversation_id'),
    );
    expect(props.keys, isNot(contains('agent_id')));
  });

  group('rig_list', () {
    Future<List<Map<String, dynamic>>> listed(
      RigListTool list, {
      String? person,
      bool includeClosed = false,
    }) async {
      final result = await callAsRun(list, {
        'include_closed': includeClosed,
      }, person: person);
      expect(result.isError, isFalse, reason: textOf(result));
      final decoded = jsonDecode(textOf(result)) as Map<String, dynamic>;
      return [
        for (final r in decoded['rigs'] as List) r as Map<String, dynamic>,
      ];
    }

    test('says phase, lifetime, memory, control and ports', () async {
      final ports = FakeRigPorts()
        ..forwards['term'] = {
          3000: {
            'guest_port': 3000,
            'host_port': 43000,
            'lan_port': 51000,
            'origin': 'auto',
            'active': true,
            'process': 'node',
          },
        };
      rigs.rigs.addAll([
        testRig(
          id: 'term',
          workspaceId: 'ws1',
          spec: RigSpec.exec(conversationId: 'c1'),
          createdAt: DateTime.utc(2026, 1, 1, 10),
        ),
        testRig(
          id: 'held',
          workspaceId: 'ws1',
          surface: RigSurface.browser,
          controller: const UserPrincipal('quinn'),
          createdAt: DateTime.utc(2026, 1, 1, 11),
        ),
        testRig(
          id: 'gone',
          workspaceId: 'ws1',
          status: const RigClosed(RigCloseReason.idleTimeout),
        ),
      ]);
      final list = RigListTool(
        rigs: rigs,
        ports: ports,
        now: () => DateTime.utc(2026, 1, 1, 12),
      );
      final live = await listed(list);
      expect([for (final r in live) r['id']], ['term', 'held']);
      final term = live.first;
      expect(term['terminal'], isTrue);
      expect(term['phase'], 'ready');
      // An exec rig lives 8 hours; it opened 2 hours ago.
      expect(term['lifetime_left_seconds'], 6 * 3600);
      expect(term['memory_mb'], 512);
      expect(term['control'], 'none');
      final forward = (term['ports'] as List).single as Map;
      expect(forward['guest_port'], 3000);
      expect(forward['host_port'], 43000);
      expect(forward.containsKey('lan_port'), isFalse);
      final held = live.last;
      expect(held['control'], 'person');
      expect(held['control_by_your_person'], isFalse);
      expect(jsonEncode(held), isNot(contains('quinn')));
      expect(held['engine'], 'chromium');

      final all = await listed(list, includeClosed: true);
      final gone = all.firstWhere((r) => r['id'] == 'gone');
      expect(gone['phase'], 'closed');
      expect(gone['close_reason'], 'idleTimeout');
      expect(gone.containsKey('lifetime_left_seconds'), isFalse);
    });

    test('tells a run its own person holds control', () async {
      rigs.rigs.add(
        testRig(
          id: 'held',
          workspaceId: 'ws1',
          controller: const UserPrincipal('pat'),
        ),
      );
      final live = await listed(RigListTool(rigs: rigs), person: 'pat');
      expect(live.single['control_by_your_person'], isTrue);
    });

    test('names the agent holding control', () async {
      rigs.rigs.add(
        testRig(
          id: 'held',
          workspaceId: 'ws1',
          controller: const AgentPrincipal(conversationId: 'conv-2'),
        ),
      );
      final live = await listed(RigListTool(rigs: rigs));
      expect(live.single['control'], 'agent');
      expect(live.single['controlling_agent'], {
        'conversation_id': 'conv-2',
        'you': false,
      });
    });
  });
}
