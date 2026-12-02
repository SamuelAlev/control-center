import 'dart:async';

import 'package:cc_domain/features/meetings/domain/services/meeting_detection.dart';
import 'package:cc_domain/features/meetings/domain/services/meeting_signal_collector.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_detection_controller.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_recorder_controller.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_recorder_state.dart';
import 'package:control_center/features/meetings/presentation/notifiers/meeting_signal_collector_bindings.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

class _IdleRecorder extends MeetingRecorderController {
  @override
  MeetingRecorderState build() => MeetingRecorderState.idle;
}

class _BlockingCollector implements MeetingSignalCollector {
  final Completer<List<MeetingSignal>> completer = Completer();

  @override
  Future<List<MeetingSignal>> sample(DateTime now) => completer.future;
}

void main() {
  test(
    'disposing while sample() is awaiting does not throw UnmountedRefException',
    () async {
      final collector = _BlockingCollector();
      final container = ProviderContainer(
        overrides: [
          appPreferencesProvider.overrideWithValue(AppPreferences.inMemory()),
          meetingSignalCollectorProvider.overrideWithValue(collector),
          meetingRecorderControllerProvider.overrideWith(_IdleRecorder.new),
        ],
      );

      final controller = container.read(
        meetingDetectionControllerProvider.notifier,
      );
      // Wait a microtask so _tick() starts and awaits collector.sample().
      await Future<void>.delayed(Duration.zero);

      container.dispose();
      collector.completer.complete(const []);
      await Future<void>.delayed(Duration.zero);

      expect(controller.accept, returnsNormally);
      expect(controller.dismiss, returnsNormally);
      expect(controller.clearAutoStop, returnsNormally);
    },
  );
}
