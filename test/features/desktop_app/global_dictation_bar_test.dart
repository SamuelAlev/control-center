import 'package:control_center/core/infrastructure/speech/dictation_controller.dart';
import 'package:control_center/features/desktop_app/presentation/dictation/global_dictation_bar.dart';
import 'package:control_center/features/desktop_app/providers/global_dictation_controller.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../helpers/test_wrap.dart';

class _Session extends GlobalDictationController {
  _Session(this.initial);

  final GlobalDictationState initial;
  int finishes = 0;
  int cancels = 0;

  @override
  GlobalDictationState build() => initial;

  @override
  Future<void> finish() async => finishes++;

  @override
  Future<void> cancel() async => cancels++;

  // ignore: use_setters_to_change_properties
  void show(GlobalDictationState next) => state = next;
}

class _Dictation extends DictationController {
  _Dictation(this.initial);

  final DictationState initial;

  @override
  DictationState build() => initial;
}

void main() {
  Future<_Session> pump(
    WidgetTester tester,
    GlobalDictationState state, {
    DictationState heard = DictationState.idle,
    TextDirection direction = TextDirection.ltr,
  }) async {
    final session = _Session(state);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          globalDictationControllerProvider.overrideWith(() => session),
          dictationControllerProvider.overrideWith(() => _Dictation(heard)),
        ],
        child: testWrap(
          const Center(
            child: SizedBox(
              width: 400,
              height: 52,
              child: GlobalDictationBar(),
            ),
          ),
          textDirection: direction,
        ),
      ),
    );
    return session;
  }

  testWidgets('while listening it shows the time, then the last words heard', (
    tester,
  ) async {
    final session = await pump(
      tester,
      GlobalDictationState(
        phase: GlobalDictationPhase.listening,
        startedAt: DateTime.now().subtract(const Duration(seconds: 75)),
      ),
    );
    expect(find.text('01:15'), findsOneWidget);
    expect(find.text('Listening…'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Stop and insert'));
    expect(session.finishes, 1);
    await tester.tap(find.bySemanticsLabel('Cancel dictation'));
    expect(session.cancels, 1);
  });

  testWidgets('a long dictation shows its tail, not its beginning', (
    tester,
  ) async {
    await pump(
      tester,
      GlobalDictationState(
        phase: GlobalDictationPhase.listening,
        startedAt: DateTime.now(),
      ),
      heard: const DictationState(
        phase: DictationPhase.listening,
        transcript:
            'first we take the staging database down for maintenance and',
        interim: 'then we ship it on Friday',
      ),
    );
    expect(find.textContaining('ship it on Friday'), findsOneWidget);
    expect(find.textContaining('first we take'), findsNothing);
  });

  testWidgets('each ending says what became of the text', (tester) async {
    final session = await pump(
      tester,
      const GlobalDictationState(phase: GlobalDictationPhase.finalizing),
    );
    expect(find.text('Finalizing…'), findsOneWidget);

    session.show(
      const GlobalDictationState(phase: GlobalDictationPhase.inserted),
    );
    await tester.pump();
    expect(find.text('Inserted'), findsOneWidget);

    session.show(
      const GlobalDictationState(phase: GlobalDictationPhase.copied),
    );
    await tester.pump();
    expect(find.text('Copied. Paste it where you need it.'), findsOneWidget);

    session.show(
      const GlobalDictationState(phase: GlobalDictationPhase.nothingHeard),
    );
    await tester.pump();
    expect(find.text('Nothing heard'), findsOneWidget);

    session.show(
      const GlobalDictationState(
        phase: GlobalDictationPhase.failed,
        error: DictationErrorKind.micDenied,
      ),
    );
    await tester.pump();
    expect(find.text('Microphone permission denied.'), findsOneWidget);
  });

  testWidgets('lays out right to left without overflow', (tester) async {
    await pump(
      tester,
      GlobalDictationState(
        phase: GlobalDictationPhase.listening,
        startedAt: DateTime.now(),
      ),
      heard: const DictationState(
        phase: DictationPhase.listening,
        transcript: 'ننشر التحديث يوم الجمعة بعد مراجعة قاعدة البيانات كاملة',
      ),
      direction: TextDirection.rtl,
    );
    expect(tester.takeException(), isNull);
    final stop = tester.getCenter(find.bySemanticsLabel('Stop and insert'));
    final cancel = tester.getCenter(find.bySemanticsLabel('Cancel dictation'));
    expect(stop.dx, greaterThan(cancel.dx));
  });
}
