import 'dart:convert';

import 'package:cc_domain/cc_domain.dart' show JsonRpcRequest;
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/mcp/domain/services/mcp_tool_registry.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/ios_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/mobile_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_action_result.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_status.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/mcp_tool_dispatcher.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';
import 'package:test/test.dart';

import 'tools/rig_tool_fakes.dart';

void main() {
  group('argument validation', () {
    test('workspace_id is required', () async {
      final port = FakeRigPort();
      final result = await ComputerUseTool(
        rigs: port,
      ).call({'action': 'screenshot'});
      expect(result.isError, isTrue);
      expect(result.content.first.text, contains('workspace_id'));
      expect(
        port.acted,
        isEmpty,
        reason: 'Nothing may reach a machine before the scope is known.',
      );
    });

    test('a malformed action is refused with a usable message', () async {
      final port = FakeRigPort();
      final result = await ComputerUseTool(rigs: port).call({
        'workspace_id': 'ws1',
        ..._caller,
        'space_id': 'c1',
        'action': 'mouse_move',
      });
      expect(result.isError, isTrue);
      expect(result.content.first.text, contains('coordinate'));
      expect(port.acted, isEmpty);
    });
  });

  group('workspace isolation', () {
    test('a rig in another workspace reads as absent', () async {
      final port = FakeRigPort(
        rigs: [testRig(id: 'r1', workspaceId: 'other')],
      );
      final result = await ComputerUseTool(rigs: port).call({
        'workspace_id': 'ws1',
        ..._caller,
        'space_id': 'c1',
        'rig_id': 'r1',
        'action': 'screenshot',
      });
      expect(result.isError, isTrue);
      expect(
        result.content.first.text,
        contains('No rig "r1" in this workspace'),
        reason:
            'Distinguishing "forbidden" from "absent" would confirm the id '
            'exists somewhere.',
      );
      expect(port.acted, isEmpty);
    });

    test('rig_list only sees its own workspace', () async {
      final port = FakeRigPort(
        rigs: [
          testRig(id: 'mine', workspaceId: 'ws1'),
          testRig(id: 'theirs', workspaceId: 'ws2'),
        ],
      );
      final result = await RigListTool(
        rigs: port,
      ).call({'workspace_id': 'ws1', ..._caller, 'space_id': 'c1'});
      final decoded =
          jsonDecode(result.content.first.text) as Map<String, dynamic>;
      final ids = [for (final r in decoded['rigs'] as List) (r as Map)['id']];
      expect(ids, ['mine']);
    });

    test('rig_close refuses a foreign rig', () async {
      final port = FakeRigPort(
        rigs: [testRig(id: 'r1', workspaceId: 'other')],
      );
      final result = await RigCloseTool(rigs: port).call({
        'workspace_id': 'ws1',
        ..._caller,
        'space_id': 'c1',
        'rig_id': 'r1',
      });
      expect(result.isError, isTrue);
      expect(await port.get('other', 'r1'), isNotNull);
    });
  });

  group('surface matching', () {
    test('a tool refuses a rig of the wrong surface', () async {
      final port = FakeRigPort(
        rigs: [
          testRig(id: 'r1', workspaceId: 'ws1', surface: RigSurface.browser),
        ],
      );
      final result = await ComputerUseTool(rigs: port).call({
        'workspace_id': 'ws1',
        ..._caller,
        'space_id': 'c1',
        'rig_id': 'r1',
        'action': 'screenshot',
      });
      expect(result.isError, isTrue);
      expect(result.content.first.text, contains('browser rig'));
    });

    test('a space reuses its existing rig', () async {
      final port = FakeRigPort(
        rigs: [testRig(id: 'r1', workspaceId: 'ws1', conversationId: 'c1')],
      );
      await ComputerUseTool(rigs: port).call({
        'workspace_id': 'ws1',
        ..._caller,
        'space_id': 'c1',
        'action': 'screenshot',
      });
      expect(
        port.opened,
        isEmpty,
        reason: 'A second call must not boot a second copy of the machine.',
      );
      expect(port.acted.single.rigId, 'r1');
    });

    test('a space with no rig gets one opened', () async {
      final port = FakeRigPort();
      await BrowserUseTool(rigs: port).call({
        'workspace_id': 'ws1',
        ..._caller,
        'space_id': 'c1',
        'action': 'screenshot',
      });
      expect(port.opened.single.surface, RigSurface.browser);
      expect(port.opened.single.conversationId, 'c1');
    });

    test(
      'iOS reuses the default space simulator and preserves action types',
      () async {
        final port = FakeRigPort(
          rigs: [
            testRig(
              id: 'ios-1',
              workspaceId: 'ws1',
              surface: RigSurface.ios,
              conversationId: 'c1',
            ),
          ],
        );
        final tool = IosUseTool(rigs: port);
        final calls = <Map<String, dynamic>>[
          {
            'action': 'tap',
            'coordinate': [10, 20],
          },
          {
            'action': 'swipe',
            'from': [10, 20],
            'to': [30, 40],
            'duration_ms': 250,
          },
          {'action': 'type', 'text': 'hello'},
          {
            'action': 'key',
            'key': 'enter',
            'modifiers': ['command'],
          },
          {'action': 'home'},
          {'action': 'lock'},
          {'action': 'unlock'},
          {'action': 'screenshot'},
          {'action': 'ui_dump'},
          {'action': 'install_app', 'path': '/workspace/App.app'},
          {'action': 'start_app', 'bundle_id': 'com.example.app'},
          {'action': 'stop_app', 'bundle_id': 'com.example.app'},
          {'action': 'uninstall_app', 'bundle_id': 'com.example.app'},
          {'action': 'open_url', 'url': 'my-app://debug'},
          {
            'action': 'spawn',
            'argv': ['log', 'show', '--last', '1m'],
          },
        ];
        for (final call in calls) {
          final result = await tool.call({
            'workspace_id': 'ws1',
            ..._caller,
            'space_id': 'c1',
            ...call,
          });
          expect(result.isError, isFalse, reason: '$call');
        }
        expect(port.opened, isEmpty);
        expect(port.acted, hasLength(calls.length));
        expect(port.acted.every((entry) => entry.action is IosAction), isTrue);
      },
    );

    test('Android exposes the full developer-control vocabulary', () async {
      final port = FakeRigPort(
        rigs: [
          testRig(
            id: 'android-1',
            workspaceId: 'ws1',
            surface: RigSurface.mobile,
            conversationId: 'c1',
          ),
        ],
      );
      final tool = MobileUseTool(rigs: port);
      final calls = <Map<String, dynamic>>[
        {
          'action': 'tap',
          'coordinate': [10, 20],
        },
        {'action': 'install_apk', 'path': '/workspace/App.apk'},
        {'action': 'start_app', 'package': 'com.example.app'},
        {'action': 'stop_app', 'package': 'com.example.app'},
        {'action': 'clear_app_data', 'package': 'com.example.app'},
        {'action': 'uninstall_app', 'package': 'com.example.app'},
        {'action': 'open_url', 'url': 'my-app://debug'},
        {
          'action': 'shell',
          'argv': ['logcat', '-d', '-t', '50'],
        },
      ];
      for (final call in calls) {
        final result = await tool.call({
          'workspace_id': 'ws1',
          ..._caller,
          'space_id': 'c1',
          ...call,
        });
        expect(result.isError, isFalse, reason: '$call');
      }
      expect(port.opened, isEmpty);
      expect(port.acted, hasLength(calls.length));
      expect(port.acted.every((entry) => entry.action is MobileAction), isTrue);
    });
  });

  group('results', () {
    test('an image comes back as an image content piece', () async {
      final port =
          FakeRigPort(
              rigs: [testRig(id: 'r1', workspaceId: 'ws1')],
            )
            ..response = const RigActionResult(
              text: 'the desktop',
              imageBase64: 'QUJD',
              imageMediaType: 'image/jpeg',
            );
      final result = await ComputerUseTool(rigs: port).call({
        'workspace_id': 'ws1',
        ..._caller,
        'space_id': 'c1',
        'rig_id': 'r1',
        'action': 'screenshot',
      });
      expect(result.isError, isFalse);
      final imagePiece = result.content.firstWhere((c) => c.isImage);
      expect(imagePiece.data, 'QUJD');
      expect(imagePiece.mimeType, 'image/jpeg');
      // Text stays present: an image with no words is unreadable to a
      // text-only provider and worthless after compaction sheds the frame.
      expect(result.content.first.text, contains('the desktop'));
    });

    test('a take-over refusal is surfaced verbatim', () async {
      final port =
          FakeRigPort(
              rigs: [testRig(id: 'r1', workspaceId: 'ws1')],
            )
            ..response = RigActionResult.error(
              'A person has taken control of this rig.',
            );
      final result = await ComputerUseTool(rigs: port).call({
        'workspace_id': 'ws1',
        ..._caller,
        'space_id': 'c1',
        'rig_id': 'r1',
        'action': 'left_click',
      });
      expect(result.isError, isTrue);
      expect(result.content.first.text, contains('taken control'));
    });

    test('a still-provisioning rig says so instead of acting', () async {
      final port = FakeRigPort(
        rigs: [
          testRig(
            id: 'r1',
            workspaceId: 'ws1',
            status: const RigProvisioning(step: 'Creating the disk overlay'),
          ),
        ],
      );
      final result = await ComputerUseTool(rigs: port).call({
        'workspace_id': 'ws1',
        ..._caller,
        'space_id': 'c1',
        'rig_id': 'r1',
        'action': 'left_click',
      });
      expect(result.isError, isTrue);
      expect(result.content.first.text, contains('Creating the disk overlay'));
      expect(
        port.acted,
        isEmpty,
        reason: 'A click into a booting machine lands nowhere.',
      );
    });

    test('a failed rig reports why', () async {
      final port = FakeRigPort(
        rigs: [
          testRig(
            id: 'r1',
            workspaceId: 'ws1',
            status: const RigFailed('QEMU exited immediately'),
          ),
        ],
      );
      final result = await ComputerUseTool(rigs: port).call({
        'workspace_id': 'ws1',
        ..._caller,
        'space_id': 'c1',
        'rig_id': 'r1',
        'action': 'screenshot',
      });
      expect(result.content.first.text, contains('QEMU exited immediately'));
    });
  });

  group('a run reaches only the rigs of its own space', () {
    late FakeRigPort port;
    late McpToolDispatcher dispatcher;

    // Space A's run, as its lease attests it. The model's arguments name
    // space B; the grant wins.
    const runOfA = McpCallScope(
      workspaceId: 'ws1',
      conversationId: 'conv-a',
      runRole: RunRole.agent,
      spaceId: 'space-a',
      attested: true,
    );

    setUp(() {
      port = FakeRigPort(
        rigs: [
          testRig(id: 'rig-a', workspaceId: 'ws1', conversationId: 'space-a'),
          testRig(id: 'rig-b', workspaceId: 'ws1', conversationId: 'space-b'),
          // Bound to no space: opened by a person, never by this run (a run
          // opens rigs only in the space its grant names).
          testRig(id: 'rig-loose', workspaceId: 'ws1', conversationId: null),
        ],
      );
      dispatcher = McpToolDispatcher(
        registry: McpToolRegistry([
          ComputerUseTool(rigs: port),
          BrowserUseTool(rigs: port),
          RigListTool(rigs: port),
          RigCloseTool(rigs: port),
        ]),
      );
    });

    Future<Map<String, dynamic>> callTool(
      String name,
      Map<String, dynamic> arguments, {
      McpCallScope? scope = runOfA,
    }) async {
      final response = await dispatcher.handleScopedRequest(
        JsonRpcRequest(
          method: 'tools/call',
          params: {'name': name, 'arguments': arguments},
          id: 1,
        ),
        scope: scope,
      );
      return response['result'] as Map<String, dynamic>;
    }

    String textOf(Map<String, dynamic> result) =>
        ((result['content'] as List).first as Map)['text'] as String;

    test('rig_list shows only the run\'s space', () async {
      final result = await callTool('rig_list', {
        'workspace_id': 'ws1',
        ..._caller,
        'space_id': 'space-b',
        'include_closed': true,
      });
      final decoded = jsonDecode(textOf(result)) as Map<String, dynamic>;
      final ids = [for (final r in decoded['rigs'] as List) (r as Map)['id']];
      expect(ids, ['rig-a']);
    });

    for (final foreign in ['rig-b', 'rig-loose', 'rig-missing']) {
      test('$foreign answers like a rig that does not exist', () async {
        final result = await callTool('computer_use', {
          'workspace_id': 'ws1',
          ..._caller,
          'space_id': 'space-b',
          'rig_id': foreign,
          'action': 'screenshot',
        });
        expect(result['isError'], isTrue);
        expect(textOf(result), 'No rig "$foreign" in this workspace.');
        expect(port.acted, isEmpty);
        expect(port.opened, isEmpty);

        final closed = await callTool('rig_close', {
          'workspace_id': 'ws1',
          ..._caller,
          'space_id': 'space-b',
          'rig_id': foreign,
        });
        expect(closed['isError'], isTrue);
        expect(textOf(closed), 'No rig "$foreign" in this workspace.');
      });
    }

    test('a rig of another space survives a close aimed at it', () async {
      await callTool('rig_close', {
        'workspace_id': 'ws1',
        ..._caller,
        'rig_id': 'rig-b',
      });
      await callTool('rig_close', {
        'workspace_id': 'ws1',
        ..._caller,
        'rig_id': 'rig-loose',
      });
      expect(await port.get('ws1', 'rig-b'), isNotNull);
      expect(await port.get('ws1', 'rig-loose'), isNotNull);
    });

    test('its own rig is driven and closed as before', () async {
      final acted = await callTool('computer_use', {
        'workspace_id': 'ws1',
        ..._caller,
        'rig_id': 'rig-a',
        'action': 'screenshot',
      });
      expect(acted['isError'], isNot(isTrue));
      expect(port.acted.single.rigId, 'rig-a');

      final closed = await callTool('rig_close', {
        'workspace_id': 'ws1',
        ..._caller,
        'rig_id': 'rig-a',
      });
      expect(closed['isError'], isNot(isTrue));
      expect(await port.get('ws1', 'rig-a'), isNull);
    });

    test(
      'a rig it opens belongs to its own space, whatever it names',
      () async {
        await callTool('browser_use', {
          'workspace_id': 'ws1',
          ..._caller,
          'space_id': 'space-b',
          'action': 'screenshot',
        });
        expect(port.opened.single.conversationId, 'space-a');
      },
    );

    test('no rig tool answers a caller that is not a run', () async {
      for (final name in ['computer_use', 'rig_list', 'rig_close']) {
        final result = await callTool(name, {
          'workspace_id': 'ws1',
          ..._caller,
          'space_id': 'space-a',
          'rig_id': 'rig-a',
          'action': 'screenshot',
        }, scope: const McpCallScope(workspaceId: 'ws1', spaceId: 'space-a'));
        expect(result['isError'], isTrue, reason: name);
      }
      expect(port.acted, isEmpty);
      expect(await port.get('ws1', 'rig-a'), isNotNull);
    });
  });

  group("a machine carrying a person's credentials", () {
    late FakeRigPort port;
    late String? person;
    late McpToolDispatcher dispatcher;

    // The run's grant names the person it acts for; nothing the model sends
    // can change it.
    McpCallScope run() => McpCallScope(
      workspaceId: 'ws1',
      runRole: RunRole.agent,
      conversationId: 'conv-a',
      spaceId: 'space-a',
      attested: true,
      actingUserId: person,
    );

    setUp(() {
      person = 'pat';
      port = FakeRigPort(
        rigs: [
          // pat's terminal machine.
          testRig(
            id: 'rig-term',
            workspaceId: 'ws1',
            spec: RigSpec.exec(
              conversationId: 'space-a',
              openedByUserId: 'pat',
            ),
            conversationId: 'space-a',
          ),
          // A browser pat opened whose egress reaches a forge.
          testRig(
            id: 'rig-cred',
            workspaceId: 'ws1',
            surface: RigSurface.browser,
            spec: RigSpec(
              surface: RigSurface.browser,
              conversationId: 'space-a',
              openedByUserId: 'pat',
              egressAllowlist: const ['github.com'],
            ),
            conversationId: 'space-a',
          ),
          // The space's own browser: nobody's credentials.
          testRig(
            id: 'rig-plain',
            workspaceId: 'ws1',
            surface: RigSurface.browser,
            spec: RigSpec(
              surface: RigSurface.browser,
              conversationId: 'space-a',
              openedByUserId: 'pat',
            ),
            conversationId: 'space-a',
          ),
        ],
      );
      dispatcher = McpToolDispatcher(
        registry: McpToolRegistry([
          ComputerUseTool(rigs: port),
          BrowserUseTool(rigs: port),
          RigListTool(rigs: port),
          RigCloseTool(rigs: port),
        ]),
      );
    });

    Future<Map<String, dynamic>> callTool(
      String name,
      Map<String, dynamic> arguments,
    ) async {
      final response = await dispatcher.handleScopedRequest(
        JsonRpcRequest(
          method: 'tools/call',
          params: {
            'name': name,
            'arguments': {'workspace_id': 'ws1', ...arguments},
          },
          id: 1,
        ),
        scope: run(),
      );
      return response['result'] as Map<String, dynamic>;
    }

    String textOf(Map<String, dynamic> result) =>
        ((result['content'] as List).first as Map)['text'] as String;

    Future<List<Object?>> listed() async {
      final result = await callTool('rig_list', const {});
      final decoded = jsonDecode(textOf(result)) as Map<String, dynamic>;
      return [for (final r in decoded['rigs'] as List) (r as Map)['id']];
    }

    test('a run acting for its holder sees and drives it', () async {
      expect(await listed(), ['rig-term', 'rig-cred', 'rig-plain']);
      for (final (tool, rig) in [
        ('computer_use', 'rig-term'),
        ('browser_use', 'rig-cred'),
      ]) {
        final result = await callTool(tool, {
          'rig_id': rig,
          'action': 'screenshot',
        });
        expect(result['isError'], isNot(isTrue), reason: rig);
      }
      expect([for (final a in port.acted) a.rigId], ['rig-term', 'rig-cred']);
    });

    for (final (label, who) in [('somebody else', 'quinn'), ('nobody', null)]) {
      test('a run acting for $label neither drives it nor finds the '
          'terminal', () async {
        person = who;
        expect(await listed(), ['rig-cred', 'rig-plain']);

        final term = await callTool('computer_use', {
          'rig_id': 'rig-term',
          'action': 'screenshot',
        });
        expect(textOf(term), 'No rig "rig-term" in this workspace.');
        final closeTerm = await callTool('rig_close', {'rig_id': 'rig-term'});
        expect(textOf(closeTerm), 'No rig "rig-term" in this workspace.');

        final cred = await callTool('browser_use', {
          'rig_id': 'rig-cred',
          'action': 'screenshot',
        });
        expect(cred['isError'], isTrue);
        expect(textOf(cred), rigHolderOnlyRefusal);
        final closeCred = await callTool('rig_close', {'rig_id': 'rig-cred'});
        expect(textOf(closeCred), rigHolderOnlyRefusal);

        expect(port.acted, isEmpty);
        expect(await port.get('ws1', 'rig-term'), isNotNull);
        expect(await port.get('ws1', 'rig-cred'), isNotNull);

        // The space's own machine keeps the space rule.
        final plain = await callTool('browser_use', {
          'rig_id': 'rig-plain',
          'action': 'screenshot',
        });
        expect(plain['isError'], isNot(isTrue));
        expect(port.acted.single.rigId, 'rig-plain');
      });
    }
  });

  group('declared effects', () {
    test('the use tools declare enclosure control', () {
      final port = FakeRigPort();
      for (final tool in [
        ComputerUseTool(rigs: port),
        BrowserUseTool(rigs: port),
        MobileUseTool(rigs: port),
        IosUseTool(rigs: port),
      ]) {
        expect(tool.actionClasses, contains(ActionClass.enclosureControl));
        expect(tool.actionClasses, contains(ActionClass.processSpawn));
        expect(tool.actionClasses, contains(ActionClass.networkEgress));
      }
      expect(
        IosUseTool(rigs: port).actionClasses,
        contains(ActionClass.packageInstall),
      );
      expect(
        MobileUseTool(rigs: port).actionClasses,
        contains(ActionClass.packageInstall),
      );
    });

    test('listing rigs is effect-free but closing one is not', () {
      final port = FakeRigPort();
      expect(RigListTool(rigs: port).actionClasses, isEmpty);
      expect(
        RigCloseTool(rigs: port).actionClasses,
        contains(ActionClass.enclosureControl),
      );
    });

    test('every use tool requires workspace_id in its schema', () {
      final port = FakeRigPort();
      for (final tool in [
        ComputerUseTool(rigs: port),
        BrowserUseTool(rigs: port),
        MobileUseTool(rigs: port),
        IosUseTool(rigs: port),
        RigListTool(rigs: port),
        RigCloseTool(rigs: port),
      ]) {
        expect(
          tool.inputSchema['required'],
          contains('workspace_id'),
          reason: '${tool.name} must be workspace-scoped at the schema level.',
        );
      }
    });
  });
}

/// The calling run's identity a direct call carries (the dispatcher forces
/// it from the run's scope).
const Map<String, Object> _caller = {
  'caller_conversation_id': 'c1',
};
