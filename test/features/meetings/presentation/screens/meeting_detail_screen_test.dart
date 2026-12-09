import 'dart:async';

import 'package:cc_domain/features/meetings/domain/entities/meeting.dart';
import 'package:cc_domain/features/meetings/domain/entities/meeting_segment.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_recorder_controller.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_recorder_state.dart';
import 'package:control_center/features/meetings/presentation/screens/meeting_detail_screen.dart';
import 'package:control_center/features/meetings/presentation/widgets/detail/meeting_notes_tab.dart';
import 'package:control_center/features/meetings/presentation/widgets/detail/meeting_playback_bar.dart';
import 'package:control_center/features/meetings/providers/meeting_providers.dart';
import 'package:control_center/features/workspaces/providers/workspace_providers.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../../helpers/active_workspace.dart';
import '../../../../helpers/test_wrap.dart';

const _workspaceId = 'ws1';
const _meetingId = 'm1';
const _meetingRef = (workspaceId: _workspaceId, meetingId: _meetingId);

Meeting _makeMeeting({
  MeetingStatus status = MeetingStatus.done,
  String? audioPath,
  String id = _meetingId,
  String userNotes = '',
}) {
  final now = DateTime(2026, 6, 11, 14, 30);
  return Meeting(
    id: id,
    workspaceId: _workspaceId,
    title: 'Test Standup',
    status: status,
    audioPath: audioPath,
    userNotes: userNotes,
    createdAt: now,
    updatedAt: now,
    startedAt: now.subtract(const Duration(minutes: 30)),
  );
}

class _FixedWsId extends ActiveWorkspaceIdNotifier {
  _FixedWsId(this._id);
  final String _id;
  @override
  String? build() => _id;
}

class _FakeRecorder extends MeetingRecorderController {
  @override
  MeetingRecorderState build() => const MeetingRecorderState();
}

/// Records every notes save instead of sending it.
class _RecordingRecorder extends MeetingRecorderController {
  _RecordingRecorder(this.saved);

  final List<(String, String)> saved;

  @override
  MeetingRecorderState build() => const MeetingRecorderState();

  @override
  Future<void> updateNotes({
    required String workspaceId,
    required String meetingId,
    required String notes,
  }) async {
    saved.add((meetingId, notes));
  }
}

const _otherMeetingId = 'm2';
const _otherMeetingRef = (
  workspaceId: _workspaceId,
  meetingId: _otherMeetingId,
);

/// The detail screen for whichever id [meetingId] holds, with both meetings
/// served, so a test can move from one to the other in place the way the
/// router does (one page key for every meeting id).
Widget _switchableDetail(
  ValueNotifier<String> meetingId,
  List<(String, String)> saved,
) {
  return ProviderScope(
    overrides: [
      activeWorkspaceIdProvider.overrideWith(() => _FixedWsId(_workspaceId)),
      meetingRecorderControllerProvider.overrideWith(
        () => _RecordingRecorder(saved),
      ),
      meetingDetailProvider(_meetingRef).overrideWith(
        (ref) => Stream.value(_makeMeeting(userNotes: 'Notes of A')),
      ),
      meetingSegmentsProvider(
        _meetingRef,
      ).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
      meetingDetailProvider(_otherMeetingRef).overrideWith(
        (ref) => Stream.value(
          _makeMeeting(id: _otherMeetingId, userNotes: 'Notes of B'),
        ),
      ),
      meetingSegmentsProvider(
        _otherMeetingRef,
      ).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
    ],
    child: testWrap(
      ValueListenableBuilder<String>(
        valueListenable: meetingId,
        builder: (_, id, _) => MeetingDetailScreen(meetingId: id),
      ),
    ),
  );
}

/// Records the workspace each notes save goes out under, and refuses every
/// save when [refuse] is set.
class _WorkspaceRecorder extends MeetingRecorderController {
  _WorkspaceRecorder(this.saved, {this.refuse = false});

  final List<(String?, String, String)> saved;
  final bool refuse;

  @override
  MeetingRecorderState build() => const MeetingRecorderState();

  @override
  Future<void> updateNotes({
    required String workspaceId,
    required String meetingId,
    required String notes,
  }) async {
    saved.add((workspaceId, meetingId, notes));
    if (refuse) {
      throw StateError('refused');
    }
  }
}

