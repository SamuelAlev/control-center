import 'package:cc_data/cc_data.dart' show RpcPlanRepository;
import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/dispatch/domain/plan/plan_document.dart';
import 'package:cc_domain/features/messaging/domain/ports/messaging_port.dart';
import 'package:cc_rpc/cc_rpc.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/presentation/ide/editor/messaging_tab_kinds.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/plan_bubble.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/messaging/providers/plan_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/editor/editor_tab.dart';
import 'package:control_center/shared/editor/editor_tab_opener.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

class _TestActiveWorkspaceNotifier extends ActiveWorkspaceIdNotifier {
  _TestActiveWorkspaceNotifier(this._id);
  final String? _id;
  @override
  String? build() => _id;
}

/// Records approve and reject; [refuse] is thrown by the next one.
class _Plans extends RpcPlanRepository {
  _Plans() : super(RemoteRpcClient(InProcessRpcChannel.pair().$2));

  final calls = <String>[];
  Object? refuse;

  @override
  Future<String?> approve({
    required String workspaceId,
    required String conversationId,
    required String planId,
  }) async {
    calls.add('approve:$workspaceId:$conversationId:$planId');
    if (refuse case final e?) {
      refuse = null;
      throw e;
    }
    return 'run-1';
  }

  @override
  Future<void> reject({
    required String workspaceId,
    required String conversationId,
    required String planId,
    String? reason,
  }) async {
    calls.add('reject:$workspaceId:$conversationId:$planId:${reason ?? ''}');
  }
}

/// Records refinement requests.
class _Messaging implements MessagingPort {
  final refined = <String>[];

