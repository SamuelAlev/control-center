import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/entities/workspace.dart';
import 'package:cc_domain/features/messaging/domain/repositories/messaging_repository.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_code_review_comment.dart';
import 'package:cc_domain/features/pr_review/domain/entities/pr_user.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_rpc/cc_rpc.dart' show RemoteRpcException;
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_accordion_item.dart';
import 'package:control_center/features/pr_review/presentation/widgets/review_finding_header.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

const testPayload = ReviewNodePayload(
  kind: ReviewNodeKind.bug,
  priority: ReviewNodePriority.p0,
  confidence: 0.9,
  anchor: ReviewNodeAnchor(filePath: 'lib/foo.dart', lineNumber: 42),
  status: ReviewNodeStatus.open,
);

final testMessage = Message(
  id: 'msg-1',
  spaceId: 'ch-1',
  conversationId: 'ch-1',
  senderId: 'agent-1',
  senderType: SenderType.agent,
  content: 'This is a bug finding',
  messageType: MessageType.reviewNode,
  metadata: {
    'nodeType': 'bug',
    'priority': 'p0',
    'confidence': 0.9,
    'status': 'open',
    'filePath': 'lib/foo.dart',
    'lineNumber': 42,
  },
  createdAt: DateTime(2024, 1, 1),
);

class _ReviewWorkspaceId extends ActiveWorkspaceIdNotifier {
  @override
  String? build() => 'ws';
}

/// Refuses every send with [kind], as the server answers a reply into an
/// archived conversation or space.
class _RefusingRepository implements MessagingRepository {
  _RefusingRepository(this.kind);

  final String kind;
  int sends = 0;

