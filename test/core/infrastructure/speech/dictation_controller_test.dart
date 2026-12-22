import 'dart:async';

import 'package:cc_domain/features/dictation/domain/dictation_control_port.dart';
import 'package:control_center/core/infrastructure/speech/dictation_controller.dart';
import 'package:control_center/core/providers/rpc_client_provider.dart';
import 'package:control_center/core/providers/storage_providers.dart';
import 'package:control_center/di/providers.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../../helpers/fake_rpc_client.dart';

/// A host that cannot open a dictation session: `start` waits on [gate],
/// then fails (no ASR model installed, say).
class _FailingControl implements DictationControlPort {
  final gate = Completer<void>();

  @override
  Future<String> start({required bool noiseSuppression}) async {
    await gate.future;
    throw StateError('no ASR model installed');
  }

  @override
  Future<void> ingestAudio({
    required String dictationId,
    required int seq,
    required Uint8List pcm,
  }) async {}

  @override
  Future<void> stop({required String dictationId}) async {}

  @override
  Stream<DictationPartial> watchPartials(String dictationId) =>
      const Stream.empty();
}

const _recordChannel = MethodChannel('com.llfbandit.record/messages');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  /// Every call the `record` plugin makes to its native side.
  late List<String> recorderCalls;
  late _FailingControl control;
  late ProviderContainer container;

  setUp(() {
    recorderCalls = [];
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_recordChannel, (call) async {
          recorderCalls.add(call.method);
          return call.method == 'hasPermission' ? true : null;
        });
    control = _FailingControl();
    container = ProviderContainer(
      overrides: [
        rpcClientProvider.overrideWithValue(FakeRpcHost().client()),
        appPreferencesProvider.overrideWithValue(AppPreferences.inMemory()),
        dictationControlProvider.overrideWithValue(control),
      ],
    );
  });

  tearDown(() {
    container.dispose();
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_recordChannel, null);
  });

  int count(String method) => recorderCalls.where((m) => m == method).length;

  test('a start the host refuses releases the microphone it opened', () async {
    final notifier = container.read(dictationControllerProvider.notifier);
    control.gate.complete();

    expect(await notifier.start(), isFalse);

    expect(count('create'), 1);
    expect(count('dispose'), 1);
    expect(
      container.read(dictationControllerProvider).errorKind,
      DictationErrorKind.startFailed,
    );
  });

  test('a second start while the first is still opening is refused', () async {
    final notifier = container.read(dictationControllerProvider.notifier);
    final first = notifier.start();
    final second = notifier.start();
    control.gate.complete();

    expect(await second, isFalse);
    expect(await first, isFalse);

    expect(count('create'), 1, reason: 'only one microphone was opened');
    expect(count('dispose'), 1, reason: 'and it was released');
  });
}
