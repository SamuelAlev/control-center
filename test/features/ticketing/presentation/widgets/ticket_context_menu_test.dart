import 'package:cc_domain/cc_domain.dart' show RunSettingsMissingException;
import 'package:cc_domain/core/domain/events/domain_event_bus.dart';
import 'package:cc_domain/features/ticketing/domain/entities/project.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_collaborator.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_link.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_priority.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_provider.dart';
import 'package:cc_domain/features/ticketing/domain/entities/ticket_status.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_link_repository.dart';
import 'package:cc_domain/features/ticketing/domain/repositories/ticket_repository.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_link_service.dart';
import 'package:cc_domain/features/ticketing/domain/services/ticket_workflow_service.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_context_menu.dart';
import 'package:control_center/features/ticketing/presentation/widgets/ticket_context_menu_keys.dart';
import 'package:control_center/features/ticketing/providers/ticket_assignee_providers.dart';
import 'package:control_center/features/ticketing/providers/ticketing_providers.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';
import '../helpers/ticket_people.dart';

// ---------------------------------------------------------------------------
// Test doubles
// ---------------------------------------------------------------------------

class _FakeTicketRepository implements TicketRepository {
  @override
  Future<void> insert(Ticket ticket) async {}
  @override
  Future<void> update(Ticket ticket, {int? expectedVersion}) async {}
  @override
  Future<void> upsertMirror(Ticket ticket) async {}
  @override
  Future<void> delete(String ticketId, {required String workspaceId}) async {}
  @override
  Future<Ticket?> getById(String workspaceId, String id) async => null;
  @override
  Future<Ticket?> getByExternal(TicketProvider p, String ek) async => null;
  @override
  Future<List<Ticket>> forAssignee(String ws, String userId) async => [];
  @override
  Future<List<Ticket>> childrenOf(String ws, String p) async => [];
  @override
  Stream<List<Ticket>> watchForWorkspace(String ws) => const Stream.empty();
  @override
  Stream<List<Ticket>> watchByStatus(String ws, TicketStatus s) =>
      const Stream.empty();
  @override
  Stream<List<Ticket>> watchByAssignee(String ws, String a) =>
      const Stream.empty();
  @override
  Future<void> addCollaborator(
    String workspaceId,
    TicketCollaborator c,
  ) async {}
  @override
  Future<void> removeCollaborator(
    String workspaceId,
    String t,
    String a,
  ) async {}
  @override
  Stream<List<TicketCollaborator>> watchCollaborators(
    String workspaceId,
    String t,
  ) => const Stream.empty();
  @override
  Future<List<TicketCollaborator>> getCollaborators(
    String workspaceId,
    String t,
  ) async => [];
}

class _FakeTicketLinkRepository implements TicketLinkRepository {
  @override
  Future<void> insert(TicketLink link) async {}
  @override
  Future<int> deleteById(String id, {required String workspaceId}) async => 0;
  @override
  Future<int> deleteByEndpoints({
    required String workspaceId,
    required String sourceTicketId,
    required String targetTicketId,
    required TicketLinkType type,
  }) async => 0;
  @override
  Future<List<TicketLink>> getForTicket(String ws, String t) async => [];
  @override
  Stream<List<TicketLink>> watchForTicket(String ws, String t) =>
      const Stream.empty();
}

// ---------------------------------------------------------------------------
// Helpers
// ---------------------------------------------------------------------------

const _ws = 'ws1';

Ticket _ticket({
  String id = 't1',
  String title = 'Test ticket',
  TicketStatus status = TicketStatus.open,
  TicketPriority priority = TicketPriority.none,
  String? assignedUserId,
  String? projectId,
  String? spaceId,
  String? conversationId,
}) => Ticket(
  id: id,
  workspaceId: _ws,
  title: title,
  status: status,
  priority: priority,
  assignedUserId: assignedUserId,
  projectId: projectId,
  spaceId: spaceId,
  conversationId: conversationId,
  createdAt: DateTime(2026, 1, 1),
  updatedAt: DateTime(2026, 1, 1),
);