/// The detail screen for meeting A in [_workspaceId], in a container the test
/// drives, so it can switch the active workspace under the open page.
Future<ProviderContainer> _pumpWorkspaceDetail(
  WidgetTester tester,
  _WorkspaceRecorder recorder,
) async {
  const otherRef = (workspaceId: 'ws2', meetingId: _meetingId);
  final container = ProviderContainer(
    overrides: [
      activeWorkspaceIdOverride(_workspaceId),
      meetingRecorderControllerProvider.overrideWith(() => recorder),
      meetingDetailProvider(_meetingRef).overrideWith(
        (ref) => Stream.value(_makeMeeting(userNotes: 'Notes of A')),
      ),
      meetingSegmentsProvider(
        _meetingRef,
      ).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
      // After the switch the page reads the other workspace; keep it loading.
      meetingDetailProvider(
        otherRef,
      ).overrideWith((ref) => const Stream<Meeting?>.empty()),
      meetingSegmentsProvider(
        otherRef,
      ).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
    ],
  );
  addTearDown(container.dispose);
  await tester.pumpWidget(
    UncontrolledProviderScope(
      container: container,
      child: testWrap(const MeetingDetailScreen(meetingId: _meetingId)),
    ),
  );
  await tester.pump();
  await tester.pump();
  return container;
}

MeetingNotesTab _notesTab(WidgetTester tester) =>
    tester.widget<MeetingNotesTab>(find.byType(MeetingNotesTab));