  @override
  Future<void> refinePlan({
    required String workspaceId,
    required String spaceId,
    required String conversationId,
    required String feedback,
    String? senderUserId,
  }) async {
    refined.add('$workspaceId:$spaceId:$conversationId:$feedback');
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Message _planMessage(DateTime createdAt) => Message(
  id: 'msg-1',
  spaceId: 'ch',
  conversationId: 'conv-1',
  senderId: 'conv-1',
  senderType: SenderType.agent,
  content: 'plan submitted',
  messageType: MessageType.plan,
  metadata: const {'planId': 'plan-1'},
  createdAt: createdAt,
);

PlanDocument _plan({PlanDocumentStatus status = PlanDocumentStatus.proposed}) =>
    PlanDocument(
      id: 'plan-1',
      workspaceId: 'ws-1',
      conversationId: 'conv-1',
      goal: 'Ship the invoice importer',
      graph: const PlanGraph(
        nodes: [
          PlanNode(key: 'a', title: 'Parse', type: PlanNodeType.work),
          PlanNode(
            key: 'b',
            title: 'Import',
            type: PlanNodeType.work,
            dependsOn: ['a'],
          ),
        ],
      ),
      status: status,
      createdAt: DateTime(2026),
      updatedAt: DateTime(2026),
    );

typedef _Pumped = ({
  List<EditorTab> opened,
  _Plans plans,
  _Messaging messaging,
});

/// Pumps the bubble with a collecting [EditorTabOpenerScope] in place of the
/// messaging IDE layout, so "opens a tab" is observable. [hosted] false drops
/// the scope, standing in for a surface with no editor layout.
Future<_Pumped> _pump(
  WidgetTester tester, {
  required DateTime submittedAt,
  PlanDocumentStatus status = PlanDocumentStatus.proposed,
  bool hosted = true,
  bool demo = false,
  TextDirection textDirection = TextDirection.ltr,
}) async {
  final opened = <EditorTab>[];
  final plans = _Plans();
  final messaging = _Messaging();
  final bubble = PlanBubble(message: _planMessage(submittedAt));
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        activeWorkspaceIdProvider.overrideWith(
          () => _TestActiveWorkspaceNotifier('ws-1'),
        ),
        isDemoServerProvider.overrideWithValue(demo),
        planRepositoryProvider.overrideWithValue(plans),
        messagingServiceProvider.overrideWithValue(messaging),
        planDocumentProvider((
          workspaceId: 'ws-1',
          conversationId: 'conv-1',
          planId: 'plan-1',
        )).overrideWith(
          (ref) => Stream<PlanDocument?>.value(_plan(status: status)),
        ),
      ],
      child: CcTheme(
        data: CcThemeData.light(),
        child: MaterialApp(
          localizationsDelegates: appLocalizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Directionality(
            textDirection: textDirection,
            child: Scaffold(
              body: CcToastScope(
                child: hosted
                    ? EditorTabOpenerScope(
                        opener: EditorTabOpener(opened.add),
                        child: bubble,
                      )
                    : bubble,
              ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return (opened: opened, plans: plans, messaging: messaging);
}

void main() {
  late AppLocalizations l10n;

  setUpAll(() async {
    l10n = await appLocalizationsDelegate.load(const Locale('en'));
  });

  testWidgets('renders the plan as one compact row with its decisions', (
    tester,
  ) async {
    await _pump(tester, submittedAt: DateTime(2026));

    expect(find.text('Ship the invoice importer'), findsOneWidget);
    expect(find.textContaining('2 steps'), findsOneWidget);
    expect(find.text(l10n.planOpen), findsOneWidget);
    expect(find.text(l10n.planApproveAndRun), findsOneWidget);
    expect(find.text(l10n.refinePlan), findsOneWidget);
    expect(find.text(l10n.planReject), findsOneWidget);
    expect(find.text('Open in Plan Studio'), findsNothing);
  });

  testWidgets('a decided plan offers no decision', (tester) async {
    await _pump(
      tester,
      submittedAt: DateTime(2026),
      status: PlanDocumentStatus.approved,
    );

    expect(find.text(l10n.planOpen), findsOneWidget);
    expect(find.text(l10n.planApproveAndRun), findsNothing);
    expect(find.text(l10n.planReject), findsNothing);
  });

  testWidgets('a demo server offers no decision', (tester) async {
    await _pump(tester, submittedAt: DateTime(2026), demo: true);

    expect(find.text(l10n.planApproveAndRun), findsNothing);
  });

  testWidgets('approve calls messaging.approvePlan for the conversation', (
    tester,
  ) async {
    final pumped = await _pump(tester, submittedAt: DateTime(2026));

    await tester.tap(find.text(l10n.planApproveAndRun));
    await tester.pumpAndSettle();

    expect(pumped.plans.calls, ['approve:ws-1:conv-1:plan-1']);
  });

  testWidgets('a plan decided elsewhere says so', (tester) async {
    final pumped = await _pump(tester, submittedAt: DateTime(2026));
    pumped.plans.refuse = RemoteRpcException(-32009, 'decided', {
      'kind': planAlreadyDecidedKind,
    });

    await tester.tap(find.text(l10n.planApproveAndRun));
    await tester.pumpAndSettle();

    expect(find.text(l10n.refusalPlanAlreadyDecided), findsOneWidget);
  });

  testWidgets('reject asks for an optional reason and sends it', (
    tester,
  ) async {
    final pumped = await _pump(tester, submittedAt: DateTime(2026));

    await tester.tap(find.text(l10n.planReject));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('plan-feedback-field')),
      'Too broad',
    );
    await tester.tap(find.text(l10n.planReject).last);
    await tester.pumpAndSettle();

    expect(pumped.plans.calls, ['reject:ws-1:conv-1:plan-1:Too broad']);
  });

  testWidgets('refine sends the feedback to the plan conversation', (
    tester,
  ) async {
    final pumped = await _pump(tester, submittedAt: DateTime(2026));

    await tester.tap(find.text(l10n.refinePlan));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byKey(const ValueKey('plan-feedback-field')),
      'Split the import step',
    );
    await tester.pump();
    await tester.tap(find.text(l10n.send));
    await tester.pumpAndSettle();

    // The plan's own conversation, never the space's standing one.
    expect(pumped.messaging.refined, ['ws-1:ch:conv-1:Split the import step']);
    expect(pumped.plans.calls, isEmpty);
  });

  testWidgets('"Open plan" opens a plan tab in the host layout', (
    tester,
  ) async {
    final pumped = await _pump(tester, submittedAt: DateTime(2026));
    expect(pumped.opened, isEmpty, reason: 'an old plan must not auto-open');

    await tester.tap(find.text(l10n.planOpen));
    await tester.pumpAndSettle();

    final tab = pumped.opened.single;
    expect(tab.kind, MessagingTabKinds.plan);
    expect(tab.dedupKey, 'plan:plan-1');
    expect(tab.args['planId'], 'plan-1');
    expect(tab.args['conversationId'], 'conv-1');
    expect(tab.label, 'Ship the invoice importer');
  });

  testWidgets('a plan that just landed opens its tab on arrival', (
    tester,
  ) async {
    final pumped = await _pump(tester, submittedAt: DateTime.now());

    expect(pumped.opened.single.dedupKey, 'plan:plan-1');
  });

  testWidgets('an already-approved plan never auto-opens', (tester) async {
    final pumped = await _pump(
      tester,
      submittedAt: DateTime.now(),
      status: PlanDocumentStatus.approved,
    );

    expect(pumped.opened, isEmpty);
  });

  testWidgets('with no host layout the row renders without Open plan', (
    tester,
  ) async {
    final pumped = await _pump(
      tester,
      submittedAt: DateTime(2026),
      hosted: false,
    );

    expect(pumped.opened, isEmpty);
    expect(find.text(l10n.planOpen), findsNothing);
    expect(find.text(l10n.planApproveAndRun), findsOneWidget);
  });

  testWidgets('lays out right to left', (tester) async {
    await _pump(
      tester,
      submittedAt: DateTime(2026),
      textDirection: TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
    final approve = tester.getTopRight(find.text(l10n.planApproveAndRun)).dx;
    final reject = tester.getTopRight(find.text(l10n.planReject)).dx;
    expect(approve, lessThan(reject));
  });
}
