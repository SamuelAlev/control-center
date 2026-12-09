import 'package:cc_domain/features/meetings/domain/entities/meeting.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_segment.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/di/demo_providers.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_recorder_controller.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_recorder_state.dart';
import 'package:control_center/features/meetings/presentation/screens/meeting_record_screen.dart';
import 'package:control_center/features/meetings/presentation/widgets/detail/meeting_notes_editor.dart';
import 'package:control_center/features/meetings/providers/meeting_auto_detect_provider.dart';
import 'package:control_center/features/meetings/providers/meeting_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/l10n/localizations_loader.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../helpers/test_wrap.dart';

/// A test-only [ActiveWorkspaceIdNotifier] that returns a fixed id.
class _FixedWsId extends ActiveWorkspaceIdNotifier {
  _FixedWsId(this._id);
  final String _id;

  @override
  String? build() => _id;
}

/// A test-only [MeetingRecorderController] that returns a fixed state.
class _FixedMeetingRecorderController extends MeetingRecorderController {
  _FixedMeetingRecorderController(this._state);
  final MeetingRecorderState _state;

  @override
  MeetingRecorderState build() => _state;
}

/// Records every title and notes save instead of sending it.
class _SavingRecorder extends _FixedMeetingRecorderController {
  _SavingRecorder(super.state, this.saved);

  final List<String> saved;

  @override
  Future<void> updateTitle({
    required String workspaceId,
    required String meetingId,
    required String title,
  }) async {
    saved.add('title $meetingId $title');
  }

  @override
  Future<void> updateNotes({
    required String workspaceId,
    required String meetingId,
    required String notes,
  }) async {
    saved.add('notes $meetingId $notes');
  }
}

/// Logs each save and the stop in the order they reach the recorder, refuses
/// every save when [refuse] is set and holds each notes save for [saveDelay].
class _OrderRecorder extends _FixedMeetingRecorderController {
  _OrderRecorder(
    super.state,
    this.log, {
    this.refuse = false,
    this.saveDelay = Duration.zero,
  });

  final List<String> log;
  final bool refuse;
  final Duration saveDelay;

  @override
  Future<void> updateTitle({
    required String workspaceId,
    required String meetingId,
    required String title,
  }) async {
    log.add('title $title');
    if (refuse) {
      throw StateError('refused');
    }
  }

  @override
  Future<void> updateNotes({
    required String workspaceId,
    required String meetingId,
    required String notes,
  }) async {
    log.add('notes $notes');
    if (saveDelay > Duration.zero) {
      await Future<void>.delayed(saveDelay);
    }
    if (refuse) {
      throw StateError('refused');
    }
  }

  @override
  Future<void> stop() async => log.add('stop');
}

/// The record screen under a router, so Stop can navigate to the detail page.
Future<void> _pumpRoutedRecordScreen(
  WidgetTester tester,
  MeetingRecorderController recorder,
) async {
  tester.view.physicalSize = const Size(900, 1400);
  tester.view.devicePixelRatio = 1.0;
  final previousOnError = FlutterError.onError;
  FlutterError.onError = (details) {
    // Same benign test-font overflow as the recording test.
    if (details.exceptionAsString().contains('A RenderFlex overflowed')) {
      return;
    }
    previousOnError?.call(details);
  };
  addTearDown(() {
    FlutterError.onError = previousOnError;
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
  final router = GoRouter(
    initialLocation: '/workspaces/ws1/meetings/record',
    routes: [
      GoRoute(
        path: '/workspaces/:workspaceId/meetings/record',
        builder: (context, state) => const MeetingRecordScreen(),
      ),
      GoRoute(
        path: '/workspaces/:workspaceId/meetings/:meetingId',
        builder: (context, state) => const Text('detail'),
      ),
    ],
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        isDemoServerProvider.overrideWith((ref) => false),
        activeWorkspaceIdProvider.overrideWith(() => _FixedWsId('ws1')),
        meetingAutoDetectEnabledProvider.overrideWith(_DetectOff.new),
        meetingRecorderControllerProvider.overrideWith(() => recorder),
        meetingDetailProvider((
          workspaceId: 'ws1',
          meetingId: 'meeting-1',
        )).overrideWith((ref) => Stream.value(_testMeeting())),
        meetingSegmentsProvider((
          workspaceId: 'ws1',
          meetingId: 'meeting-1',
        )).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        builder: (context, child) => CcTheme(
          data: CcThemeData.light(),
          child: CcToastScope(child: child!),
        ),
      ),
    ),
  );
  await tester.pump();
  await tester.pump();
}

Finder _notesField() => find.descendant(
  of: find.byType(MeetingNotesEditor),
  matching: find.byType(EditableText),
);

