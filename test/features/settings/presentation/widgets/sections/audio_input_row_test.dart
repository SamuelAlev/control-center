import 'dart:async';
import 'dart:typed_data';

import 'package:control_center/core/infrastructure/audio/audio_input_settings.dart';
import 'package:control_center/features/settings/presentation/widgets/sections/system/audio_input_row.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:record/record.dart';

import '../../../../../helpers/test_wrap.dart';

void main() {
  // Built inside each test body: a Completer made in setUp lives outside the
  // test's fake-async zone, and `pump` would never deliver its completion.
  _FakeRecordPlatform install() {
    final original = RecordPlatform.instance;
    final platform = _FakeRecordPlatform();
    RecordPlatform.instance = platform;
    addTearDown(() => RecordPlatform.instance = original);
    return platform;
  }

  Widget row() => ProviderScope(
    overrides: [
      audioInputDevicesProvider.overrideWith(
        (ref) => Future.value(const <InputDevice>[]),
      ),
      audioInputDeviceProvider.overrideWith(_NoDeviceNotifier.new),
    ],
    child: testWrap(const AudioInputRow()),
  );

  group('AudioInputRow mic test', () {
    testWidgets('a second tap while the test starts opens no second mic', (
      tester,
    ) async {
      final platform = install();
      await tester.pumpWidget(row());
      await tester.pump();

      await tester.tap(find.text('Test'));
      await tester.pump();
      // Still waiting on the permission prompt: the button reads Test.
      await tester.tap(find.text('Test'));
      await tester.pump();

      platform.permission.complete(true);
      await tester.pump();
      await tester.pump();

      expect(platform.streamsStarted, hasLength(1));

      // Leaving the page stops the one test that runs. The teardown awaits a
      // subscription cancel whose completed future belongs to the root zone,
      // so it resumes only once the real event loop turns.
      await tester.pumpWidget(const SizedBox());
      for (var i = 0; i < 3; i++) {
        await tester.runAsync(() => Future<void>.delayed(Duration.zero));
        await tester.pump();
      }
      expect(platform.live, isEmpty);
    });

    testWidgets('leaving the page while the test starts releases the mic', (
      tester,
    ) async {
      final platform = install();
      await tester.pumpWidget(row());
      await tester.pump();

      await tester.tap(find.text('Test'));
      await tester.pump();
      await tester.pumpWidget(const SizedBox());

      platform.permission.complete(true);
      await tester.pump();
      await tester.pump();

      expect(tester.takeException(), isNull);
      expect(platform.live, isEmpty);
    });
  });
}

class _NoDeviceNotifier extends AudioInputDeviceNotifier {
  @override
  String? build() => null;
}

/// Records which recorders started a stream and which were let go.
class _FakeRecordPlatform extends RecordPlatform {
  final Completer<bool> permission = Completer<bool>();
  final List<String> streamsStarted = [];
  final Set<String> _released = {};

  /// Recorders whose stream started and that were neither stopped nor
  /// disposed: a microphone left open.
  Set<String> get live => {
    for (final id in streamsStarted)
      if (!_released.contains(id)) id,
  };

  @override
  Future<void> create(String recorderId) async {}

  @override
  Future<bool> hasPermission(String recorderId, {bool request = true}) =>
      permission.future;

  @override
  Future<Stream<Uint8List>> startStream(
    String recorderId,
    RecordConfig config,
  ) async {
    streamsStarted.add(recorderId);
    // A live microphone: frames until someone stops listening.
    return StreamController<Uint8List>().stream;
  }

  @override
  Future<String?> stop(String recorderId) async {
    _released.add(recorderId);
    return null;
  }

  @override
  Future<void> dispose(String recorderId) async => _released.add(recorderId);

  @override
  Future<void> cancel(String recorderId) async => _released.add(recorderId);

  @override
  Future<void> start(
    String recorderId,
    RecordConfig config, {
    required String path,
  }) async {}

  @override
  Future<void> pause(String recorderId) async {}

  @override
  Future<void> resume(String recorderId) async {}

  @override
  Future<bool> isRecording(String recorderId) async => false;

  @override
  Future<bool> isPaused(String recorderId) async => false;

  @override
  Future<Amplitude> getAmplitude(String recorderId) async =>
      Amplitude(current: -160, max: -160);

  @override
  Future<bool> isEncoderSupported(
    String recorderId,
    AudioEncoder encoder,
  ) async => true;

  @override
  Future<List<InputDevice>> listInputDevices(String recorderId) async =>
      const [];

  @override
  Stream<RecordState> onStateChanged(String recorderId) =>
      const Stream<RecordState>.empty();

  @override
  void setOnConfigChanged(
    String recorderId,
    void Function(RecordConfig config)? handler,
  ) {}
}
