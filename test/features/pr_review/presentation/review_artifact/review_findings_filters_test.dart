import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_verdict.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_artifact_delta.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_findings_filters.dart';
import 'package:control_center/features/pr_review/presentation/review_artifact/review_report_header.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_item_palette.dart';
import 'package:control_center/features/pr_review/providers/review_artifact_providers.dart';
import 'package:control_center/features/pr_review/providers/review_filter_providers.dart';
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
  testWidgets('ReviewFindingsFilters starts collapsed, toggles the space\'s '
      'filters and clears them', (tester) async {
    late WidgetRef ref;
    await tester.pumpWidget(
      testWrap(
        SizedBox(
          width: 440,
          child: Consumer(
            builder: (context, r, _) {
              ref = r;
              return const ReviewFindingsFilters(spaceId: 'sp-1');
            },
          ),
        ),
      ),
    );
    await tester.pump();

    // Filters start collapsed.
    expect(find.text('Filters'), findsOneWidget);
    expect(find.text('Kind'), findsNothing);
    expect(find.text('Clear'), findsNothing);

    await tester.tap(find.text('Filters'));
    await tester.pumpAndSettle();
    expect(find.text('Kind'), findsOneWidget);
    expect(find.text('Status'), findsOneWidget);

    await tester.tap(find.text('Bug'));
    await tester.pump();
    expect(ref.read(reviewKindFilterProvider('sp-1')), {ReviewNodeKind.bug});
    expect(find.text('Clear'), findsOneWidget);

    await tester.tap(find.text('Clear'));
    await tester.pump();
    expect(ref.read(reviewKindFilterProvider('sp-1')), isEmpty);
    expect(find.text('Clear'), findsNothing);
  });

  testWidgets(
    'ReviewReportHeader and ReviewFindingsFilters render in RTL without error',
    (tester) async {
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
        testWrap(
          textDirection: TextDirection.rtl,
          SizedBox(
            width: 340,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                ReviewReportHeader(artifact: artifact, findings: findings),
                const ReviewFindingsFilters(spaceId: 'sp-1'),
              ],
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.tap(find.text('Filters'));
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      expect(find.text('Hold'), findsOneWidget);
      expect(find.text('90%'), findsOneWidget);
      expect(find.text('1 Critical'), findsOneWidget);
      expect(
        find.text('Address the critical race before merging.'),
        findsOneWidget,
      );
      expect(find.text('Kind'), findsOneWidget);
    },
  );
}
