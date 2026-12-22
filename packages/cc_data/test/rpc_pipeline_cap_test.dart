import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart'
    show PipelineCapRefusedException, PipelineRunDto, RpcErrorCodes, RpcMethods;
import 'package:cc_rpc/cc_rpc.dart';
import 'package:test/test.dart';

/// `pipeline_run.raiseCap` from the client (op name, args, the typed
/// refusal with the stored cap) and a held run's cap and `can_raise_cap` on
/// the wire.
void main() {
  group('raiseCap', () {
    late _Host host;
    late RemoteRpcClient client;

    setUp(() {
      final (server, clientChannel) = InProcessRpcChannel.pair();
      host = _Host(server);
      client = RemoteRpcClient(clientChannel)..start();
    });

    tearDown(() async => client.close());

    test('sends the run, the cap the person saw and the new cap', () async {
      await RpcPipelineCap(client).raiseCap(
        workspaceId: 'ws-1',
        pipelineRunId: 'run-1',
        fromMicros: 2000000,
        toMicros: 9000000,
      );
      expect(host.op, 'pipeline_run.raiseCap');
      expect(host.args, {
        'workspace_id': 'ws-1',
        'pipeline_run_id': 'run-1',
        'from_micros': 2000000,
        'to_micros': 9000000,
      });
    });

    test('a raise that lost the race carries the stored cap', () async {
      host.error = {
        'code': RpcErrorCodes.conflict,
        'message': 'The cap changed.',
        'data': {'kind': 'pipeline_cap_changed', 'max_cost_micros': 5000000},
      };
      await expectLater(
        RpcPipelineCap(client).raiseCap(
          workspaceId: 'ws-1',
          pipelineRunId: 'run-1',
          fromMicros: 2000000,
          toMicros: 9000000,
        ),
        throwsA(
          isA<PipelineCapRefusedException>()
              .having((e) => e.code, 'code', 'pipeline_cap_changed')
              .having((e) => e.currentMicros, 'currentMicros', 5000000),
        ),
      );
    });
  });

  group('a held run on the wire', () {
    Map<String, dynamic> wire([Map<String, dynamic> extra = const {}]) => {
      'id': 'run-1',
      'pipeline_id': 'tpl-1',
      'workspace_id': 'ws-1',
      'status': 'suspended',
      'started_at': '2026-11-19T09:00:00.000Z',
      ...extra,
    };

    test('carries the viewer\'s right to raise', () {
      for (final (extra, expected) in [
        (<String, dynamic>{'can_raise_cap': true}, true),
        (<String, dynamic>{'can_raise_cap': false}, false),
        (<String, dynamic>{}, null),
      ]) {
        final run = RpcPipelineRunRepository.runFromDto(
          PipelineRunDto.fromJson(wire(extra)),
        );
        expect(run.canRaiseCap, expected, reason: '$extra');
      }
    });

    test('carries its cap', () {
      expect(
        RpcPipelineRunRepository.runFromDto(
          PipelineRunDto.fromJson(wire({'max_cost_micros': 4000000})),
        ).maxCostMicros,
        4000000,
      );
      expect(
        RpcPipelineRunRepository.runFromDto(
          PipelineRunDto.fromJson(wire()),
        ).maxCostMicros,
        isNull,
      );
    });
  });
}

class _Host {
  _Host(this.space) {
    space.incoming.listen(_onFrame);
  }

  final RemoteRpcChannelPort space;
  Map<String, dynamic>? error;
  String? op;
  Map<String, dynamic>? args;

  void _onFrame(Map<String, dynamic> frame) {
    final id = frame['id'];
    final params = (frame['params'] as Map?)?.cast<String, dynamic>() ?? {};
    switch (frame['method'] as String?) {
      case 'initialize':
        _reply(id, {'capabilities': <String, dynamic>{}});
      case RpcMethods.repoCall:
        op = params['op'] as String;
        args = (params['args'] as Map?)?.cast<String, dynamic>() ?? {};
        final failure = error;
        if (failure != null) {
          space.send({'jsonrpc': '2.0', 'id': id, 'error': failure});
          return;
        }
        _reply(id, {'op': op, 'data': const <String, dynamic>{}});
      default:
        _reply(id, const <String, dynamic>{});
    }
  }

  void _reply(dynamic id, Map<String, dynamic> result) =>
      space.send({'jsonrpc': '2.0', 'id': id, 'result': result});
}
