import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/features/pr_review/domain/value_objects/review_node_payload.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pr_review/presentation/utils/review_item_palette.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

Widget _buildTestApp(WidgetBuilder builder) {
  return MaterialApp(
    localizationsDelegates: appLocalizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    builder: (context, child) =>
        CcTheme(data: CcThemeData.light(), child: child!),
    home: CcTheme(
      data: CcThemeData.light(),
      child: Builder(builder: builder),
    ),
  );
}

Message _reviewMessage({
  required String id,
  required String nodeType,
  required String priority,
  required double confidence,
  required String status,
  String filePath = 'lib/foo.dart',
  int lineNumber = 42,
  DateTime? createdAt,
}) {
  return Message(
    id: id,
    spaceId: 'test-channel',
    conversationId: 'test-channel',
    senderId: 'agent-1',
    senderType: SenderType.agent,
    content: 'Test content\nSecond line',
    messageType: MessageType.reviewNode,
    metadata: {
      'nodeType': nodeType,
      'priority': priority,
      'confidence': confidence,
      'status': status,
      'filePath': filePath,
      'lineNumber': lineNumber,
    },
    createdAt: createdAt ?? DateTime(2024, 1, 1),
  );
}

void main() {
  group('reviewItemDecor', () {
    testWidgets('returns correct label for each kind', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final decor = reviewItemDecor(
            context,
            ReviewNodeKind.bug,
            ReviewNodePriority.p0,
          );
          expect(decor.label, 'Bug');
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('returns SUGGEST label for suggestion kind', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final decor = reviewItemDecor(
            context,
            ReviewNodeKind.suggestion,
            ReviewNodePriority.p2,
          );
          expect(decor.label, 'Suggest');
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('returns RECOMMEND label for recommendation kind', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final decor = reviewItemDecor(
            context,
            ReviewNodeKind.recommendation,
            ReviewNodePriority.p3,
          );
          expect(decor.label, 'Recommend');
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('returns QUESTION label for question kind', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final decor = reviewItemDecor(
            context,
            ReviewNodeKind.question,
            ReviewNodePriority.p3,
          );
          expect(decor.label, 'Question');
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('returns TICKET label for ticket kind', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final decor = reviewItemDecor(
            context,
            ReviewNodeKind.ticket,
            ReviewNodePriority.p2,
          );
          expect(decor.label, 'Ticket');
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('P0 bug uses error accent', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final tokens = context.designSystem!;
          final decor = reviewItemDecor(
            context,
            ReviewNodeKind.bug,
            ReviewNodePriority.p0,
          );
          expect(decor.accent, tokens.fgErrorPrimary);
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('P1 uses warning accent', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final tokens = context.designSystem!;
          final decor = reviewItemDecor(
            context,
            ReviewNodeKind.bug,
            ReviewNodePriority.p1,
          );
          expect(decor.accent, tokens.fgWarningPrimary);
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('P2 suggestion uses brand accent', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final tokens = context.designSystem!;
          final decor = reviewItemDecor(
            context,
            ReviewNodeKind.suggestion,
            ReviewNodePriority.p2,
          );
          expect(decor.accent, tokens.fgBrandPrimary);
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('P3 uses tertiary text accent', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final tokens = context.designSystem!;
          final decor = reviewItemDecor(
            context,
            ReviewNodeKind.suggestion,
            ReviewNodePriority.p3,
          );
          expect(decor.accent, tokens.textTertiary);
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('ticket kind always uses fgBrandPrimary accent', (
      tester,
    ) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final tokens = context.designSystem!;
          final decor = reviewItemDecor(
            context,
            ReviewNodeKind.ticket,
            ReviewNodePriority.p0,
          );
          expect(decor.accent, tokens.fgBrandPrimary);
          return const SizedBox.shrink();
        }),
      );
    });
  });

  group('reviewPriorityColor', () {
    testWidgets('returns fgErrorPrimary for P0', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final tokens = context.designSystem!;
          final color = reviewPriorityColor(ReviewNodePriority.p0, context);
          expect(color, tokens.fgErrorPrimary);
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('returns fgWarningPrimary for P1', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final tokens = context.designSystem!;
          final color = reviewPriorityColor(ReviewNodePriority.p1, context);
          expect(color, tokens.fgWarningPrimary);
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('returns fgBrandPrimary for P2', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final tokens = context.designSystem!;
          final color = reviewPriorityColor(ReviewNodePriority.p2, context);
          expect(color, tokens.fgBrandPrimary);
          return const SizedBox.shrink();
        }),
      );
    });

    testWidgets('returns textTertiary for P3', (tester) async {
      await tester.pumpWidget(
        _buildTestApp((context) {
          final tokens = context.designSystem!;
          final color = reviewPriorityColor(ReviewNodePriority.p3, context);
          expect(color, tokens.textTertiary);
          return const SizedBox.shrink();
        }),
      );
    });
  });

  group('review status pill', () {
    // Replaces the old `reviewStatusRingColor` group. That helper returned
    // `borderSecondary` for an open finding, which the pill then drew as text
    // over a 12%-alpha wash of the same color — "Open" was effectively
    // invisible on every row of the list. The pill is a `CcBadge` now, so the
    // contract under test is the variant + glyph pair rather than one color.

    test('open reads neutral so a full list is not flooded with tint', () {
      expect(
        reviewStatusVariant(ReviewNodeStatus.open),
        CcBadgeVariant.neutral,
      );
      expect(reviewStatusVariant(null), CcBadgeVariant.neutral);
    });

    test('consensus and resolved carry their own tint', () {
      expect(
        reviewStatusVariant(ReviewNodeStatus.consensusReady),
        CcBadgeVariant.info,
      );
      expect(
        reviewStatusVariant(ReviewNodeStatus.resolved),
        CcBadgeVariant.success,
      );
    });

    test('every status has a distinct glyph', () {
      final glyphs = {
        for (final s in ReviewNodeStatus.values) reviewStatusIcon(s),
      };
      expect(
        glyphs.length,
        ReviewNodeStatus.values.length,
        reason:
            'open and dismissed share the neutral tint, so only the shape '
            'separates them in greyscale',
      );
    });

    test('a settled finding recedes without dropping under the text floor', () {
      expect(reviewSettledOpacity(ReviewNodeStatus.open), 1);
      expect(
        reviewSettledOpacity(ReviewNodeStatus.resolved),
        greaterThan(reviewSettledOpacity(ReviewNodeStatus.dismissed)),
      );
      expect(
        reviewSettledOpacity(ReviewNodeStatus.dismissed),
        greaterThanOrEqualTo(0.55),
      );
    });
  });

  group('reviewFindingSummary', () {
    test('takes the first non-empty line', () {
      expect(reviewFindingSummary('\n\nFirst line\nSecond'), 'First line');
    });

    test('strips the markdown a one-line row would render literally', () {
      expect(
        reviewFindingSummary('## **Null deref** in `foo`'),
        'Null deref in foo',
      );
      expect(reviewFindingSummary('- A bullet finding'), 'A bullet finding');
    });

    test('is empty when there is nothing to summarize', () {
      expect(reviewFindingSummary('   \n\n'), '');
    });
  });

  group('parseAndSortFindings', () {
    test('filters to reviewNode messages only', () {
      final textMessage = Message(
        id: 'text-1',
        spaceId: 'ch',
        conversationId: 'ch',
        senderId: 'user-1',
        senderType: SenderType.user,
        content: 'plain text',
        messageType: MessageType.text,
        createdAt: DateTime(2024, 1, 1),
      );
      final reviewMessage = _reviewMessage(
        id: 'review-1',
        nodeType: 'bug',
        priority: 'p0',
        confidence: 0.9,
        status: 'open',
      );

      final result = parseAndSortFindings([textMessage, reviewMessage]);

      expect(result.length, 1);
      expect(result.first.message.id, 'review-1');
    });

    test('sorts by priority descending (P0 > P1 > P2 > P3)', () {
      final p3 = _reviewMessage(
        id: 'p3',
        nodeType: 'suggestion',
        priority: 'p3',
        confidence: 0.7,
        status: 'open',
        createdAt: DateTime(2024, 1, 1),
      );
      final p0 = _reviewMessage(
        id: 'p0',
        nodeType: 'bug',
        priority: 'p0',
        confidence: 0.95,
        status: 'open',
        createdAt: DateTime(2024, 1, 1),
      );
      final p1 = _reviewMessage(
        id: 'p1',
        nodeType: 'bug',
        priority: 'p1',
        confidence: 0.85,
        status: 'open',
        createdAt: DateTime(2024, 1, 1),
      );
      final p2 = _reviewMessage(
        id: 'p2',
        nodeType: 'suggestion',
        priority: 'p2',
        confidence: 0.75,
        status: 'open',
        createdAt: DateTime(2024, 1, 1),
      );

      final result = parseAndSortFindings([p3, p0, p1, p2]);

      expect(result[0].message.id, 'p0');
      expect(result[1].message.id, 'p1');
      expect(result[2].message.id, 'p2');
      expect(result[3].message.id, 'p3');
    });

    test('puts what needs a decision before what is settled', () {
      Message finding(String id, String priority, String status) =>
          _reviewMessage(
            id: id,
            nodeType: 'bug',
            priority: priority,
            confidence: 0.9,
            status: status,
          );

      final result = parseAndSortFindings([
        finding('dismissed-p0', 'p0', 'dismissed'),
        finding('resolved-p0', 'p0', 'resolved'),
        finding('open-p3', 'p3', 'open'),
        finding('resolved-p1', 'p1', 'resolved'),
        finding('open-p1', 'p1', 'open'),
        finding('consensus-p1', 'p1', 'consensus_ready'),
        finding('open-p0', 'p0', 'open'),
      ]);

      expect(
        [for (final f in result) f.message.id],
        [
          'open-p0',
          'consensus-p1',
          'open-p1',
          'open-p3',
          'resolved-p0',
          'resolved-p1',
          'dismissed-p0',
        ],
      );
    });

    test('reads the surer of two equal findings first', () {
      final unsure = _reviewMessage(
        id: 'unsure',
        nodeType: 'bug',
        priority: 'p1',
        confidence: 0.6,
        status: 'open',
        createdAt: DateTime(2024, 1, 1),
      );
      final sure = _reviewMessage(
        id: 'sure',
        nodeType: 'bug',
        priority: 'p1',
        confidence: 0.95,
        status: 'open',
        createdAt: DateTime(2024, 1, 2),
      );

      final result = parseAndSortFindings([unsure, sure]);

      expect([for (final f in result) f.message.id], ['sure', 'unsure']);
    });

    test('sorts by createdAt ascending within same priority and status', () {
      final earlier = _reviewMessage(
        id: 'earlier',
        nodeType: 'bug',
        priority: 'p0',
        confidence: 0.9,
        status: 'open',
        createdAt: DateTime(2024, 1, 1),
      );
      final later = _reviewMessage(
        id: 'later',
        nodeType: 'bug',
        priority: 'p0',
        confidence: 0.9,
        status: 'open',
        createdAt: DateTime(2024, 1, 2),
      );
      final latest = _reviewMessage(
        id: 'latest',
        nodeType: 'bug',
        priority: 'p0',
        confidence: 0.9,
        status: 'open',
        createdAt: DateTime(2024, 1, 3),
      );

      final result = parseAndSortFindings([latest, earlier, later]);

      expect(result[0].message.id, 'earlier');
      expect(result[1].message.id, 'later');
      expect(result[2].message.id, 'latest');
    });

    test('skips messages whose payload fails validation', () {
      final noMetadata = Message(
        id: 'no-meta',
        spaceId: 'ch',
        conversationId: 'ch',
        senderId: 'agent-1',
        senderType: SenderType.agent,
        content: 'content',
        messageType: MessageType.reviewNode,
        createdAt: DateTime(2024, 1, 1),
      );
      final missingPriority = Message(
        id: 'missing-priority',
        spaceId: 'ch',
        conversationId: 'ch',
        senderId: 'agent-1',
        senderType: SenderType.agent,
        content: 'content',
        messageType: MessageType.reviewNode,
        metadata: {'nodeType': 'bug', 'confidence': 0.9, 'status': 'open'},
        createdAt: DateTime(2024, 1, 1),
      );
      final invalidConfidence = Message(
        id: 'bad-conf',
        spaceId: 'ch',
        conversationId: 'ch',
        senderId: 'agent-1',
        senderType: SenderType.agent,
        content: 'content',
        messageType: MessageType.reviewNode,
        metadata: {
          'nodeType': 'bug',
          'priority': 'p0',
          'confidence': 1.5,
          'status': 'open',
        },
        createdAt: DateTime(2024, 1, 1),
      );
      final valid = _reviewMessage(
        id: 'valid',
        nodeType: 'bug',
        priority: 'p0',
        confidence: 0.9,
        status: 'open',
      );

      final result = parseAndSortFindings([
        noMetadata,
        missingPriority,
        invalidConfidence,
        valid,
      ]);

      expect(result.length, 1);
      expect(result.first.message.id, 'valid');
    });

    test('returns empty list for empty input', () {
      final result = parseAndSortFindings([]);
      expect(result, isEmpty);
    });
  });
}
