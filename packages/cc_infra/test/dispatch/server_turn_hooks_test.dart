import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_harness/loop.dart';
import 'package:cc_infra/src/dispatch/server_turn_hooks.dart';
import 'package:test/test.dart';

import 'wake_test_kit.dart';

class _Owner implements AgentLoopTurnHooks {
  _Owner(this.answer);
  final WouldStop answer;
  int calls = 0;

  @override
  Future<WouldStop> onWouldStop(WouldStopContext context) async {
    calls++;
    return answer;
  }

  @override
  Future<String?> preCompact() async => 'owner focus';
}

/// A run's turn hooks: the server's would-stop handlers first, then the
/// owner's `stop` hook.
void main() {
  const blank = WouldStopContext(turn: 3, lastAssistantText: '  ');
  final session = KitSession(
    runRole: RunRole.checker,
    conversationId: 'c-b',
    runLogId: 'run-1',
  );

  test('no handler: the owner hooks alone; no run identity: likewise', () {
    final owner = _Owner(const WouldStopEnd());
    expect(
      ServerTurnHooks.compose(WouldStopHandlers(), session, owner: owner),
      same(owner),
    );
    final handlers = WouldStopHandlers()..add((_) async => null);
    expect(
      ServerTurnHooks.compose(
        handlers,
        KitSession(conversationId: 'c-b', runLogId: null),
        owner: null,
      ),
      isNull,
    );
  });

  test('a server handler that continues decides before the owner', () async {
    final owner = _Owner(const WouldStopEnd());
    final seen = <ServerWouldStop>[];
    final handlers = WouldStopHandlers()
      ..add((stop) async => throw StateError('broken'))
      ..add((stop) async {
        seen.add(stop);
        return WouldStopContinue('answer the question', origin: null);
      });
    final hooks = ServerTurnHooks.compose(handlers, session, owner: owner)!;
    final answer = await hooks.onWouldStop(blank);
    expect(answer, isA<WouldStopContinue>());
    expect(owner.calls, 0);
    expect(seen.single.runId, 'run-1');
    expect(seen.single.runRole, RunRole.checker);
    expect(seen.single.conversationId, 'c-b');
    expect(seen.single.workspaceId, WakeKit.ws);
    expect(await hooks.preCompact(), 'owner focus');
  });

  test('handlers that let the turn end hand it to the owner', () async {
    final owner = _Owner(WouldStopContinue('owner says go on', origin: null));
    final handlers = WouldStopHandlers()
      ..add((_) async => null)
      ..add((_) async => const WouldStopEnd());
    final hooks = ServerTurnHooks.compose(handlers, session, owner: owner)!;
    expect(await hooks.onWouldStop(blank), isA<WouldStopContinue>());
    expect(owner.calls, 1);
    final alone = ServerTurnHooks.compose(handlers, session, owner: null)!;
    expect(await alone.onWouldStop(blank), isA<WouldStopEnd>());
  });
}
