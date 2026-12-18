/// A page of the app an agent can point a person to.
///
/// The agent-facing index of the client's routes: `show_in_app` resolves an
/// [id] and its [parameters] to a path, and the client opens a link in a
/// message only when its path is one of these ([isAppDestinationLocation]).
/// The paths are the client router's own; a test compares every entry with
/// the router's route helper, so the two cannot drift.
class AppDestination {
  /// Creates a destination.
  const AppDestination({
    required this.id,
    required this.template,
    required this.summary,
    this.query = const {},
    this.onlyAPerson,
  });

  /// The stable id an agent names (`space`, `settings.agents`).
  final String id;

  /// The path below `/workspaces/<workspace id>`, with `{name}` for each
  /// parameter. Empty for the workspace's home.
  final String template;

  /// What the page is for, for the model.
  final String summary;

  /// Optional parameters that ride as query parameters: the parameter an
  /// agent names → how its value is written (`{value}` is replaced).
  final Map<String, ({String key, String format})> query;

  /// Set when what this page does is only ever done by a person there
  /// (connecting an account, changing who is a member): the sentence an
  /// agent passes on instead of trying a tool.
  final String? onlyAPerson;

  /// The parameters the path needs, in order.
  List<String> get parameters => [
    for (final match in _parameter.allMatches(template)) match.group(1)!,
  ];

  /// The path for [workspaceId] and [values], or null when a parameter is
  /// missing or not a plain id.
  String? pathFor(String workspaceId, Map<String, String> values) {
    if (!_safeSegment.hasMatch(workspaceId)) {
      return null;
    }
    var missing = false;
    final path = template.replaceAllMapped(_parameter, (match) {
      final value = values[match.group(1)!];
      if (value == null || !_safeSegment.hasMatch(value)) {
        missing = true;
        return '';
      }
      return value;
    });
    if (missing) {
      return null;
    }
    final queryParts = <String>[];
    for (final entry in query.entries) {
      final value = values[entry.key];
      if (value == null) {
        continue;
      }
      if (!_safeSegment.hasMatch(value)) {
        return null;
      }
      queryParts.add(
        '${entry.value.key}='
        '${Uri.encodeQueryComponent(entry.value.format.replaceAll('{value}', value))}',
      );
    }
    final base = '/workspaces/$workspaceId$path';
    return queryParts.isEmpty ? base : '$base?${queryParts.join('&')}';
  }

  /// The regular expression a path of this destination matches (query
  /// excluded).
  RegExp get _pathPattern => RegExp(
    '^/workspaces/[A-Za-z0-9_.:-]+'
    '${template.split(_parameter).map(RegExp.escape).join('[A-Za-z0-9_.:-]+')}'
    r'$',
  );

  static final _parameter = RegExp(r'\{([a-z_]+)\}');

  /// An id as it appears in a path: no slash, query or fragment character.
  static final _safeSegment = RegExp(r'^[A-Za-z0-9_.:-]{1,200}$');
}

const _conversationQuery = {
  'conversation_id': (key: 'tab', format: 'chat:{value}'),
  'message_id': (key: 'm', format: '{value}'),
};