Widget _wrap(Widget child, {TicketAiStarter? starter}) => ProviderScope(
  overrides: [
    if (starter != null) ticketAiStarterProvider.overrideWithValue(starter),
    ticketWorkflowServiceProvider.overrideWithValue(
      TicketWorkflowService(
        repository: _FakeTicketRepository(),
        eventBus: DomainEventBus(),
      ),
    ),
    ticketLinkServiceProvider.overrideWithValue(
      TicketLinkService(
        linkRepository: _FakeTicketLinkRepository(),
        ticketRepository: _FakeTicketRepository(),
      ),
    ),
    ...ticketPeopleOverrides(others: [ticketTestMember('u-ada', 'Ada')]),
    workspaceProjectsProvider.overrideWith(
      (ref, ws) => Stream.value(const <Project>[]),
    ),
  ],
  child: testWrap(child),
);

Future<void> _openMenu(
  WidgetTester tester,
  Ticket ticket, {
  Offset position = const Offset(400, 300),
  TicketAiStarter? starter,
}) async {
  var opened = false;
  await tester.pumpWidget(
    _wrap(
      starter: starter,
      Consumer(
        builder: (context, ref, _) {
          // The ticket screens keep the people list warm; the menu reads it.
          if (ref.watch(ticketAssigneesProvider(_ws)).isEmpty || opened) {
            return const SizedBox.expand();
          }
          opened = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showTicketContextMenu(
              context: context,
              ref: ref,
              position: position,
              ticket: ticket,
              workspaceId: _ws,
            );
          });
          return const SizedBox.expand();
        },
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

/// Creates a mouse gesture and moves it to [target], crossing boundary.
Future<TestGesture> _mouseTo(WidgetTester tester, Finder target) async {
  final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
  addTearDown(gesture.removePointer);
  // Move to origin to ensure we start outside any MouseRegion.
  await gesture.moveTo(Offset.zero);
  await tester.pump();
  // Move to target center.
  await gesture.moveTo(tester.getCenter(target));
  await tester.pump();
  await tester.pump();
  return gesture;
}

void _setupView(WidgetTester tester) {
  tester.view.physicalSize = const Size(1200, 800);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}

// ---------------------------------------------------------------------------
// Tests
// ---------------------------------------------------------------------------

void main() {
  group('rendering', () {
    testWidgets('shows the context menu panel', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      expect(find.byType(Container), findsWidgets);
      expect(find.text('Status'), findsOneWidget);
      expect(find.text('Priority'), findsOneWidget);
      expect(find.text('Assignee'), findsOneWidget);
    });

    testWidgets('shows all top-level menu sections', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      expect(find.text('Status'), findsOneWidget);
      expect(find.text('Priority'), findsOneWidget);
      expect(find.text('Assignee'), findsOneWidget);
      expect(find.text('Project'), findsOneWidget);
      expect(find.text('Relate to'), findsOneWidget);
      expect(find.text('Copy ID'), findsOneWidget);
      expect(find.text('Delete'), findsOneWidget);
    });
  });

  group('state-based visibility', () {
    testWidgets('checkmark for current status in main menu', (tester) async {
      _setupView(tester);
      // When status is "inProgress", the status submenu launcher does
      // NOT show a check; only submenu items have checks. But the top-level
      // layout should have no checks initially since no submenu is open.
      await _openMenu(tester, _ticket(status: TicketStatus.inProgress));

      // No submenus open yet, so no checkmarks visible.
      expect(find.byIcon(AppIcons.check), findsNothing);
    });

    testWidgets('delete row has trash icon', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      expect(find.text('Delete'), findsOneWidget);
      expect(find.byIcon(AppIcons.trash2), findsOneWidget);
    });
    testWidgets('does not show menu before opening', (tester) async {
      _setupView(tester);
      // Just pump the wrapper without triggering the menu.
      await tester.pumpWidget(_wrap(const SizedBox.expand()));
      await tester.pump();

      expect(find.text('Status'), findsNothing);
      expect(find.text('Delete'), findsNothing);
    });

    testWidgets('menu renders with correct icon set for submenus', (
      tester,
    ) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      // Verify specific icons on the main panel.
      expect(find.byIcon(AppIcons.circleDashed), findsOneWidget); // Status
      expect(find.byIcon(AppIcons.signalHigh), findsOneWidget); // Priority
      expect(find.byIcon(AppIcons.userRound), findsOneWidget); // Assignee
      expect(find.byIcon(AppIcons.box), findsOneWidget); // Project
      expect(
        find.byIcon(AppIcons.gitCompareArrows),
        findsOneWidget,
      ); // Relate to
      expect(find.byIcon(AppIcons.clipboard), findsOneWidget); // Copy ID
      expect(find.byIcon(AppIcons.trash2), findsOneWidget); // Delete
    });
  });

  group('interactions', () {
    testWidgets('tapping outside dismisses the menu', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      expect(find.text('Status'), findsOneWidget);

      await tester.tapAt(const Offset(10, 10));
      await tester.pump();
      await tester.pump();

      expect(find.text('Status'), findsNothing);
    });

    testWidgets('pressing Esc dismisses the menu', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      expect(find.text('Status'), findsOneWidget);

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      await tester.pump();

      expect(find.text('Status'), findsNothing);
    });

    testWidgets('chevron icons on submenu launchers', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      // Status, Priority, Assignee, Project, Relate to = 5 submenus.
      expect(find.byIcon(AppIcons.chevronRight), findsNWidgets(5));
    });

    testWidgets('verify no checks when no submenu open', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket(status: TicketStatus.open));

      // No submenu is open initially, so no checkmark icons are visible.
      expect(find.byIcon(AppIcons.check), findsNothing);
    });
  });

  group('keyboard', () {
    Future<FocusNode> pumpRow(WidgetTester tester) async {
      final row = FocusNode(debugLabel: 'ticket row');
      addTearDown(row.dispose);
      await tester.pumpWidget(
        _wrap(
          Align(
            alignment: AlignmentDirectional.topStart,
            child: TicketContextMenuKeys(
              ticket: _ticket(),
              workspaceId: _ws,
              child: CcTappable(
                focusNode: row,
                onPressed: () {},
                builder: (context, _) => const Text('Row'),
              ),
            ),
          ),
        ),
      );
      row.requestFocus();
      await tester.pump();
      return row;
    }

    for (final (name, open) in [
      (
        'Shift+F10',
        () async {
          await simulateKeyDownEvent(LogicalKeyboardKey.shiftLeft);
          await simulateKeyDownEvent(LogicalKeyboardKey.f10);
          await simulateKeyUpEvent(LogicalKeyboardKey.f10);
          await simulateKeyUpEvent(LogicalKeyboardKey.shiftLeft);
        },
      ),
      (
        'the Menu key',
        () async {
          await simulateKeyDownEvent(LogicalKeyboardKey.contextMenu);
          await simulateKeyUpEvent(LogicalKeyboardKey.contextMenu);
        },
      ),
    ]) {
      testWidgets('$name on a focused row opens its menu', (tester) async {
        _setupView(tester);
        await pumpRow(tester);
        await open();
        await tester.pump();
        await tester.pump();
        expect(find.text('Status'), findsOneWidget);
      });
    }

    testWidgets('the menu is operable and gives focus back on Esc', (
      tester,
    ) async {
      _setupView(tester);
      final handle = tester.ensureSemantics();
      final row = await pumpRow(tester);
      await simulateKeyDownEvent(LogicalKeyboardKey.contextMenu);
      await simulateKeyUpEvent(LogicalKeyboardKey.contextMenu);
      await tester.pump();
      await tester.pump();
      expect(row.hasFocus, isFalse, reason: 'focus moved into the menu');

      final status = find.text('Status');
      expect(
        tester.getSemantics(status),
        isSemantics(isButton: true, hasExpandedState: true, isExpanded: false),
      );
      Focus.of(tester.element(status)).requestFocus();
      await tester.pump();
      await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      await tester.pump();
      expect(find.text('Backlog'), findsOneWidget);
      expect(
        tester.getSemantics(status),
        isSemantics(hasExpandedState: true, isExpanded: true),
      );

      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
      await tester.pump();
      expect(find.text('Status'), findsNothing);
      expect(row.hasPrimaryFocus, isTrue);
      handle.dispose();
    });
  });

  group('submenu interactions', () {
    testWidgets('hovering a submenu row opens submenu panel', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      // Hover over 'Status' row.
      final statusFinder = find.text('Status');
      expect(statusFinder, findsOneWidget);
      await _mouseTo(tester, statusFinder);

      // Submenu items should appear.
      expect(find.text('Backlog'), findsOneWidget);
      expect(find.text('To do'), findsOneWidget);
    });

    testWidgets('copy ID does not crash', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      // Tap 'Copy ID' — the async handler calls dismiss() and then
      // Clipboard.setData + SnackBar. Just verify it doesn't throw.
      await tester.tap(find.text('Copy ID'));
      await tester.pump(const Duration(milliseconds: 500));

      expect(tester.takeException(), isNull);
    });

    testWidgets('status submenu renders all statuses', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      // Hover over Status.
      await _mouseTo(tester, find.text('Status'));

      // Verify status items.
      expect(find.text('Backlog'), findsOneWidget);
      expect(find.text('To do'), findsOneWidget);
      expect(find.text('In progress'), findsOneWidget);
      expect(find.text('Blocked'), findsOneWidget);
      expect(find.text('In review'), findsOneWidget);
      expect(find.text('Done'), findsOneWidget);
      expect(find.text('Cancelled'), findsOneWidget);
    });

    testWidgets('priority submenu renders all priorities', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      // Hover over Priority.
      await _mouseTo(tester, find.text('Priority'));

      // Verify priority items.
      expect(find.text('None'), findsOneWidget);
      expect(find.text('Urgent'), findsOneWidget);
      expect(find.text('High'), findsOneWidget);
      expect(find.text('Medium'), findsOneWidget);
      expect(find.text('Low'), findsOneWidget);
    });

    testWidgets('assignee submenu shows unassigned and you', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      // Hover over Assignee.
      await _mouseTo(tester, find.text('Assignee'));

      // Verify assignee items: people only, the current person as "You".
      expect(find.text('Unassigned'), findsOneWidget);
      expect(find.text('You'), findsOneWidget);
      expect(find.text('Ada'), findsOneWidget);
    });

    testWidgets('delete row is present with destructive styling', (
      tester,
    ) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      // Verify delete row exists.
      expect(find.text('Delete'), findsOneWidget);
      expect(find.byIcon(AppIcons.trash2), findsOneWidget);
    });
  });

  group('start with AI', () {
    testWidgets('an open ticket offers Start with AI', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket());

      expect(find.text('Start with AI'), findsOneWidget);
      expect(find.text('Open conversation'), findsNothing);
    });

    testWidgets('a started ticket offers its conversation instead', (
      tester,
    ) async {
      _setupView(tester);
      await _openMenu(
        tester,
        _ticket(spaceId: 'space-1', conversationId: 'conv-1'),
      );

      expect(find.text('Open conversation'), findsOneWidget);
      expect(find.text('Start with AI'), findsNothing);
    });

    testWidgets('a closed ticket offers neither', (tester) async {
      _setupView(tester);
      await _openMenu(tester, _ticket(status: TicketStatus.done));

      expect(find.text('Start with AI'), findsNothing);
      expect(find.text('Open conversation'), findsNothing);
    });

    testWidgets('without a default model it offers the Models page', (
      tester,
    ) async {
      _setupView(tester);
      final calls = <String>[];
      await _openMenu(
        tester,
        _ticket(),
        starter: ({required workspaceId, required ticketId}) async {
          calls.add('$workspaceId/$ticketId');
          throw const RunSettingsMissingException();
        },
      );

      await tester.tap(find.text('Start with AI'));
      await tester.pumpAndSettle();

      expect(calls, ['$_ws/t1']);
      expect(find.text('No default model'), findsOneWidget);
      expect(find.text('Open model settings'), findsOneWidget);
    });
  });
}
