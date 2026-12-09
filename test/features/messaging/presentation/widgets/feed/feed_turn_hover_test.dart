import 'package:cc_domain/core/domain/entities/message.dart';
import 'package:cc_domain/core/domain/services/active_stream_registry.dart';
import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:control_center/features/messaging/presentation/widgets/bubbles/transcript_plan.dart';
import 'package:control_center/features/messaging/presentation/widgets/feed/feed_items.dart';
import 'package:control_center/features/messaging/presentation/widgets/feed/feed_rows.dart';
import 'package:control_center/features/messaging/presentation/widgets/feed/feed_turn_row_views.dart';
import 'package:control_center/features/messaging/presentation/widgets/feed/feed_turn_state.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../../helpers/test_wrap.dart';

void main() {
  testWidgets('a row removed under the pointer does not keep its turn '
      'hovered', (tester) async {
    final segment = TextSegment(
      text: 'Done.',
      startedAt: DateTime.utc(2026),
      durationMs: 10,
    );
    final message = Message(
      id: 'm1',
      spaceId: 'sp',
      conversationId: 'cv',
      senderId: 'agent-1',
      senderType: SenderType.agent,
      content: 'Done.',
      messageType: MessageType.agentTurn,
      createdAt: DateTime.utc(2026),
    );
    final row = TurnPartRow(
      item: MessageItem(message),
      plan: SegmentRowPlan(
        index: 0,
        segment: segment,
        open: false,
        gapBefore: 0,
      ),
      segments: [segment],
      isLive: false,
      isFirst: true,
    );
    final turn = FeedTurnState(ActiveStreamRegistry(), message.id);
    addTearDown(turn.dispose);
    final shown = ValueNotifier(true);
    addTearDown(shown.dispose);

    await tester.pumpWidget(
      testWrap(
        ValueListenableBuilder<bool>(
          valueListenable: shown,
          builder: (context, show, _) => Column(
            children: [
              if (show) TurnPartRowView(row: row, turn: turn),
              const SizedBox(height: 200, width: 200),
            ],
          ),
        ),
      ),
    );
    await tester.pump();

    final gesture = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await gesture.addPointer(location: const Offset(700, 580));
    addTearDown(gesture.removePointer);
    await gesture.moveTo(tester.getCenter(find.byType(TurnPartRowView)));
    await tester.pump();
    expect(turn.hover.value, isTrue);

    // The row goes (a live status line ends, a segment row is replaced)
    // while the pointer is on it: its MouseRegion never hears an exit.
    shown.value = false;
    await tester.pump();
    await gesture.moveTo(const Offset(700, 580));
    await tester.pump();

    expect(turn.hover.value, isFalse);
  });
}