void main() {
  group('MeetingDetailScreen', () {
    testWidgets('renders meeting title in the detail header', (tester) async {
      final meeting = _makeMeeting();

      await tester.pumpWidget(
        ProviderScope(
          overrides: [
            activeWorkspaceIdProvider.overrideWith(
              () => _FixedWsId(_workspaceId),
            ),
            meetingRecorderControllerProvider.overrideWith(_FakeRecorder.new),
            meetingDetailProvider(
              _meetingRef,
            ).overrideWith((ref) => Stream.value(meeting)),
            meetingSegmentsProvider(
              _meetingRef,
            ).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
          ],
          child: testWrap(const MeetingDetailScreen(meetingId: _meetingId)),
        ),
      );

      // Allow async streams to settle.
      await tester.pump();
      await tester.pump();

      expect(find.text('Test Standup'), findsOneWidget);
    });

    testWidgets(
      'renders loading indicator while meeting stream has not emitted',
      (tester) async {
        // A stream that never emits keeps the provider in loading state.
        final loadingController = StreamController<Meeting?>();

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              activeWorkspaceIdProvider.overrideWith(
                () => _FixedWsId(_workspaceId),
              ),
              meetingRecorderControllerProvider.overrideWith(_FakeRecorder.new),
              meetingDetailProvider(
                _meetingRef,
              ).overrideWith((ref) => loadingController.stream),
              meetingSegmentsProvider(
                _meetingRef,
              ).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
            ],
            child: testWrap(const MeetingDetailScreen(meetingId: _meetingId)),
          ),
        );

        addTearDown(loadingController.close);

        await tester.pump();
        await tester.pump();

        expect(find.byType(CcSpinner), findsOneWidget);
      },
    );

    testWidgets(
      'hides the playback bar while recording (audio files still open)',
      (tester) async {
        final meeting = _makeMeeting(
          status: MeetingStatus.recording,
          audioPath: '/tmp/meeting-audio',
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              activeWorkspaceIdProvider.overrideWith(
                () => _FixedWsId(_workspaceId),
              ),
              meetingRecorderControllerProvider.overrideWith(_FakeRecorder.new),
              meetingDetailProvider(
                _meetingRef,
              ).overrideWith((ref) => Stream.value(meeting)),
              meetingSegmentsProvider(
                _meetingRef,
              ).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
              // Keep the loader off the real isolate/filesystem.
              meetingAudioClipProvider.overrideWith((ref, arg) => null),
            ],
            child: testWrap(const MeetingDetailScreen(meetingId: _meetingId)),
          ),
        );

        await tester.pump();
        await tester.pump();

        // audioPath is set, but the recording is still in progress, so the bar
        // must stay hidden until the meeting finalizes.
        expect(find.byType(MeetingPlaybackBar), findsNothing);
      },
    );

    testWidgets(
      'shows the playback bar once the meeting has finished recording',
      (tester) async {
        final meeting = _makeMeeting(
          status: MeetingStatus.done,
          audioPath: '/tmp/meeting-audio',
        );

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              activeWorkspaceIdProvider.overrideWith(
                () => _FixedWsId(_workspaceId),
              ),
              meetingRecorderControllerProvider.overrideWith(_FakeRecorder.new),
              meetingDetailProvider(
                _meetingRef,
              ).overrideWith((ref) => Stream.value(meeting)),
              meetingSegmentsProvider(
                _meetingRef,
              ).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
              // Return no clip so the bar mounts without spinning up an
              // AudioPlayer; this test only asserts the bar's presence.
              meetingAudioClipProvider.overrideWith((ref, arg) => null),
            ],
            child: testWrap(const MeetingDetailScreen(meetingId: _meetingId)),
          ),
        );

        await tester.pump();
        await tester.pump();

        expect(find.byType(MeetingPlaybackBar), findsOneWidget);
      },
    );

    // The header carries a flexible title beside three actions, which is the
    // most overflow-prone row in the feature; below 1100px window width those
    // actions drop their labels for tooltipped icon buttons.
    for (final width in [768.0, 1024.0, 1280.0, 1920.0]) {
      testWidgets('header lays out without overflow at ${width.toInt()}px', (
        tester,
      ) async {
        tester.view.physicalSize = Size(width, 900);
        tester.view.devicePixelRatio = 1.0;
        addTearDown(() {
          tester.view.resetPhysicalSize();
          tester.view.resetDevicePixelRatio();
        });

        final overflows = <String>[];
        final previousOnError = FlutterError.onError;
        FlutterError.onError = (details) {
          if (details.exceptionAsString().contains('A RenderFlex overflowed')) {
            overflows.add(details.exceptionAsString().split('\n').first);
            return;
          }
          previousOnError?.call(details);
        };

        await tester.pumpWidget(
          ProviderScope(
            overrides: [
              activeWorkspaceIdProvider.overrideWith(
                () => _FixedWsId(_workspaceId),
              ),
              meetingRecorderControllerProvider.overrideWith(_FakeRecorder.new),
              meetingDetailProvider(
                _meetingRef,
              ).overrideWith((ref) => Stream.value(_makeMeeting())),
              meetingSegmentsProvider(
                _meetingRef,
              ).overrideWith((ref) => Stream.value(const <MeetingSegment>[])),
            ],
            child: testWrap(const MeetingDetailScreen(meetingId: _meetingId)),
          ),
        );
        await tester.pumpAndSettle();
        FlutterError.onError = previousOnError;

        expect(overflows, isEmpty, reason: overflows.join('\n'));
      });
    }

    testWidgets('moving to another meeting shows that meeting\'s notes', (
      tester,
    ) async {
      final id = ValueNotifier(_meetingId);
      addTearDown(id.dispose);
      final saved = <(String, String)>[];
      await tester.pumpWidget(_switchableDetail(id, saved));
      await tester.pump();
      await tester.pump();
      expect(_notesTab(tester).notesController.text, 'Notes of A');

      id.value = _otherMeetingId;
      await tester.pump();
      await tester.pump();

      expect(_notesTab(tester).notesController.text, 'Notes of B');
      expect(saved, isEmpty);
    });

    testWidgets('an edit still debouncing is saved to the meeting it was '
        'typed in when the page moves to another meeting', (tester) async {
      final id = ValueNotifier(_meetingId);
      addTearDown(id.dispose);
      final saved = <(String, String)>[];
      await tester.pumpWidget(_switchableDetail(id, saved));
      await tester.pump();
      await tester.pump();

      _notesTab(tester).onNotesChanged('Typed in A');
      await tester.pump(const Duration(milliseconds: 100));
      id.value = _otherMeetingId;
      await tester.pump();
      await tester.pump(const Duration(seconds: 1));

      expect(saved, [(_meetingId, 'Typed in A')]);
    });

    testWidgets('an edit still debouncing is saved when the page closes', (
      tester,
    ) async {
      final id = ValueNotifier(_meetingId);
      addTearDown(id.dispose);
      final saved = <(String, String)>[];
      await tester.pumpWidget(_switchableDetail(id, saved));
      await tester.pump();
      await tester.pump();

      _notesTab(tester).onNotesChanged('Last words');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));

      expect(saved, [(_meetingId, 'Last words')]);
    });

    testWidgets('an edit still debouncing is saved in the workspace it was '
        'typed in when the active workspace changes', (tester) async {
      final saved = <(String?, String, String)>[];
      final container = await _pumpWorkspaceDetail(
        tester,
        _WorkspaceRecorder(saved),
      );

      _notesTab(tester).onNotesChanged('Typed in ws1');
      await tester.pump(const Duration(milliseconds: 100));
      await container.read(activeWorkspaceIdProvider.notifier).setActive('ws2');
      await tester.pump(const Duration(seconds: 1));

      expect(saved, [(_workspaceId, _meetingId, 'Typed in ws1')]);
    });

    testWidgets('a refused save flushed on close is not an unhandled error', (
      tester,
    ) async {
      final saved = <(String?, String, String)>[];
      await _pumpWorkspaceDetail(
        tester,
        _WorkspaceRecorder(saved, refuse: true),
      );

      _notesTab(tester).onNotesChanged('Last words');
      await tester.pump(const Duration(milliseconds: 100));
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 1));

      expect(saved, hasLength(1));
      expect(tester.takeException(), isNull);
    });
  });
}