  @override
  Future<String> sendMessage({
    required String workspaceId,
    required String spaceId,
    required String content,
    required String senderId,
    required String senderType,
    String? conversationId,
    String messageType = 'text',
    Map<String, dynamic>? metadata,
    String? id,
  }) async {
    sends++;
    throw RemoteRpcException(-32602, 'refused', {'kind': kind});
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

Widget _buildTestApp(
  Widget child, {
  List<Message> spaceMessages = const [],
  MessagingRepository? repository,
}) {
  return ProviderScope(
    overrides: [
      if (repository != null)
        messagingRepositoryProvider.overrideWithValue(repository),
      activeWorkspaceIdProvider.overrideWith(_ReviewWorkspaceId.new),
      workspacesProvider.overrideWith(
        (ref) => const Stream<List<Workspace>>.empty(),
      ),
      spaceWideMessagesProvider.overrideWith(
        (ref, spaceId) => Stream.value(spaceMessages),
      ),
    ],
    child: MaterialApp(
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      builder: (context, child) =>
          CcTheme(data: CcThemeData.light(), child: child!),
      home: CcTheme(
        data: CcThemeData.light(),
        child: Scaffold(body: CcToastScope(child: child)),
      ),
    ),
  );
}

ReviewAccordionItem _buildWidget({
  ReviewNodePayload? payload,
  Message? message,
  bool isSelected = false,
  ValueChanged<bool>? onToggleSelect,
  VoidCallback? onFix,
  VoidCallback? onComment,
  bool alwaysExpanded = false,
  List<PrCodeReviewComment> githubReplies = const [],
}) {
  return ReviewAccordionItem(
    alwaysExpanded: alwaysExpanded,
    githubReplies: githubReplies,
    message: message ?? testMessage,
    payload: payload ?? testPayload,
    spaceId: 'ch-1',
    isSelected: isSelected,
    onToggleSelect: onToggleSelect ?? ((_) {}),
    fetchFileContent: (_) async => '',
    onFix: onFix ?? (() {}),
    onComment: onComment ?? (() {}),
  );
}

void main() {
  testWidgets('replies from the pull request read as part of the discussion, '
      'ahead of the in-app notes', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(
        _buildWidget(
          alwaysExpanded: true,
          githubReplies: [
            PrCodeReviewComment(
              id: 2,
              body: 'The caller validates it.',
              user: const PrUser(login: 'dana', avatarUrl: ''),
              path: 'lib/foo.dart',
              position: null,
              createdAt: DateTime(2024, 1, 2),
              inReplyToId: 1,
            ),
          ],
        ),
        spaceMessages: [
          Message(
            id: 'note-1',
            spaceId: 'ch-1',
            conversationId: 'ch-1',
            senderId: 'user',
            senderType: SenderType.user,
            content: 'Checked, agreed.',
            messageType: MessageType.text,
            metadata: const {'reviewNodeId': 'msg-1'},
            createdAt: DateTime(2024, 1, 3),
          ),
        ],
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Discussion'), findsOneWidget);
    expect(find.text('dana'), findsOneWidget);
    final reply = find.textContaining(
      'The caller validates it.',
      findRichText: true,
    );
    expect(reply, findsOneWidget);
    expect(
      tester.getTopLeft(reply).dy,
      lessThan(tester.getTopLeft(find.text('Checked, agreed.')).dy),
    );
  });

  testWidgets('confirmers read as numbered reviewers, never as ids, and the '
      'system note that restates them is not discussion', (tester) async {
    const confirmer = 'e39a5005-0861-4495-8879-3c52058d84fe/main';
    Message linked(String id, String content, {required bool system}) =>
        Message(
          id: id,
          spaceId: 'ch-1',
          conversationId: 'ch-1',
          senderId: system ? 'system' : 'main',
          senderType: system ? SenderType.system : SenderType.agent,
          content: content,
          messageType: system ? MessageType.system : MessageType.text,
          metadata: const {'reviewNodeId': 'msg-1'},
          createdAt: DateTime(2024, 1, 2),
        );
    await tester.pumpWidget(
      _buildTestApp(
        SingleChildScrollView(
          child: _buildWidget(
            payload: testPayload.copyWith(confirmedBy: const [confirmer]),
          ),
        ),
        spaceMessages: [
          linked(
            'note',
            '✅ Agent `$confirmer` confirmed this finding.',
            system: true,
          ),
          linked('reply', 'Same failure on the retry path.', system: false),
        ],
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Confirmed by'), findsOneWidget);
    // The confirmer is numbered, the reply's author reads as its model (none
    // recorded here), and no principal id shows.
    expect(find.text('Reviewer 1'), findsOneWidget);
    expect(find.text('Assistant'), findsWidgets);
    expect(find.textContaining(confirmer), findsNothing);
    expect(find.text('Same failure on the retry path.'), findsOneWidget);
  });

  testWidgets('a reply the server refuses (archived space) is said, and the '
      'reply stays in the field', (tester) async {
    final l10n = await appLocalizationsDelegate.load(const Locale('en'));
    final repository = _RefusingRepository('space_archived');
    await tester.pumpWidget(
      _buildTestApp(_buildWidget(), repository: repository),
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(CcButton, 'Reply'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(CcTextField), 'Still failing here');
    await tester.tap(find.bySemanticsLabel(l10n.send));
    await tester.pump();
    await tester.pump();
    expect(repository.sends, 1);
    expect(find.text(l10n.refusalSpaceArchived), findsOneWidget);
    expect(
      tester.widget<CcTextField>(find.byType(CcTextField)).controller?.text,
      'Still failing here',
    );
    await tester.pump(const Duration(seconds: 6));
  });

  testWidgets('finding reply survives remount and stays with its finding', (
    tester,
  ) async {
    final target = ValueNotifier<String?>('msg-1');
    addTearDown(target.dispose);
    await tester.pumpWidget(
      _buildTestApp(
        ValueListenableBuilder<String?>(
          valueListenable: target,
          builder: (_, id, _) {
            if (id == null) {
              return const SizedBox.shrink();
            }
            final message = Message(
              id: id,
              spaceId: 'ch-1',
              conversationId: 'ch-1',
              senderId: 'agent-1',
              senderType: SenderType.agent,
              content: 'Finding',
              messageType: MessageType.reviewNode,
              metadata: testMessage.metadata,
              createdAt: testMessage.createdAt,
            );
            return _buildWidget(message: message);
          },
        ),
      ),
    );
    await tester.pump();
    await tester.tap(find.widgetWithText(CcButton, 'Reply'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(CcTextField), 'reply to first finding');
    target.value = null;
    await tester.pump();
    target.value = 'msg-1';
    await tester.pump();
    expect(
      tester.widget<CcTextField>(find.byType(CcTextField)).controller?.text,
      'reply to first finding',
    );
    target.value = 'msg-2';
    await tester.pumpAndSettle();
    expect(find.byType(CcTextField), findsNothing);
    target.value = 'msg-1';
    await tester.pumpAndSettle();
    expect(
      tester.widget<CcTextField>(find.byType(CcTextField)).controller?.text,
      'reply to first finding',
    );
  });

  testWidgets('collapsed row renders kind label', (tester) async {
    await tester.pumpWidget(_buildTestApp(_buildWidget()));
    await tester.pump();
    expect(find.text('Bug'), findsOneWidget);
  });

  testWidgets('collapsed row renders severity label', (tester) async {
    await tester.pumpWidget(_buildTestApp(_buildWidget()));
    await tester.pump();
    expect(find.text('Critical'), findsOneWidget);
  });

  testWidgets('row renders file path', (tester) async {
    await tester.pumpWidget(_buildTestApp(_buildWidget()));
    await tester.pump();
    // Findings open by default now, so the path is on the row AND on the
    // expanded body's anchor.
    expect(
      find.byWidgetPredicate(
        (w) => w is Text && (w.data?.contains('lib/foo.dart') ?? false),
      ),
      findsWidgets,
    );
  });

  testWidgets('collapsed row renders status pill', (tester) async {
    await tester.pumpWidget(_buildTestApp(_buildWidget()));
    await tester.pump();
    expect(find.text('Open'), findsOneWidget);
  });

  testWidgets('a finding opens by default and folds on tap', (tester) async {
    // A review is read by working down its findings, so the body is there to
    // begin with; the chevron is for folding away what you have dealt with.
    await tester.pumpWidget(_buildTestApp(_buildWidget()));
    await tester.pump();
    Finder body() => find.widgetWithText(CcButton, 'Fix');
    expect(body(), findsOneWidget);

    await tester.tap(find.text('Bug'));
    await tester.pumpAndSettle();
    expect(body(), findsNothing);

    await tester.tap(find.text('Bug'));
    await tester.pump();
    expect(body(), findsOneWidget);
  });

  testWidgets('the row carries the finding’s own headline', (tester) async {
    // A column of rows reading `BUG · P1 · 85% · path` is a column of identical
    // rows; the summary is the only thing that tells two findings apart. It
    // stays on the row while the finding is open too — the row is a PINNED
    // sliver header, so it is what names the body scrolling under it.
    await tester.pumpWidget(_buildTestApp(_buildWidget()));
    await tester.pump();
    final header = tester.widget<ReviewFindingHeader>(
      find.byType(ReviewFindingHeader),
    );
    expect(header.summary, 'This is a bug finding');
  });

  testWidgets('the body does not restate what the row already says', (
    tester,
  ) async {
    await tester.pumpWidget(_buildTestApp(_buildWidget()));
    await tester.pump();
    // Severity, confidence and status live on the row exactly once.
    expect(find.text('Critical'), findsOneWidget);
    expect(find.text('90%'), findsOneWidget);
    expect(find.text('Open'), findsOneWidget);
  });

  testWidgets('alwaysExpanded drops the collapse affordance', (tester) async {
    await tester.pumpWidget(_buildTestApp(_buildWidget(alwaysExpanded: true)));
    await tester.pump();
    expect(find.text('Bug'), findsNothing, reason: 'no collapsed row');
    expect(find.text('This is a bug finding'), findsOneWidget);
  });

  testWidgets('markdown body rendered', (tester) async {
    await tester.pumpWidget(_buildTestApp(_buildWidget()));
    await tester.pump();
    // Twice, by design: once as the pinned row's headline and once as the body
    // itself. This one-line finding is the case where they coincide.
    expect(find.text('This is a bug finding'), findsNWidgets(2));
  });

  testWidgets('action bar rendered', (tester) async {
    await tester.pumpWidget(_buildTestApp(_buildWidget()));
    await tester.pump();
    expect(find.widgetWithText(CcButton, 'Fix'), findsOneWidget);
    expect(find.widgetWithText(CcButton, 'Comment'), findsOneWidget);
  });

  testWidgets('comment disabled without anchor', (tester) async {
    const noAnchorPayload = ReviewNodePayload(
      kind: ReviewNodeKind.suggestion,
      priority: ReviewNodePriority.p2,
      confidence: 0.8,
      anchor: ReviewNodeAnchor(),
      status: ReviewNodeStatus.open,
    );
    await tester.pumpWidget(
      _buildTestApp(_buildWidget(payload: noAnchorPayload)),
    );
    await tester.pump();
    final commentButton = tester.widget<CcButton>(
      find.widgetWithText(CcButton, 'Comment'),
    );
    expect(commentButton.onPressed, isNull);
  });

  testWidgets('selection checkbox is always visible', (tester) async {
    // There is no selection mode to enter: ticking a checkbox is what scopes
    // the bulk verbs to a subset, so the affordance is on every row by
    // default.
    await tester.pumpWidget(_buildTestApp(_buildWidget()));
    await tester.pump();
    expect(find.byType(CcCheckbox), findsOneWidget);
  });

  testWidgets('chevron sits flush against the row’s trailing edge', (
    tester,
  ) async {
    // Regression: a loose Flexible next to a Spacer split the slack 1:1 and
    // dropped the text's unused half, parking the chevron in the middle of
    // the leftover space on wide windows.
    tester.view.physicalSize = const Size(2200, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    const wideAnchorPayload = ReviewNodePayload(
      kind: ReviewNodeKind.bug,
      priority: ReviewNodePriority.p2,
      confidence: 0.7,
      anchor: ReviewNodeAnchor(
        filePath: 'application/client/Utility/l18n/l18n.ts',
        lineNumber: 71,
      ),
      status: ReviewNodeStatus.open,
    );
    await tester.pumpWidget(
      _buildTestApp(_buildWidget(payload: wideAnchorPayload)),
    );
    await tester.pump();

    final trailing = tester.getTopRight(find.byIcon(AppIcons.chevronUp));
    expect(trailing.dx, greaterThan(2200 - 32));
  });

  testWidgets('expanded header paints an opaque background', (tester) async {
    // The row pins over its own scrolling body as a sliver header; a
    // translucent fill lets that body bleed through as ghost text.
    await tester.pumpWidget(_buildTestApp(_buildWidget()));
    await tester.pump();

    final row = find.byWidgetPredicate(
      (w) =>
          w is Container &&
          w.constraints?.maxHeight == 44 &&
          w.decoration is BoxDecoration,
    );
    expect(row, findsOneWidget);
    final decoration =
        tester.widget<Container>(row).decoration! as BoxDecoration;
    expect(decoration.color!.a, 1.0);
  });

  testWidgets(
    'multi-line finding strips duplicate headline and shows fixSuggestion',
    (tester) async {
      const payload = ReviewNodePayload(
        kind: ReviewNodeKind.bug,
        priority: ReviewNodePriority.p1,
        confidence: 0.85,
        anchor: ReviewNodeAnchor(filePath: 'lib/foo.dart', lineNumber: 12),
        status: ReviewNodeStatus.open,
        fixSuggestion: 'if (user == null) return;',
      );
      final message = Message(
        id: 'msg-multi',
        spaceId: 'ch-1',
        conversationId: 'ch-1',
        senderId: 'agent-1',
        senderType: SenderType.agent,
        content:
            '**Guard null user**\n\nDereferencing `user` panics when signed out.',
        messageType: MessageType.reviewNode,
        metadata: const {},
        createdAt: DateTime(2024, 1, 1),
      );
      await tester.pumpWidget(
        _buildTestApp(_buildWidget(payload: payload, message: message)),
      );
      await tester.pump();

      // Appears only once in the pinned header, not duplicated inside body markdown.
      expect(find.text('Guard null user'), findsOneWidget);
      expect(find.text('Suggested change'), findsOneWidget);
    },
  );

  testWidgets('renders cleanly under RTL', (tester) async {
    await tester.pumpWidget(
      _buildTestApp(
        Directionality(
          textDirection: TextDirection.rtl,
          child: SingleChildScrollView(child: _buildWidget()),
        ),
      ),
    );
    await tester.pump();
    expect(tester.takeException(), isNull);
  });
}
