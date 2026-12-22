@TestOn('browser')
library;

import 'package:cc_domain/core/domain/value_objects/workspace_role.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/plan_goal_providers.dart';
import 'package:cc_remote/widgets/conversation_progress/progress_plan.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import 'work_test_host.dart';

const _scope = (workspaceId: ws, spaceId: 's1', conversationId: 'c1');

PlanDocument _plan({PlanDocumentStatus status = PlanDocumentStatus.proposed}) =>
    PlanDocument(
      id: 'p1',
      workspaceId: ws,
      conversationId: 'c1',
      goal: 'Fix the cart totals',
      status: status,
      clarifications: const [
        PlanClarification(question: 'Which currency?', answer: 'Euros'),
      ],
      graph: const PlanGraph(
        nodes: [
          PlanNode(
            key: 'read',
            title: 'Read the cart',
            type: PlanNodeType.work,
          ),
          PlanNode(
            key: 'fix',
            title: 'Fix the rounding',
            type: PlanNodeType.work,
            dependsOn: ['read'],
          ),
        ],
      ),
      createdAt: DateTime.utc(2026, 12),
      updatedAt: DateTime.utc(2026, 12),
    );

void main() {
  late AppLocalizations l;
  WorkRpcHost? host;
  WorkRpcHost rpc() => host ??= WorkRpcHost();

  setUpAll(() async => l = await english());
  setUp(() => host = null);
  tearDown(() => host?.close());

  Future<void> pump(
    WidgetTester tester,
    PlanDocument? plan, {
    WorkspaceRole role = WorkspaceRole.member,
    TextDirection? direction,
  }) async {
    rpc().answer = (op, args) => switch (op) {
      'messaging.approvePlan' => {'run_id': 'r1'},
      _ => const {'ok': true},
    };
    await pumpWork(
      tester,
      const ProgressPlan(scope: _scope, planId: 'p1'),
      direction: direction,
      overrides: [
        ...workOverrides(rpc(), role: role),
        phonePlanProvider((
          scope: _scope,
          planId: 'p1',
        )).overrideWith((ref) => Stream.value(plan)),
      ],
    );
  }

  testWidgets('reads the goal, clarifications and steps in order', (
    tester,
  ) async {
    await pump(tester, _plan(), direction: TextDirection.rtl);
    expect(find.text('Fix the cart totals'), findsOneWidget);
    expect(find.text(l.mobilePlanProposed), findsOneWidget);
    expect(find.text('Which currency?'), findsOneWidget);
    expect(find.text('Read the cart'), findsOneWidget);
    expect(find.text(l.mobilePlanDependsOn('Read the cart')), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Read the cart')).dy,
      lessThan(tester.getTopLeft(find.text('Fix the rounding')).dy),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('Approve and run asks first, then calls messaging.approvePlan', (
    tester,
  ) async {
    await pump(tester, _plan());
    await tapLabel(tester, l.mobilePlanApproveAndRun);
    expect(find.text(l.mobilePlanApproveConfirmTitle), findsOneWidget);
    expect(rpc().ops, isEmpty);
    await tapLabel(tester, l.mobilePlanApproveAndRun);
    expect(rpc().ops, ['messaging.approvePlan']);
    expect(rpc().sent.single.args, {
      'workspace_id': ws,
      'conversation_id': 'c1',
      'plan_id': 'p1',
    });
  });

  testWidgets('Reject calls messaging.rejectPlan', (tester) async {
    await pump(tester, _plan());
    await tapLabel(tester, l.mobilePlanReject);
    expect(find.text(l.mobilePlanRejectConfirm), findsOneWidget);
    await tapLabel(tester, l.mobilePlanReject);
    expect(rpc().ops, ['messaging.rejectPlan']);
    expect(rpc().sent.single.args['plan_id'], 'p1');
    expect(rpc().sent.single.args['conversation_id'], 'c1');
  });

  testWidgets('a plan decided elsewhere is refused in words', (tester) async {
    await pump(tester, _plan());
    rpc().refuse = 'plan_already_decided';
    await tapLabel(tester, l.mobilePlanApproveAndRun);
    await tapLabel(tester, l.mobilePlanApproveAndRun);
    expect(find.text(l.refusalPlanAlreadyDecided), findsOneWidget);
    expect(find.textContaining('Refused in English'), findsNothing);
  });

  testWidgets('a decided plan or a read-only member offers no decision', (
    tester,
  ) async {
    await pump(tester, _plan(status: PlanDocumentStatus.approved));
    expect(find.text(l.mobilePlanApproved), findsOneWidget);
    expect(find.text(l.mobilePlanApproveAndRun), findsNothing);
    await pump(tester, _plan(), role: WorkspaceRole.viewer);
    expect(find.text(l.mobilePlanApproveAndRun), findsNothing);
    expect(find.text(l.mobilePlanReject), findsNothing);
  });

  testWidgets('a plan that is gone says so', (tester) async {
    await pump(tester, null);
    expect(find.text(l.mobilePlanMissing), findsOneWidget);
  });
}
