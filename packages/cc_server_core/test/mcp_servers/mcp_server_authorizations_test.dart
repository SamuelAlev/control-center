import 'package:cc_domain/cc_domain.dart' show AuthException;
import 'package:cc_server_core/src/mcp_servers/mcp_server_authorizations.dart';
import 'package:test/test.dart';

void main() {
  test('a callback with a malformed query is refused like any bad link', () {
    final authorizations = McpServerAuthorizations();
    for (final query in ['code=%FF&state=s', 'code=%zz&state=s', 'state=%']) {
      expect(
        () => authorizations.handleCallback(
          Uri.parse('https://cc.example.com/oauth/mcp/callback?$query'),
        ),
        throwsA(isA<AuthException>()),
        reason: query,
      );
    }
  });
}
