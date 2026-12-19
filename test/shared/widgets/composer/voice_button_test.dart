import 'dart:async';

import 'package:cc_domain/features/settings/domain/model_control.dart';
import 'package:control_center/core/infrastructure/speech/dictation_controller.dart';
import 'package:control_center/core/infrastructure/speech/voice_model_control.dart';
import 'package:control_center/shared/widgets/composer/voice/voice_button.dart';
import 'package:control_center/shared/widgets/composer/voice/voice_level_bars.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/test_wrap.dart';

/// A controller whose `start()` waits on [opened], like the real one waits on
/// the microphone permission and the host's `dictation.start`. Like the real
/// one, a second `start()` while one is pending returns false at once.
class _SlowStartDictation extends DictationController {
  final Completer<void> opened = Completer<void>();
  int starts = 0;
  int stops = 0;
  bool live = false;
  bool _pending = false;

  @override
  DictationState build() => DictationState.idle;

  @override
  Future<bool> start() async {
    if (live || _pending) {
      return false;
    }
    _pending = true;
    await opened.future;
    _pending = false;
    starts++;
    state = const DictationState(phase: DictationPhase.listening);
    live = true;
    return true;
  }

  /// The host pushed text: settled [transcript], tentative [interim].
  void hear({String transcript = '', String interim = ''}) {
    state = state.copyWith(transcript: transcript, interim: interim);
  }

  @override
  Future<String> stopAndDrain() async {
    stops++;
    live = false;
    state = DictationState.idle;
    return '';
  }
}

class _HoldToTalk extends DictationHoldToTalkNotifier {
  @override
  bool build() => true;
}

void main() {
  late _SlowStartDictation dictation;
  late List<String> finals;
  late List<String> partials;
  late ValueNotifier<bool> shown;

  Future<void> pumpButton(WidgetTester tester) async {
    // Built inside the test body, not in setUp: a Completer made outside the
    // test's fake-async zone completes on the real event loop, after the test.
    dictation = _SlowStartDictation();
    finals = <String>[];
    partials = <String>[];
    shown = ValueNotifier<bool>(true);
    addTearDown(shown.dispose);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          dictationControllerProvider.overrideWith(() => dictation),
          dictationHoldToTalkProvider.overrideWith(_HoldToTalk.new),
          voiceModelStatusSnapshotProvider.overrideWith(
            (ref) => Stream.value(
              const ModelStatusSnapshot(status: ModelLifecycleStatus.installed),
            ),
          ),
        ],
        child: testWrap(
          ValueListenableBuilder<bool>(
            valueListenable: shown,
            builder: (context, show, _) => Center(
              child: show
                  ? VoiceButton(
                      composerFocused: true,
                      onPartial: (text, {required isFinal}) {
                        if (isFinal) {
                          finals.add(text);
                        } else {
                          partials.add(text);
                        }
                      },
                    )
                  : const SizedBox.shrink(),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> holdAndRelease(WidgetTester tester) async {
    final hold = await tester.startGesture(
      tester.getCenter(find.byType(VoiceButton)),
    );
    await tester.pump();
    await hold.up();
    await tester.pump();
  }

  testWidgets('the press itself turns the button into the recording control, '
      'and the words being spoken reach the field', (tester) async {
    await pumpButton(tester);
    expect(find.byType(VoiceLevelBars), findsNothing);

    final hold = await tester.startGesture(
      tester.getCenter(find.byType(VoiceButton)),
    );
    await tester.pump();
    // The microphone has not opened yet; the control already shows.
    expect(dictation.starts, 0);
    expect(find.byType(VoiceLevelBars), findsOneWidget);

    dictation.opened.complete();
    await tester.pump();
    await tester.pump();
    dictation.hear(interim: 'fix the');
    await tester.pump();
    dictation.hear(transcript: 'Fix the bug.', interim: 'and add');
    await tester.pump();
    expect(partials, ['', 'fix the', 'Fix the bug. and add']);

    await hold.up();
    await tester.pumpAndSettle();
    expect(find.byType(VoiceLevelBars), findsNothing);
  });

  testWidgets(
    'a hold released before the mic opens stops the session once it opens',
    (tester) async {
      await pumpButton(tester);

      // Press and release while start() is still waiting on the mic.
      await holdAndRelease(tester);
      expect(dictation.stops, 0);

      // The mic opens after the release: nothing is held any more, so the
      // session must end instead of listening on.
      dictation.opened.complete();
      await tester.pumpAndSettle();

      expect(dictation.stops, 1);
      expect(finals, ['']);
      expect(dictation.live, isFalse);
    },
  );

  testWidgets('two holds inside the start latency open one session and end '
      'it', (tester) async {
    await pumpButton(tester);

    // down, up, down, up — all before the first start() resolves.
    await holdAndRelease(tester);
    await holdAndRelease(tester);

    dictation.opened.complete();
    await tester.pumpAndSettle();

    expect(dictation.starts, 1);
    expect(dictation.stops, 1);
    expect(dictation.live, isFalse);
  });

  testWidgets('a button unmounted while the mic opens still ends the '
      'session', (tester) async {
    await pumpButton(tester);

    final hold = await tester.startGesture(
      tester.getCenter(find.byType(VoiceButton)),
    );
    await tester.pump();

    // The composer goes away mid-start (a route change, a blur that unmounts
    // it): no release will ever arrive.
    shown.value = false;
    await tester.pump();
    expect(find.byType(VoiceButton), findsNothing);

    dictation.opened.complete();
    await tester.pumpAndSettle();
    await hold.up();

    expect(dictation.stops, 1);
    expect(dictation.live, isFalse);
  });
}
