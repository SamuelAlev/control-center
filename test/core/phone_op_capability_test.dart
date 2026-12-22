import 'dart:io';

import 'package:test/test.dart';

/// The ops the phone client (`apps/cc_remote`) calls for conversation run
/// settings, sub-agents, autonomy, retries and ticket starts: each is
/// declared once, and none needs a full client (`requiredCapability:
/// SessionCapability.fullClient`), which a phone session is refused before
/// the handler runs. A phone member is still held to each op's `minRole`.
/// Source-level, like `authority_coverage_test.dart`.
void main() {
  const phoneOps = {
    'autonomy.setForSpace',
    'autonomy.watchForSpace',
    'conversation.closeChild',
    'conversation.setRunSettings',
    'conversation.stopChildRun',
    'dispatch.retryAgentTurn',
    'dispatch.sendAndDispatch',
    'messaging.approvePlan',
    'messaging.planById',
    'messaging.rejectPlan',
    'runModels.list',
    'tickets.startWithAi',
  };

  Directory root() {
    var dir = Directory.current;
    while (!File(
      '${dir.path}/packages/cc_server_core/lib/src/remote_rpc_catalog.dart',
    ).existsSync()) {
      dir = dir.parent;
    }
    return dir;
  }

  final declarations = <String, List<String>>{};
  final start = RegExp(r'\b(RepoOp|WatchQuery)\(');
  for (final entity in Directory(
    '${root().path}/packages/cc_server_core/lib/src',
  ).listSync(recursive: true)) {
    if (entity is! File || !entity.path.endsWith('.dart')) {
      continue;
    }
    final source = entity.readAsStringSync().replaceAll(
      RegExp(r'^\s*//.*', multiLine: true),
      '',
    );
    final starts = [for (final m in start.allMatches(source)) m.start];
    for (var i = 0; i < starts.length; i++) {
      final body = source.substring(
        starts[i],
        i + 1 < starts.length ? starts[i + 1] : source.length,
      );
      final name = RegExp(r"name:\s*'([^'$]+)'").firstMatch(body)?.group(1);
      if (name != null && phoneOps.contains(name)) {
        (declarations[name] ??= []).add(body);
      }
    }
  }

  test('every op the phone calls is declared once and open to a phone', () {
    for (final op in phoneOps) {
      final bodies = declarations[op] ?? const [];
      expect(bodies, hasLength(1), reason: '$op is declared once');
      expect(
        bodies.single,
        isNot(contains('SessionCapability.fullClient')),
        reason: '$op must be callable from a phone session',
      );
    }
  });
}
