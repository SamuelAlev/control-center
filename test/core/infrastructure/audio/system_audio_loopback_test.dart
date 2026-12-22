import 'dart:async';
import 'dart:typed_data';

import 'package:cc_domain/core/domain/ports/system_audio_capture_port.dart';
import 'package:control_center/core/infrastructure/audio/system_audio_loopback.dart';
import 'package:flutter_test/flutter_test.dart';

/// A platform capture with one session, like the real one: [events] records
/// each start and each stop (a cancelled stream), and a stop takes a moment.
class _OneSessionCapture implements SystemAudioCapturePort {
  final List<String> events = [];
  StreamController<Uint8List>? live;
  int running = 0;

  @override
  Future<bool> isSupported() async => true;

  @override
  Future<bool> requestPermission() async => true;

  @override
  Future<List<SystemAudioSource>> listSources() async => const [];

  @override
  Stream<Uint8List> capture({String? sourceId}) {
    late final StreamController<Uint8List> controller;
    controller = StreamController<Uint8List>(
      onListen: () {
        running++;
        events.add('start');
        live = controller;
      },
      onCancel: () async {
        await Future<void>.delayed(const Duration(milliseconds: 10));
        running--;
        events.add('stop');
      },
    );
    return controller.stream;
  }

  @override
  Future<void> stop() async => events.add('port.stop');
}

void main() {
  late _OneSessionCapture port;
  late SystemAudioLoopback loopback;

  setUp(() {
    port = _OneSessionCapture();
    loopback = SystemAudioLoopback(port);
  });

  test('a borrower gets the mixdown while nothing else holds it', () async {
    final frames = <Uint8List>[];
    final sub = loopback.borrowMixdown()!.listen(frames.add);
    await pumpEventQueue();
    port.live!.add(Uint8List.fromList([1, 2]));
    await pumpEventQueue();

    expect(frames.single, [1, 2]);
    await sub.cancel();
    expect(port.events, ['start', 'stop']);
  });

  test('a second borrower is turned away until the first is done', () async {
    final sub = loopback.borrowMixdown()!.listen((_) {});
    await pumpEventQueue();
    expect(loopback.borrowMixdown(), isNull);

    await sub.cancel();
    expect(loopback.borrowMixdown(), isNotNull);
  });

  test('nothing is lent while a recording holds the capture', () async {
    final recording = loopback.capture().listen((_) {});
    await pumpEventQueue();
    expect(loopback.borrowMixdown(), isNull);

    await recording.cancel();
    expect(loopback.borrowMixdown(), isNotNull);
  });

  test('a recording that starts during a loan ends it, and starts its own '
      'capture only once the loan has stopped', () async {
    var loanDone = false;
    loopback.borrowMixdown()!.listen((_) {}, onDone: () => loanDone = true);
    await pumpEventQueue();

    final frames = <Uint8List>[];
    final recording = loopback.capture().listen(frames.add);
    await Future<void>.delayed(const Duration(milliseconds: 50));

    expect(loanDone, isTrue);
    // Never two sessions at once: the platform would ignore the second
    // start and the loan's stop would then end the recording's audio.
    expect(port.events, ['start', 'stop', 'start']);
    expect(port.running, 1);

    port.live!.add(Uint8List.fromList([7]));
    await pumpEventQueue();
    expect(frames.single, [7]);
    await recording.cancel();
  });

  test('stop ends a loan and stops the platform capture', () async {
    var loanDone = false;
    loopback.borrowMixdown()!.listen((_) {}, onDone: () => loanDone = true);
    await pumpEventQueue();

    await loopback.stop();
    await pumpEventQueue();
    expect(loanDone, isTrue);
    expect(port.events, ['start', 'stop', 'port.stop']);
  });
}
