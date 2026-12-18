import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/pipelines/presentation/widgets/pipeline_inspector_split.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/test_wrap.dart';

class _Graph extends StatefulWidget {
  const _Graph();

  @override
  State<_Graph> createState() => _GraphState();
}

class _GraphState extends State<_Graph> {
  @override
  Widget build(BuildContext context) => const SizedBox.expand();
}

const _panel = Key('panel');

Future<void> _pump(
  WidgetTester tester, {
  required bool open,
  TextDirection textDirection = TextDirection.ltr,
}) => tester.pumpWidget(
  testWrap(
    textDirection: textDirection,
    PipelineInspectorSplit(
      panel: open ? const SizedBox.expand(key: _panel) : null,
      child: const _Graph(),
    ),
  ),
);

Future<void> _dragSeam(WidgetTester tester, double dx) async {
  final mouse = await tester.startGesture(
    tester.getCenter(find.byType(CcResizableDivider)),
    kind: PointerDeviceKind.mouse,
  );
  await mouse.moveBy(Offset(dx / 2, 0));
  await mouse.moveBy(Offset(dx / 2, 0));
  await mouse.up();
  await tester.pump();
}

void main() {
  testWidgets('the seam resizes the panel, within its limits', (tester) async {
    await _pump(tester, open: true);
    final window = tester.getSize(find.byType(PipelineInspectorSplit)).width;
    expect(tester.getSize(find.byKey(_panel)).width, 360);
    expect(tester.getRect(find.byKey(_panel)).right, window);

    await _dragSeam(tester, -100);
    expect(tester.getSize(find.byKey(_panel)).width, 460);

    await _dragSeam(tester, 900);
    expect(
      tester.getSize(find.byKey(_panel)).width,
      PipelineInspectorSplit.minWidth,
    );
  });

  testWidgets('the graph and the dragged width outlive the panel', (
    tester,
  ) async {
    await _pump(tester, open: false);
    final graph = tester.state(find.byType(_Graph));
    expect(find.byType(CcResizableDivider), findsNothing);

    await _pump(tester, open: true);
    expect(tester.state(find.byType(_Graph)), same(graph));
    await _dragSeam(tester, -60);

    await _pump(tester, open: false);
    await _pump(tester, open: true);
    expect(tester.state(find.byType(_Graph)), same(graph));
    expect(tester.getSize(find.byKey(_panel)).width, 420);
  });

  testWidgets('in RTL the panel docks left and a drag right widens it', (
    tester,
  ) async {
    await _pump(tester, open: true, textDirection: TextDirection.rtl);
    expect(tester.getRect(find.byKey(_panel)).left, 0);
    await _dragSeam(tester, 100);
    expect(tester.getSize(find.byKey(_panel)).width, 460);
  });
}
