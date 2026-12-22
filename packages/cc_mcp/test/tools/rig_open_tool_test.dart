import 'dart:convert';

import 'package:cc_domain/core/domain/ports/credential_broker_port.dart'
    show ForgeTokenScope;
import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/browser_action.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_browser_engine.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_budget.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_spec.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_status.dart';
import 'package:cc_domain/features/rigs/domain/value_objects/rig_surface.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/rig_open_tool.dart';
import 'package:cc_mcp/src/tools/rig_use_tool.dart';
import 'package:test/test.dart';

import 'rig_tool_fakes.dart';

void main() {
  late FakeRigPort rigs;
  late List<String?> workdirAsks;
  late RigOpenTool tool;

  setUp(() {
    rigs = FakeRigPort();
    workdirAsks = [];
    tool = RigOpenTool(
      rigs: rigs,
      workdirOf:
          ({
            required workspaceId,
            required spaceId,
            required conversationId,
            required runRole,
          }) {
            workdirAsks.add(
              '$workspaceId/$spaceId/$conversationId/${runRole.wire}',
            );
            return '/work/run-1';
          },
      readyTimeout: const Duration(milliseconds: 200),
      pollInterval: const Duration(milliseconds: 10),
    );
  });

  Map<String, dynamic> decoded(CallResult result) {
    expect(result.isError, isFalse, reason: textOf(result));
    return jsonDecode(textOf(result)) as Map<String, dynamic>;
  }

  test(
    'opens a browser for the agent, in its own space, refusing to evict',
    () async {
      final out = decoded(
        await callAsRun(tool, const {
          'surface': 'browser',
          'engine': 'firefox',
          'space_id': 'someone-elses-space',
        }),
      );
      final spec = rigs.opened.single;
      expect(spec.surface, RigSurface.browser);
      expect(spec.browserEngine, RigBrowserEngine.firefox);
      expect(spec.conversationId, 'c1');
      expect(spec.openedByUserId, isNull);
      expect(spec.forgeTokenScope, ForgeTokenScope.read);
      expect(spec.egressAllowlist, isNotEmpty);
      expect(rigs.budgets.single, RigBudgetPolicy.refuse);
      expect(out['reused'], isFalse);
      expect(out['engine'], 'firefox');
    },
  );

  test(
    'a terminal takes the agent slot and a copy of the working directory',
    () async {
      final out = decoded(await callAsRun(tool, const {'surface': 'terminal'}));
      final spec = rigs.opened.single;
      expect(spec.isExec, isTrue);
      expect(spec.slotId, kAgentTerminalSlotId);
      expect(spec.worktreePath, '/work/run-1');
      expect(spec.forgeTokenScope, ForgeTokenScope.read);
      expect(spec.openedByUserId, isNull);
      expect(workdirAsks.single, 'ws1/c1/conv-1/agent');
      expect(out['surface'], 'terminal');
    },
  );

  test("never joins a person's terminal", () async {
    rigs.rigs.add(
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
    );
    final out = decoded(
      await callAsRun(tool, const {'surface': 'terminal'}, person: 'pat'),
    );
    expect(out['rig_id'], isNot('pats-term'));
    expect(rigs.opened.single.slotId, kAgentTerminalSlotId);
  });

  test('reuses the space machine already open', () async {
    rigs.rigs.add(testRig(id: 'desk', workspaceId: 'ws1'));
    final out = decoded(await callAsRun(tool, const {'surface': 'computer'}));
    expect(out['rig_id'], 'desk');
    expect(out['reused'], isTrue);
    expect(rigs.opened, isEmpty);
  });

  test('a rig of another space is never reused', () async {
    rigs.rigs.add(
      testRig(id: 'theirs', workspaceId: 'ws1', conversationId: 'c2'),
    );
    final out = decoded(await callAsRun(tool, const {'surface': 'computer'}));
    expect(out['rig_id'], isNot('theirs'));
    expect(rigs.opened, hasLength(1));
  });

  test("a machine with someone else's credentials is not reused", () async {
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
    final out = decoded(await callAsRun(tool, const {'surface': 'computer'}));
    expect(out['rig_id'], isNot('pats'));
  });

  test('a full budget is refused, naming what rig_close would free', () async {
    rigs.openFails = RigBudgetFullException(
      wantedMb: 4096,
      committedMb: 15000,
      budgetMb: 16000,
      idleRigs: [testRig(id: 'old-desk', workspaceId: 'ws1')],
    );
    final result = await callAsRun(tool, const {'surface': 'computer'});
    expect(result.isError, isTrue);
    expect(textOf(result), contains('old-desk'));
  });

  test('loads a url once the browser is ready', () async {
    final out = decoded(
      await callAsRun(tool, const {
        'surface': 'browser',
        'url': 'https://example.com/a',
      }),
    );
    final action = rigs.acted.single.action as BrowserNavigate;
    expect(action.url.toString(), 'https://example.com/a');
    expect(out['loaded'], 'done');
  });

  test('a browser still booting at the deadline says so', () async {
    rigs.openedStatus = const RigProvisioning(step: 'Booting');
    final out = decoded(
      await callAsRun(tool, const {
        'surface': 'browser',
        'url': 'https://example.com/a',
      }),
    );
    expect(out['note'], contains('not ready'));
    expect(rigs.acted, isEmpty);
  });

  test('devices, windows and bad arguments are refused', () async {
    for (final (args, says) in [
      ({'surface': 'mobile'}, 'rig_open_device'),
      ({'surface': 'ios'}, 'rig_open_device'),
      ({'surface': 'window'}, 'No tool opens an app window'),
      ({'surface': 'toaster'}, 'surface'),
      ({'surface': 'browser', 'engine': 'netscape'}, 'netscape'),
      ({'surface': 'computer', 'url': 'https://x.dev'}, 'needs a browser'),
      ({'surface': 'browser', 'url': 'file:///etc/passwd'}, 'url'),
      (
        {
          'surface': 'computer',
          'display': [4000, 3000],
        },
        'display',
      ),
      (
        {
          'surface': 'terminal',
          'display': [800, 600],
        },
        'no screen',
      ),
    ]) {
      final result = await callAsRun(tool, args);
      expect(result.isError, isTrue, reason: '$args');
      expect(textOf(result), contains(says), reason: '$args');
    }
    expect(rigs.opened, isEmpty);
  });

  test(
    'declares what opening a machine does and runs nothing it is handed',
    () {
      expect(tool.actionClasses, {
        ActionClass.enclosureControl,
        ActionClass.networkEgress,
        ActionClass.processSpawn,
      });
      expect(tool.executedContent(const {'surface': 'terminal'}), isNull);
      expect(tool.requiresRunGrant, isTrue);
      expect(tool.forcedScopeKeys, kRigRunScopeKeys);
      expect(tool.scriptCallable, isTrue);
      expect(tool.resultNote, isNotNull);
      expect(tool.inputSchema['required'], contains('workspace_id'));
    },
  );

  test('no caller that is not a run', () async {
    final result = await tool.run(const {
      'workspace_id': 'ws1',
      'surface': 'computer',
    });
    expect(result.isError, isTrue);
    expect(rigs.opened, isEmpty);
  });
}
