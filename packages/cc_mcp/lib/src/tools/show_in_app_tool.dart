import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/navigation/domain/app_destination.dart';

/// Resolves a page of the app to a link the person can click in the
/// conversation.
///
/// How an agent sends someone where a thing is done instead of doing it: the
/// result carries a markdown link whose target is an in-app path, which the
/// client opens in place. It reads and changes nothing, so it asks nobody.
/// Called with no page, it lists the pages and says which hold things only a
/// person does.
class ShowInAppTool extends McpTool {
  /// Creates a [ShowInAppTool].
  ShowInAppTool();

  @override
  String get name => 'show_in_app';

  @override
  String get description =>
      'Gives you a link to a page of Control Center for the person to '
      'click: a space, a conversation, a ticket, a pipeline run, a settings '
      'page. Use it to show where something you made lives, and to send the '
      'person to a page for what only a person does there (connecting an '
      'account, members and roles, permission rules, keys). Put the '
      'returned markdown_link in your reply. Call it with no page to list '
      'the pages.';

  @override
  String get resultNote =>
      'With page: JSON {page, path, markdown_link, only_a_person?}. '
      'Without: JSON {pages: [{page, summary, parameters, optional, '
      'only_a_person?}]}.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description':
            'The workspace this run works in. Filled in automatically; any '
            'value you pass is replaced.',
      },
      'page': {
        'type': 'string',
        'description':
            'The page, by its id from the list (for example space, ticket, '
            'pipeline_run, settings.agents). Omit to list the pages.',
      },
      'label': {
        'type': 'string',
        'description': 'The link text. Defaults to the name of the page.',
      },
      'params': {
        'type': 'object',
        'additionalProperties': {'type': 'string'},
        'description':
            'The ids the page needs (space_id, ticket_id, run_id, …) and '
            'any optional ones (conversation_id, message_id for a space).',
      },
    },
    'required': ['workspace_id'],
  };

  @override
  Future<CallResult> run(Map<String, dynamic> arguments) async {
    final workspaceId = arguments['workspace_id'];
    if (workspaceId is! String || workspaceId.isEmpty) {
      return CallResult.error(McpTool.missingArgument('workspace_id'));
    }
    final page = arguments['page'];
    if (page is! String || page.isEmpty) {
      return CallResult.success(
        jsonEncode({
          'pages': [
            for (final destination in kAppDestinations)
              {
                'page': destination.id,
                'summary': destination.summary,
                'parameters': destination.parameters,
                if (destination.query.isNotEmpty)
                  'optional': destination.query.keys.toList(),
                'only_a_person': ?destination.onlyAPerson,
              },
          ],
        }),
      );
    }
    final destination = appDestinationById(page);
    if (destination == null) {
      return CallResult.error(
        'No page "$page". Call show_in_app with no page to list them.',
      );
    }
    final rawParams = arguments['params'];
    final params = <String, String>{
      if (rawParams is Map)
        for (final entry in rawParams.entries)
          if (entry.key is String && entry.value is String)
            entry.key as String: entry.value as String,
    };
    final path = destination.pathFor(workspaceId, params);
    if (path == null) {
      return CallResult.error(
        'Page "$page" needs ${destination.parameters.join(', ')} in params, '
        'each a plain id.',
      );
    }
    final rawLabel = arguments['label'];
    final label =
        (rawLabel is String && rawLabel.trim().isNotEmpty
                ? rawLabel.trim()
                : destination.summary)
            .replaceAll(RegExp(r'[\[\]\n\r]'), ' ');
    return CallResult.success(
      jsonEncode({
        'page': destination.id,
        'path': path,
        'markdown_link': '[$label]($path)',
        'only_a_person': ?destination.onlyAPerson,
      }),
    );
  }
}
