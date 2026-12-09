import 'dart:async';
import 'dart:convert';

import 'package:cc_domain/features/guardrails/domain/entities/guard_decision.dart';
import 'package:cc_domain/features/guardrails/domain/value_objects/action_decision.dart';
import 'package:cc_infra/testing/http_client.dart';
import 'package:cc_server_core/src/identity/audit_stream_sink.dart';
import 'package:rhttp/rhttp.dart';
import 'package:test/test.dart';

GuardDecision _decision(String action) => GuardDecision(
  id: action,
  workspaceId: 'ws',
  occurredAt: DateTime.utc(2026),
  actorType: 'agent',
  actorId: 'agent-1',
  surface: GuardSurface.harness,
  actionName: action,
  decision: ActionDecision.allow,
);

List<String> _actions(HttpRequest request) => [
  for (final line in LineSplitter.split((request.body! as HttpBodyText).text))
    (jsonDecode(line) as Map<String, Object?>)['action']! as String,
];

void main() {
  test('rows added while a batch is in flight survive an overflow', () async {
    final firstPost = Completer<void>();
    final client = TestHttpClient(
      handler: (request) async {
        if (!firstPost.isCompleted) {
          await firstPost.future;
        }
        return httpTextResponse(request, '');
      },
    );
    final sink = AuditStreamSink(
      endpoint: 'https://siem.example/ingest',
      batchSize: 2,
      maxBuffered: 2,
      httpClient: client,
    );

    sink.add(_decision('a'));
    final flushing = sink.flush(); // sends [a] and waits on the SIEM
    sink
      ..add(_decision('b'))
      ..add(_decision('c')); // over the cap: drops `a`, already in flight
    firstPost.complete();
    await flushing;

    expect(client.requests.map(_actions), [
      ['a'],
      ['b', 'c'],
    ]);
  });

  test('a batch the SIEM refuses stays buffered for the next flush', () async {
    var refuse = true;
    final client = TestHttpClient(
      handler: (request) =>
          httpTextResponse(request, '', statusCode: refuse ? 500 : 200),
    );
    final warnings = <String>[];
    final sink = AuditStreamSink(
      endpoint: 'https://siem.example/ingest',
      httpClient: client,
      onWarn: warnings.add,
    );

    sink.add(_decision('a'));
    await sink.flush();
    refuse = false;
    await sink.flush();

    expect(warnings, hasLength(1));
    expect(client.requests.map(_actions), [
      ['a'],
      ['a'],
    ]);
  });
}