/// A live capture whose input level the test drives, the way the recorder
/// pushes it several times a second.
class _MeteringRecorder extends _FixedMeetingRecorderController {
  _MeteringRecorder(super.state);

  void meter(double level) => state = state.copyWith(inputLevel: level);
}

/// Disables auto-detection so the screen never starts the polling timer /
/// process scan in a widget test.
class _DetectOff extends MeetingAutoDetectEnabledNotifier {
  @override
  bool build() => false;
}

Meeting _testMeeting() {
  final now = DateTime(2026, 6, 11);
  return Meeting(
    id: 'meeting-1',
    workspaceId: 'ws1',
    title: 'Test Meeting',
    status: MeetingStatus.recording,
    createdAt: now,
    updatedAt: now,
    startedAt: DateTime(2026, 1, 1),
  );
}

void main() {
  group('MeetingRecordScreen', () {
    group('not recording', () {
      testWidgets('renders not recording state when meetingId is null', (
        tester,
      ) async {
        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              activeWorkspaceIdProvider.overrideWith(() => _FixedWsId('ws1')),
              meetingRecorderControllerProvider.overrideWith(
                () => _FixedMeetingRecorderController(
                  const MeetingRecorderState(),
                ),
              ),
            ],
            child: testWrap(const MeetingRecordScreen()),
          ),
        );

        // Let the widget build and settle initial frame.
        await tester.pump();

        expect(find.text('No active recording.'), findsOneWidget);
        // The empty state offers the way back to the list.
        expect(find.text('All meetings'), findsOneWidget);

        // Dispose the screen to cancel its periodic ticker, avoiding pending
        // timer warnings.
        await tester.pumpWidget(const SizedBox());
      });
    });

    group('recording', () {
      testWidgets('renders recording UI when recording is active', (
        tester,
      ) async {
        // The recording bar lays its controls out in a single horizontal Row;
        // give the test a wider surface than the default 800px viewport so the
        // bar does not overflow.
        tester.view.physicalSize = const Size(900, 1400);
        tester.view.devicePixelRatio = 1.0;

        // Tolerate the transcript pane's header trailing-row overflow. The
        // "decoding on-device" caption is not wrapped in a Flexible; under the
        // test-only Ahem font every glyph is a full em box, so the caption
        // renders roughly twice its real width and overflows the pane header.
        // With the real UI font it fits within the screen's 1140px content cap,
        // so this is a benign, test-font-only visual overflow — this test only
        // asserts the recording controls are present, not pixel-perfect layout.
        final previousOnError = FlutterError.onError;
        FlutterError.onError = (details) {
          if (details.exceptionAsString().contains('A RenderFlex overflowed')) {
            return;
          }
          previousOnError?.call(details);
        };
        addTearDown(() {
          FlutterError.onError = previousOnError;
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final meeting = _testMeeting();

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              activeWorkspaceIdProvider.overrideWith(() => _FixedWsId('ws1')),
              meetingAutoDetectEnabledProvider.overrideWith(_DetectOff.new),
              meetingRecorderControllerProvider.overrideWith(
                () => _FixedMeetingRecorderController(
                  MeetingRecorderState.recording(
                    'meeting-1',
                    DateTime(2026, 1, 1),
                  ),
                ),
              ),
              meetingDetailProvider((
                workspaceId: 'ws1',
                meetingId: 'meeting-1',
              )).overrideWith((ref) => Stream.value(meeting)),
              meetingSegmentsProvider((
                workspaceId: 'ws1',
                meetingId: 'meeting-1',
              )).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
            ],
            child: testWrap(const MeetingRecordScreen()),
          ),
        );

        // Pump frames to let streams emit and widget build.
        await tester.pump();
        await tester.pump();

        // Recording bar renders with control buttons.
        expect(find.text('Pause'), findsOneWidget);
        expect(find.text('Stop & summarize'), findsOneWidget);

        // The meeting title is pre-filled from the streamed meeting. This used
        // to assert on 'Meeting title' — the field's HINT, which Material kept
        // in the tree (invisible) even when filled, so it never actually
        // checked the prefill. CcTextField drops the hint once there is text,
        // so assert on the streamed title itself.
        expect(find.text('Test Meeting'), findsOneWidget);

        // Dispose the screen to cancel its periodic ticker, avoiding pending
        // timer warnings.
        await tester.pumpWidget(const SizedBox());
      });
    });

    testWidgets('a title edit still debouncing is saved when the screen '
        'closes', (tester) async {
      tester.view.physicalSize = const Size(900, 1400);
      tester.view.devicePixelRatio = 1.0;
      final previousOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        // Same benign test-font overflow as the recording test above.
        if (details.exceptionAsString().contains('A RenderFlex overflowed')) {
          return;
        }
        previousOnError?.call(details);
      };
      addTearDown(() {
        FlutterError.onError = previousOnError;
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final saved = <String>[];
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdProvider.overrideWith(() => _FixedWsId('ws1')),
            meetingAutoDetectEnabledProvider.overrideWith(_DetectOff.new),
            meetingRecorderControllerProvider.overrideWith(
              () => _SavingRecorder(
                MeetingRecorderState.recording(
                  'meeting-1',
                  DateTime(2026, 1, 1),
                ),
                saved,
              ),
            ),
            meetingDetailProvider((
              workspaceId: 'ws1',
              meetingId: 'meeting-1',
            )).overrideWith((ref) => Stream.value(_testMeeting())),
            meetingSegmentsProvider((
              workspaceId: 'ws1',
              meetingId: 'meeting-1',
            )).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
          ],
          child: testWrap(const MeetingRecordScreen()),
        ),
      );
      await tester.pump();
      await tester.pump();

      await tester.enterText(find.text('Test Meeting'), 'Renamed');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));

      expect(saved, ['title meeting-1 Renamed']);
    });

    testWidgets('the input level alone does not rebuild the screen', (
      tester,
    ) async {
      tester.view.physicalSize = const Size(900, 1400);
      tester.view.devicePixelRatio = 1.0;
      final previousOnError = FlutterError.onError;
      FlutterError.onError = (details) {
        // Same benign test-font overflow as the recording test above.
        if (details.exceptionAsString().contains('A RenderFlex overflowed')) {
          return;
        }
        previousOnError?.call(details);
      };
      addTearDown(() {
        FlutterError.onError = previousOnError;
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      final recorder = _MeteringRecorder(
        MeetingRecorderState.recording('meeting-1', DateTime(2026, 1, 1)),
      );
      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdProvider.overrideWith(() => _FixedWsId('ws1')),
            meetingAutoDetectEnabledProvider.overrideWith(_DetectOff.new),
            meetingRecorderControllerProvider.overrideWith(() => recorder),
            meetingDetailProvider((
              workspaceId: 'ws1',
              meetingId: 'meeting-1',
            )).overrideWith((ref) => Stream.value(_testMeeting())),
            meetingSegmentsProvider((
              workspaceId: 'ws1',
              meetingId: 'meeting-1',
            )).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
          ],
          child: testWrap(const MeetingRecordScreen()),
        ),
      );
      await tester.pump();
      await tester.pump();

      var rebuilds = 0;
      debugOnRebuildDirtyWidget = (element, _) {
        if (element.widget is MeetingRecordScreen) {
          rebuilds++;
        }
      };
      addTearDown(() => debugOnRebuildDirtyWidget = null);
      for (final level in [0.2, 0.6, 0.4]) {
        recorder.meter(level);
        await tester.pump(const Duration(milliseconds: 16));
      }
      expect(rebuilds, 0);

      debugOnRebuildDirtyWidget = null;
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('Stop saves the notes still debouncing before it stops', (
      tester,
    ) async {
      final log = <String>[];
      await _pumpRoutedRecordScreen(
        tester,
        _OrderRecorder(
          MeetingRecorderState.recording('meeting-1', DateTime(2026, 1, 1)),
          log,
        ),
      );

      await tester.enterText(_notesField(), 'Decide on Friday');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Stop & summarize'));
      await tester.pump();
      await tester.pump();

      expect(log, ['notes Decide on Friday', 'stop']);
      expect(find.text('detail'), findsOneWidget);
    });

    testWidgets('Stop still stops when the screen is left while the notes '
        'save', (tester) async {
      final log = <String>[];
      await _pumpRoutedRecordScreen(
        tester,
        _OrderRecorder(
          MeetingRecorderState.recording('meeting-1', DateTime(2026, 1, 1)),
          log,
          saveDelay: const Duration(seconds: 1),
        ),
      );

      await tester.enterText(_notesField(), 'Decide on Friday');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(find.text('Stop & summarize'));
      await tester.pump();
      GoRouter.of(
        tester.element(find.byType(MeetingRecordScreen)),
      ).go('/workspaces/ws1/meetings/other');
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(find.byType(MeetingRecordScreen), findsNothing);

      await tester.pump(const Duration(seconds: 1));
      await tester.pump();

      expect(log, ['notes Decide on Friday', 'stop']);
    });

    testWidgets('a refused save flushed on close is not an unhandled error', (
      tester,
    ) async {
      final log = <String>[];
      await _pumpRoutedRecordScreen(
        tester,
        _OrderRecorder(
          MeetingRecorderState.recording('meeting-1', DateTime(2026, 1, 1)),
          log,
          refuse: true,
        ),
      );

      await tester.enterText(_notesField(), 'Last words');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpWidget(const SizedBox());
      await tester.pump(const Duration(seconds: 1));

      expect(log, ['notes Last words']);
      expect(tester.takeException(), isNull);
    });
  });
}