/// The destinations, in the order `show_in_app` lists them.
const List<AppDestination> kAppDestinations = [
  AppDestination(
    id: 'spaces',
    template: '/spaces',
    summary: 'The list of spaces.',
  ),
  AppDestination(
    id: 'space',
    template: '/spaces/{space_id}',
    summary:
        'One space. Add conversation_id to open one conversation, '
        'message_id to land on one message.',
    query: _conversationQuery,
  ),
  AppDestination(
    id: 'tickets',
    template: '/tickets',
    summary: 'The ticket board.',
  ),
  AppDestination(
    id: 'ticket',
    template: '/tickets/{ticket_id}',
    summary: 'One ticket.',
  ),
  AppDestination(
    id: 'documents',
    template: '/documents',
    summary: 'The documents of the workspace.',
  ),
  AppDestination(
    id: 'document',
    template: '/documents/{document_id}',
    summary: 'One document.',
  ),
  AppDestination(
    id: 'pull_requests',
    template: '/pull-requests',
    summary: 'The pull request list.',
  ),
  AppDestination(
    id: 'inbox',
    template: '/inbox',
    summary: 'Approvals and questions waiting for the person.',
  ),
  AppDestination(
    id: 'pipelines',
    template: '/pipelines',
    summary: 'Pipeline runs.',
  ),
  AppDestination(
    id: 'pipeline_run',
    template: '/pipelines/{run_id}',
    summary: 'One pipeline run with its steps.',
  ),
  AppDestination(
    id: 'pipeline_start',
    template: '/pipelines/run',
    summary: 'The form that starts a pipeline by hand.',
  ),
  AppDestination(
    id: 'settings.pipelines',
    template: '/settings/pipelines',
    summary: 'Pipelines and their triggers.',
  ),
  AppDestination(
    id: 'pipeline_editor',
    template: '/settings/pipelines/{pipeline_id}',
    summary: 'The editor of one pipeline.',
  ),
  AppDestination(
    id: 'settings.schedules',
    template: '/settings/workspace/schedules',
    summary: 'Scheduled and recurring agent runs.',
  ),
  AppDestination(
    id: 'schedule',
    template: '/settings/workspace/schedules/{schedule_id}',
    summary: 'One schedule.',
  ),
  AppDestination(
    id: 'observability',
    template: '/observability',
    summary: 'Runs, cost and activity.',
  ),
  AppDestination(
    id: 'plans',
    template: '/plans',
    summary: 'Plans and playbooks.',
  ),
  AppDestination(
    id: 'meetings',
    template: '/meetings',
    summary: 'Recorded meetings.',
  ),
  AppDestination(
    id: 'calendar',
    template: '/calendar',
    summary: 'The calendar.',
  ),
  AppDestination(
    id: 'settings.agents',
    template: '/settings/workspace/agents',
    summary: 'The agents of the workspace: model, instructions, tools.',
  ),
  AppDestination(
    id: 'settings.repositories',
    template: '/settings/workspace/repositories',
    summary: 'Linked repositories.',
    onlyAPerson:
        'Linking a repository grants code access, which a person decides.',
  ),
  AppDestination(
    id: 'settings.environments',
    template: '/settings/workspace/environments',
    summary: 'Environments: how a project is set up, started and checked.',
  ),
  AppDestination(
    id: 'settings.skills',
    template: '/settings/workspace/skills',
    summary: 'Skills the agents can load.',
  ),
  AppDestination(
    id: 'settings.permissions',
    template: '/settings/workspace/permissions',
    summary:
        'What agents may do without asking: the rules behind every '
        'approval card.',
    onlyAPerson:
        'An agent never changes the rules that decide what agents may do.',
  ),
  AppDestination(
    id: 'settings.members',
    template: '/settings/workspace/members',
    summary: 'Members, roles and invitations.',
    onlyAPerson: 'Who is a member, and with which role, a person decides.',
  ),
  AppDestination(
    id: 'settings.integrations',
    template: '/settings/workspace/integrations',
    summary: 'Code hosting, ticketing and chat connections.',
    onlyAPerson: 'Connecting a service is a sign-in a person makes.',
  ),
  AppDestination(
    id: 'settings.profile',
    template: '/settings/you/profile',
    summary: "The person's profile and their own connected accounts.",
    onlyAPerson: 'A person signs in to their own accounts themself.',
  ),
  AppDestination(
    id: 'settings.notifications',
    template: '/settings/you/notifications',
    summary: "The person's notification preferences.",
  ),
  AppDestination(
    id: 'settings.providers',
    template: '/settings/server/providers',
    summary: 'Model providers and their keys.',
    onlyAPerson: 'Keys and provider accounts are entered by a person.',
  ),
  AppDestination(
    id: 'settings.mcp',
    template: '/settings/server/mcp',
    summary: 'External MCP servers.',
    onlyAPerson:
        'Adding a server gives agents new tools, which a person decides.',
  ),
  AppDestination(
    id: 'settings.rigs',
    template: '/settings/server/rigs',
    summary: 'Machines: images, budget and what is running.',
  ),
  AppDestination(
    id: 'settings.sandbox',
    template: '/settings/server/sandbox',
    summary: 'The sandbox agents run in.',
    onlyAPerson: 'The sandbox belongs to the server owner.',
  ),
  AppDestination(
    id: 'settings.audit',
    template: '/settings/server/audit',
    summary: 'The audit log.',
  ),
];

/// The destination with [id], or null.
AppDestination? appDestinationById(String id) {
  for (final destination in kAppDestinations) {
    if (destination.id == id) {
      return destination;
    }
  }
  return null;
}

/// Whether [location] (a path with an optional query) is a page of this
/// index: what the client lets a link in a message open.
bool isAppDestinationLocation(String location) {
  // Before parsing: a parsed path has its dot segments already resolved.
  if (location.contains('..') || location.contains(r'\')) {
    return false;
  }
  final uri = Uri.tryParse(location);
  if (uri == null || uri.hasScheme || uri.hasAuthority || uri.hasFragment) {
    return false;
  }
  final path = uri.path;
  if (!path.startsWith('/workspaces/') || path.contains('..')) {
    return false;
  }
  for (final destination in kAppDestinations) {
    if (!destination._pathPattern.hasMatch(path)) {
      continue;
    }
    final allowed = {for (final q in destination.query.values) q.key};
    return uri.queryParameters.keys.every(allowed.contains);
  }
  return false;
}
