import 'dart:typed_data';

import 'package:cc_host/cc_host.dart' show RemoteRpcSession;
import 'package:control_center/core/infrastructure/audio/pcm_uplink.dart';
import 'package:control_center/core/infrastructure/speech/dictation_controller.dart';
import 'package:control_center/features/meetings/providers/meeting_channel_uplink.dart';
import 'package:flutter_test/flutter_test.dart';

/// The host refuses a session that makes more than its per-minute request
/// budget, and streamed audio is the one thing a client sends without pause
/// for an hour. One call per captured chunk used to overrun the budget: the
/// channel fell minutes behind and audio was lost. These tests hold the
/// audio's share of the budget, so a smaller batch size cannot bring that
/// back unnoticed.
void main() {
  /// Calls one uplink makes for a minute of audio captured in [chunkMs]
  /// chunks, with a host that answers at once (the fastest it can go).
  Future<int> callsPerMinute(int minBatchBytes, {required int chunkMs}) async {
    var calls = 0;
    final uplink = PcmUplink(
      send: (seq, pcm) async => calls++,
      minBatchBytes: minBatchBytes,
    );
    final chunk = Uint8List(16000 * 2 * chunkMs ~/ 1000);
    for (var ms = 0; ms < 60000; ms += chunkMs) {
      uplink.add(chunk);
      await Future<void>.delayed(Duration.zero);
    }
    await uplink.flush();
    return calls;
  }

  const budget = RemoteRpcSession.fullClientRequestBudgetPerMinute;

  test('a dictation during a two-channel meeting stays under half the '
      'session budget', () async {
    // 10 ms is the smallest chunk any capture path delivers (the macOS
    // system-audio tap); smaller chunks cannot raise the call rate, since a
    // batch waits for its bytes.
    final dictation = await callsPerMinute(
      DictationController.uplinkBatchBytes,
      chunkMs: 10,
    );
    final channel = await callsPerMinute(meetingUplinkBatchBytes, chunkMs: 10);
    expect(dictation, lessThanOrEqualTo(470));
    expect(channel, lessThanOrEqualTo(376));
    expect(dictation + 2 * channel, lessThan(budget ~/ 2));
  });

  test('audio that queued up behind a slow host is sent in fewer, larger '
      'calls', () async {
    var calls = 0;
    final uplink = PcmUplink(
      send: (seq, pcm) async => calls++,
      minBatchBytes: meetingUplinkBatchBytes,
    );
    // Thirty seconds arrive before the first answer: a stalled connection.
    final chunk = Uint8List(320);
    for (var i = 0; i < 3000; i++) {
      uplink.add(chunk);
    }
    await uplink.flush();
    expect(calls, lessThanOrEqualTo(16));
  });
}
