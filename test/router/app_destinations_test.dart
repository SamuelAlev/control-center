import 'package:cc_domain/features/navigation/domain/app_destination.dart';
import 'package:control_center/router/routes.dart';
import 'package:control_center/shared/widgets/markdown/markdown_links.dart';
import 'package:flutter_test/flutter_test.dart';

/// The page index agents point people to (`show_in_app`) names the router's
/// own paths: every entry is compared with the route helper the app uses.
void main() {
  const ws = 'ws1';
  String path(String id, [Map<String, String> params = const {}]) =>
      appDestinationById(id)!.pathFor(ws, params)!;

  final expected = <String, (Map<String, String>, String)>{
    'spaces': ({}, spacesRoute(ws)),
    'space': ({'space_id': 's1'}, spaceRoute(ws, 's1')),
    'tickets': ({}, ticketsRoute(ws)),
    'ticket': ({'ticket_id': 't1'}, ticketDetailRoute(ws, 't1')),
    'documents': ({}, documentsRoute(ws)),
    'document': ({'document_id': 'd1'}, documentDetailRoute(ws, 'd1')),
    'pull_requests': ({}, pullRequestsRoute(ws)),
    'inbox': ({}, inboxRoute(ws)),
    'pipelines': ({}, pipelinesRoute(ws)),
    'pipeline_run': ({'run_id': 'r1'}, pipelineRunRoute(ws, 'r1')),
    'pipeline_start': ({}, runPipelineRoute(ws)),
    'settings.pipelines': ({}, settingsPipelinesRoute(ws)),
    'pipeline_editor': (
      {'pipeline_id': 'p1'},
      pipelineEditorRoute(ws, 'p1'),
    ),
    'settings.schedules': ({}, settingsSchedulesRoute(ws)),
    'schedule': ({'schedule_id': 'w1'}, scheduleRoute(ws, 'w1')),
    'observability': ({}, observabilityRoute(ws)),
    'plans': ({}, plansRoute(ws)),
    'meetings': ({}, meetingsRoute(ws)),
    'calendar': ({}, calendarRoute(ws)),
    'settings.agents': ({}, settingsAgentsRoute(ws)),
    'settings.repositories': ({}, settingsReposRoute(ws)),
    'settings.environments': ({}, settingsEnvironmentsRoute(ws)),
    'settings.skills': ({}, settingsSkillsRoute(ws)),
    'settings.permissions': ({}, settingsGuardrailsRoute(ws)),
    'settings.members': ({}, settingsMembersRoute(ws)),
    'settings.integrations': ({}, settingsWorkspaceIntegrationsRoute(ws)),
    'settings.profile': ({}, settingsAccountProfileRoute(ws)),
    'settings.notifications': ({}, settingsNotificationsRoute(ws)),
    'settings.providers': ({}, settingsAdaptersRoute(ws)),
    'settings.mcp': ({}, settingsMcpRoute(ws)),
    'settings.rigs': ({}, settingsRigsRoute(ws)),
    'settings.sandbox': ({}, settingsSandboxRoute(ws)),
    'settings.audit': ({}, settingsServerAuditRoute(ws)),
  };

  test('every page of the index is checked against a route helper', () {
    expect({for (final d in kAppDestinations) d.id}, expected.keys.toSet());
  });

  for (final entry in expected.entries) {
    test('${entry.key} is the router\'s path', () {
      final (params, route) = entry.value;
      expect(path(entry.key, params), route);
      expect(isInAppMarkdownLink(route), isTrue);
    });
  }

  test('a conversation and a message ride as the space route writes them', () {
    expect(
      path('space', {'space_id': 's1', 'conversation_id': 'c1'}),
      spaceRoute(ws, 's1', tab: conversationTabKey('c1')),
    );
    final both = path('space', {
      'space_id': 's1',
      'conversation_id': 'c1',
      'message_id': 'm1',
    });
    expect(Uri.parse(both).queryParameters, {'tab': 'chat:c1', 'm': 'm1'});
    expect(isInAppMarkdownLink(both), isTrue);
  });

  test('a parameter that is not a plain id resolves to nothing', () {
    final space = appDestinationById('space')!;
    expect(space.pathFor(ws, const {}), isNull);
    expect(space.pathFor(ws, const {'space_id': '../settings'}), isNull);
    expect(space.pathFor(ws, const {'space_id': 'a/b'}), isNull);
    expect(space.pathFor(ws, const {'space_id': 'a?x=1'}), isNull);
    expect(space.pathFor('w/s', const {'space_id': 's1'}), isNull);
  });

  test('only a bare path of the index opens in the app', () {
    for (final link in [
      'https://example.com/workspaces/ws1/spaces',
      '//example.com/workspaces/ws1/spaces',
      'javascript:alert(1)',
      '/workspaces/ws1/spaces/../settings/you/profile',
      '/workspaces/ws1/settings/server/backup',
      '/workspaces/ws1/spaces/s1?evil=1',
      '/workspaces/ws1/spaces#x',
      '/onboarding',
      'workspaces/ws1/spaces',
    ]) {
      expect(isInAppMarkdownLink(link), isFalse, reason: link);
      // Nothing an in-app check refuses becomes a browser link by accident.
      if (!link.startsWith('http')) {
        expect(isOpenableMarkdownLink(link), isFalse, reason: link);
      }
    }
  });

  test('an in-app link goes to the router, not the browser', () {
    final opened = <String>[];
    final before = inAppLinkOpener;
    addTearDown(() => inAppLinkOpener = before);
    inAppLinkOpener = opened.add;
    openMarkdownLink(' /workspaces/ws1/tickets/t1 ');
    expect(opened, ['/workspaces/ws1/tickets/t1']);
  });
}
