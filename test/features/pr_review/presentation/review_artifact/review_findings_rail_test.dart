import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_verdict.dart';
import 'package:control_center/features/messaging/providers/messaging_providers.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_artifact_delta.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_findings_rail.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_report_header.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_item_palette.dart';
import 'package:control_center/features/pr_review/providers/review_artifact_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

ReviewFinding _finding(
  String id, {
  required String content,
  ReviewNodePriority priority = ReviewNodePriority.p1,
  ReviewFindingSeverity? severity,
  ReviewNodeKind kind = ReviewNodeKind.bug,
  ReviewNodeStatus status = ReviewNodeStatus.open,
  String filePath = 'lib/auth/session.dart',
  int line = 18,
  double confidence = 0.85,
}) => (
  message: Message(
    id: id,
    spaceId: 'sp-1',
    conversationId: 'sp-1',
    senderId: 'reviewer-1',
    senderType: SenderType.agent,
    content: content,
    messageType: MessageType.reviewNode,
    metadata: const {},
    createdAt: DateTime.utc(2026),
  ),
  payload: ReviewNodePayload(
    kind: kind,
    priority: priority,
    severity: severity,
    confidence: confidence,
    anchor: ReviewNodeAnchor(filePath: filePath, lineNumber: line),
    status: status,
  ),
);

void main() {
  testWidgets(
    'ReviewFindingsRail groups by severity, shows 2-line headlines, and collapses filters by default',
    (tester) async {
      final findings = [
        _finding(
          'f1',
          content: '**Token leaked to logs**\nRemove print statement.',
          priority: ReviewNodePriority.p0,
          severity: ReviewFindingSeverity.critical,
          filePath: 'packages/cc_server_core/lib/src/auth.dart',
          line: 42,
        ),
        _finding(
          'f2',
          content: 'Handle empty response body cleanly',
          priority: ReviewNodePriority.p2,
          kind: ReviewNodeKind.suggestion,
          filePath: 'lib/client.dart',
          line: 99,
        ),
      ];

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            spaceWideMessagesProvider.overrideWith(
              (ref, spaceId) => Stream.value(const <Message>[]),
            ),
            reviewArtifactProvider('sp-1').overrideWith((ref) => null),
          ],
          child: testWrap(
            SizedBox(
              width: 280,
              height: 600,
              child: ReviewFindingsRail(
                spaceId: 'sp-1',
                findings: findings,
                selectedId: null,
                onSelect: (_) {},
              ),
            ),
          ),
        ),
      );
      await tester.pump();

      expect(find.text('Critical'), findsOneWidget);
      expect(find.text('Minor'), findsOneWidget);
      expect(find.text('Token leaked to logs'), findsOneWidget);
      expect(find.text('auth.dart:42'), findsOneWidget);
      expect(find.text('Handle empty response body cleanly'), findsOneWidget);

      // Filters start collapsed.
      expect(find.text('Filters'), findsOneWidget);
      final kindFinder = find.text('Kind');
      expect(kindFinder, findsNothing);

      // Expanding Filters reveals Kind/Status toggles and Clear when active.
      await tester.tap(find.text('Filters'));
      await tester.pumpAndSettle();
      expect(find.text('Kind'), findsOneWidget);
      await tester.tap(find.text('Bug'));
      await tester.pump();
      expect(find.text('Token leaked to logs'), findsOneWidget);
      expect(find.text('Handle empty response body cleanly'), findsNothing);
      expect(find.text('Clear'), findsOneWidget);

      await tester.tap(find.text('Clear'));
      await tester.pump();
      expect(find.text('Handle empty response body cleanly'), findsOneWidget);
    },
  );

  testWidgets('ReviewReportHeader and ReviewFindingsRail render in RTL without error', (
    tester,
  ) async {
    final findings = [
      _finding(
        'f1',
        content: 'Critical race condition',
        priority: ReviewNodePriority.p0,
      ),
    ];
    const artifact = ReviewArtifact(
      verdict: ReviewVerdict(
        overall: ReviewVerdictOverall.hold,
        confidence: 0.9,
        explanation: 'Address the critical race before merging.',
        counts: {ReviewNodePriority.p0: 1},
      ),
      markdown: '# Summary',
      delta: ReviewDelta(resolved: 2, added: 1, stillOpen: 0),
    );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          spaceWideMessagesProvider.overrideWith(
            (ref, spaceId) => Stream.value(const <Message>[]),
          ),
          reviewArtifactProvider('sp-1').overrideWith((ref) => artifact),
        ],
        child: testWrap(
          textDirection: TextDirection.rtl,
          SizedBox(
            width: 340,
            height: 600,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ReviewReportHeader(artifact: artifact, findings: findings),
                Expanded(
                  child: ReviewFindingsRail(
                    spaceId: 'sp-1',
                    findings: findings,
                    selectedId: 'f1',
                    onSelect: (_) {},
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pump();

    expect(tester.takeException(), isNull);
    expect(find.text('Hold'), findsOneWidget);
    expect(find.text('90%'), findsOneWidget);
    expect(find.text('1 Critical'), findsOneWidget);
    expect(find.text('Address the critical race before merging.'), findsOneWidget);
  });
}
