import 'package:cc_domain/features/memory/domain/entities/space_memory.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/memory/presentation/space_memory/space_memory_panel.dart';
import 'package:control_center/router/routes.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';
import 'space_memory_fixtures.dart';

const _panel = SizedBox(
  width: 380,
  height: 800,
  child: SpaceMemoryPanel(workspaceId: kWs, spaceId: kSpace),
);

/// Pumps the panel and opens the picker. The picker is a dialog in the root
/// overlay, so the direction is set above the navigator
/// ([testWrapWithToastOverlay]).
Future<void> _pump(
  WidgetTester tester,
  FakeSpaceMemoryRepository repo, {
  TextDirection? textDirection,
}) async {
  tester.view.physicalSize = const Size(1200, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: memoryOverrides(
        repo,
        tickets: [
          ticket('t1', 'Fix login', key: 'CC-1'),
          ticket('t2', 'Speed up search', key: 'CC-2'),
        ],
        documents: [
          documentSummary('d1', 'Runbook'),
          documentSummary('d2', 'Release checklist'),
        ],
      ),
      child: testWrapWithToastOverlay(_panel, textDirection: textDirection),
    ),
  );
  await tester.pumpAndSettle();
  await tester.tap(find.text('Attach'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('lists tickets and documents and marks what is attached', (
    tester,
  ) async {
    final repo = FakeSpaceMemoryRepository(
      snapshot(
        content: 'Notes',
        revision: 1,
        views: [readableTicket('t1', 'Fix login')],
      ),
    );
    await _pump(tester, repo);

    expect(find.text('Attach to the space memory'), findsOneWidget);
    expect(find.text('Tickets'), findsOneWidget);
    expect(find.text('Documents'), findsOneWidget);
    expect(find.text('Speed up search'), findsOneWidget);
    expect(find.text('CC-2 · To do'), findsOneWidget);
    expect(find.text('Runbook'), findsOneWidget);
    // The chip shows "Fix login · In progress"; the picker row shows the
    // bare title and is marked as attached.
    expect(find.text('Fix login'), findsOneWidget);
    expect(find.text('Attached'), findsWidgets);

    // An attached row cannot be picked again.
    await tester.tap(find.text('Fix login'));
    await tester.pumpAndSettle();
    expect(repo.attached, isEmpty);
    expect(find.text('Attach to the space memory'), findsOneWidget);
  });

  testWidgets('the search narrows both sections', (tester) async {
    final repo = FakeSpaceMemoryRepository(snapshot());
    await _pump(tester, repo);

    await tester.enterText(
      find.descendant(
        of: find.byType(CcDialog),
        matching: find.byType(EditableText),
      ),
      'release',
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.text('Release checklist'), findsOneWidget);
    expect(find.text('Runbook'), findsNothing);
    expect(find.text('Fix login'), findsNothing);
    // The ticket section says nothing matches rather than vanishing.
    expect(find.text('Nothing matches'), findsOneWidget);

    await tester.enterText(
      find.descendant(
        of: find.byType(CcDialog),
        matching: find.byType(EditableText),
      ),
      'CC-2',
    );
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();
    expect(find.text('Speed up search'), findsOneWidget);
    expect(find.text('Fix login'), findsNothing);
  });

  testWidgets('picking a document attaches it and closes the picker', (
    tester,
  ) async {
    final repo = FakeSpaceMemoryRepository(snapshot());
    await _pump(tester, repo);

    await tester.tap(find.text('Release checklist'));
    await tester.pumpAndSettle();

    expect(repo.attached, [(SpaceMemoryAttachmentKind.document, 'd2')]);
    expect(find.text('Attach to the space memory'), findsNothing);
    expect(find.byType(CcChip), findsOneWidget);
    expect(find.text('1 of 20'), findsOneWidget);
  });

  testWidgets('picking a ticket attaches it', (tester) async {
    final repo = FakeSpaceMemoryRepository(snapshot());
    await _pump(tester, repo);

    await tester.tap(find.text('Speed up search'));
    await tester.pumpAndSettle();

    expect(repo.attached, [(SpaceMemoryAttachmentKind.ticket, 't2')]);
  });

  testWidgets('lays out right to left', (tester) async {
    final repo = FakeSpaceMemoryRepository(snapshot());
    await _pump(tester, repo, textDirection: TextDirection.rtl);

    expect(tester.takeException(), isNull);
    final title = tester.getTopRight(find.text('Runbook'));
    final heading = tester.getTopRight(find.text('Documents'));
    // Rows and headings start at the right edge.
    expect(title.dx, greaterThan(heading.dx - 40));
    expect(
      tester.getCenter(find.text('Runbook')).dx,
      greaterThan(tester.getCenter(find.byType(CcDialog)).dx),
    );
  });

  testWidgets('a readable chip opens its ticket', (tester) async {
    final repo = FakeSpaceMemoryRepository(
      snapshot(
        content: 'Notes',
        revision: 1,
        views: [
          readableTicket('t1', 'Fix login'),
          readableDocument('d1', 'Runbook'),
        ],
      ),
    );
    final router = GoRouter(
      initialLocation: '/',
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) => const CcToastScope(child: _panel),
        ),
        GoRoute(
          path: '/workspaces/:ws/tickets/:id',
          builder: (context, state) =>
              Text('ticket ${state.pathParameters['id']}'),
        ),
        GoRoute(
          path: '/workspaces/:ws/documents/:id',
          builder: (context, state) =>
              Text('document ${state.pathParameters['id']}'),
        ),
      ],
    );
    addTearDown(router.dispose);
    tester.view.physicalSize = const Size(1200, 1000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      ProviderScope(
        overrides: memoryOverrides(repo),
        child: testRouterWrap(router),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Fix login · In progress'));
    await tester.pumpAndSettle();

    expect(find.text('ticket t1'), findsOneWidget);
    expect(
      router.routerDelegate.currentConfiguration.uri.toString(),
      ticketDetailRoute(kWs, 't1'),
    );
  });
}
