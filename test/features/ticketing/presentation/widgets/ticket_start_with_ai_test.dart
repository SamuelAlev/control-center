import 'package:cc_domain/cc_domain.dart'
    show RunSettingsMissingException, TicketAiStartRefusedException;
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_ai_start.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_start_with_ai.dart';
import 'package:control_center/features/ticketing/providers/ticketing_providers.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import '../../../../helpers/test_wrap.dart';

const _ws = 'ws1';

Ticket _ticket({
  TicketStatus status = TicketStatus.open,
  String? spaceId = 'space-1',
  String? conversationId,
}) => Ticket(
  id: 't1',
  workspaceId: _ws,
  title: 'Fix the login',
  status: status,
  spaceId: spaceId,
  conversationId: conversationId,
  createdAt: DateTime(2026, 1, 1),
  updatedAt: DateTime(2026, 1, 1),
);

/// The button on `/`, with a page for every space and settings route that
/// prints where it was opened.
Future<GoRouter> _pump(
  WidgetTester tester,
  Ticket ticket, {
  required TicketAiStarter starter,
}) async {
  final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => CcToastScope(
          child: Center(child: TicketStartWithAiButton(ticket: ticket)),
        ),
      ),
      GoRoute(
        path: '/workspaces/:ws/spaces/:space',
        builder: (context, state) => Text('opened ${state.uri}'),
      ),
      GoRoute(
        path: '/workspaces/:ws/settings/workspace/models',
        builder: (context, state) => const Text('models settings'),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [ticketAiStarterProvider.overrideWithValue(starter)],
      child: testRouterWrap(router),
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

Future<String> _never({
  required String workspaceId,
  required String ticketId,
}) async => throw StateError('not expected');

String _opened(String conversationId) =>
    'opened ${spaceRoute(_ws, 'space-1', tab: conversationTabKey(conversationId))}';

void main() {
  testWidgets('starts the ticket and opens its new conversation', (
    tester,
  ) async {
    final calls = <String>[];
    await _pump(
      tester,
      _ticket(),
      starter: ({required workspaceId, required ticketId}) async {
        calls.add('$workspaceId/$ticketId');
        return 'conv-new';
      },
    );

    await tester.tap(find.byKey(const ValueKey('ticket-start-with-ai')));
    await tester.pumpAndSettle();

    expect(calls, ['$_ws/t1']);
    expect(find.text(_opened('conv-new')), findsOneWidget);
  });

  testWidgets('a started ticket links to its conversation', (tester) async {
    await _pump(tester, _ticket(conversationId: 'conv-1'), starter: _never);

    expect(find.byKey(const ValueKey('ticket-start-with-ai')), findsNothing);
    await tester.tap(find.byKey(const ValueKey('ticket-open-conversation')));
    await tester.pumpAndSettle();

    expect(find.text(_opened('conv-1')), findsOneWidget);
  });

  testWidgets('a closed ticket cannot be started', (tester) async {
    await _pump(tester, _ticket(status: TicketStatus.done), starter: _never);

    final button = tester.widget<CcButton>(
      find.byKey(const ValueKey('ticket-start-with-ai')),
    );
    expect(button.onPressed, isNull);
  });

  testWidgets('a ticket that belongs to no space cannot be started, and '
      'says why', (tester) async {
    await _pump(tester, _ticket(spaceId: null), starter: _never);

    final button = tester.widget<CcButton>(
      find.byKey(const ValueKey('ticket-start-with-ai')),
    );
    expect(button.onPressed, isNull);
    expect(find.text('No space to work in'), findsOneWidget);
  });

  testWidgets('a ticket started elsewhere opens the existing conversation', (
    tester,
  ) async {
    await _pump(
      tester,
      _ticket(),
      starter: ({required workspaceId, required ticketId}) async =>
          throw const TicketAiStartRefusedException(
            'already started',
            kind: TicketAiStart.alreadyStartedKind,
            conversationId: 'conv-old',
          ),
    );

    await tester.tap(find.byKey(const ValueKey('ticket-start-with-ai')));
    await tester.pumpAndSettle();

    expect(find.text(_opened('conv-old')), findsOneWidget);
  });

  testWidgets('a refusal is shown in its own words', (tester) async {
    await _pump(
      tester,
      _ticket(),
      starter: ({required workspaceId, required ticketId}) async =>
          throw const TicketAiStartRefusedException(
            'no space',
            kind: TicketAiStart.noSpaceKind,
          ),
    );

    await tester.tap(find.byKey(const ValueKey('ticket-start-with-ai')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(
      find.text('This ticket has no space to start a conversation in.'),
      findsOneWidget,
    );
  });

  testWidgets('without a default model it opens the Models page on request', (
    tester,
  ) async {
    await _pump(
      tester,
      _ticket(),
      starter: ({required workspaceId, required ticketId}) async =>
          throw const RunSettingsMissingException(),
    );

    await tester.tap(find.byKey(const ValueKey('ticket-start-with-ai')));
    // The button spins while the dialog is open, so the frames never settle.
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.text('No default model'), findsOneWidget);

    await tester.tap(find.text('Open model settings'));
    await tester.pumpAndSettle();

    expect(find.text('models settings'), findsOneWidget);
  });
}
