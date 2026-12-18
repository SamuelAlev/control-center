import 'dart:convert';

import 'package:cc_mcp/cc_mcp.dart';
import 'package:test/test.dart';

void main() {
  final tool = ShowInAppTool();
  Future<Map<String, dynamic>> ok(Map<String, dynamic> args) async {
    final result = await tool.call({'workspace_id': 'ws1', ...args});
    expect(result.isError, isFalse, reason: result.content.first.text);
    return jsonDecode(result.content.first.text) as Map<String, dynamic>;
  }

  test('lists the pages, marking what only a person does', () async {
    final pages = (await ok({}))['pages'] as List;
    final byId = {for (final p in pages.cast<Map<String, dynamic>>()) p['page']: p};
    expect(byId['space']!['parameters'], ['space_id']);
    expect(byId['space']!['optional'], contains('conversation_id'));
    expect(byId['settings.members']!['only_a_person'], isA<String>());
    expect(byId['settings.agents']!.containsKey('only_a_person'), isFalse);
  });

  test('resolves a page to a link in the forced workspace', () async {
    final out = await ok({
      'page': 'space',
      'label': 'The [release] space',
      'params': {'space_id': 's1', 'conversation_id': 'c1'},
    });
    expect(out['path'], '/workspaces/ws1/spaces/s1?tab=chat%3Ac1');
    expect(
      out['markdown_link'],
      '[The  release  space](/workspaces/ws1/spaces/s1?tab=chat%3Ac1)',
    );
  });

  test('passes on why a page is for a person', () async {
    final out = await ok({'page': 'settings.integrations'});
    expect(out['only_a_person'], contains('sign-in'));
  });

  test('refuses an unknown page and a parameter that is not an id', () async {
    expect(
      (await tool.call({'workspace_id': 'ws1', 'page': 'nope'})).isError,
      isTrue,
    );
    final bad = await tool.call({
      'workspace_id': 'ws1',
      'page': 'ticket',
      'params': {'ticket_id': '../../settings'},
    });
    expect(bad.isError, isTrue);
    expect(bad.content.first.text, contains('ticket_id'));
    expect((await tool.call({'page': 'spaces'})).isError, isTrue);
  });
}
