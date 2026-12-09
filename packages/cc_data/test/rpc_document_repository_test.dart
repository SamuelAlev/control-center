import 'package:cc_data/cc_data.dart';
import 'package:cc_domain/cc_domain.dart' show RpcMethods;
import 'package:cc_rpc/cc_rpc.dart';
import 'package:test/test.dart';

/// [RpcDocumentRepository.watchList]: a server that sends one row the client
/// cannot read costs that row, not the whole document list.
void main() {
  late _Host host;
  late RemoteRpcClient client;

  setUp(() {
    final (server, clientChannel) = InProcessRpcChannel.pair();
    host = _Host(server);
    client = RemoteRpcClient(clientChannel)..start();
  });

  tearDown(() async => client.close());

  Map<String, dynamic> summary(Map<String, dynamic>? document) => {
    'document': document,
  };

  test('a malformed row is dropped, the rest of the list stays', () async {
    host.snapshots['documents.watchList'] = {
      'documents': [
        summary({'id': 'd-1', 'workspace_id': 'ws-1', 'title': 'Kept'}),
        summary({'workspace_id': 'ws-1', 'title': 'No id'}),
        summary(null),
        summary({'id': 'd-2', 'workspace_id': 'ws-1', 'title': 'Also kept'}),
      ],
    };

    final list = await RpcDocumentRepository(client, 'ws-1').watchList().first;

    expect(list.map((s) => s.document.id), ['d-1', 'd-2']);
  });
}

class _Host {
  _Host(this.space) {
    space.incoming.listen(_onFrame);
  }

  final RemoteRpcChannelPort space;
  final Map<String, Map<String, dynamic>> snapshots = {};

  void _onFrame(Map<String, dynamic> frame) {
    final id = frame['id'];
    final method = frame['method'] as String?;
    final params = (frame['params'] as Map?)?.cast<String, dynamic>() ?? {};
    switch (method) {
      case 'initialize':
        _reply(id, {'capabilities': <String, dynamic>{}});
      case RpcMethods.subscribe:
        final query = params['query'] as String;
        _reply(id, {'subscriptionId': 's1', 'rev': 0});
        final snapshot = snapshots[query];
        if (snapshot != null) {
          space.send({
            'jsonrpc': '2.0',
            'method': RpcMethods.subSnapshot,
            'params': {
              'subscriptionId': 's1',
              'rev': 1,
              'full': true,
              'data': snapshot,
            },
          });
        }
      default:
        _reply(id, const <String, dynamic>{});
    }
  }

  void _reply(dynamic id, Map<String, dynamic> result) =>
      space.send({'jsonrpc': '2.0', 'id': id, 'result': result});
}
