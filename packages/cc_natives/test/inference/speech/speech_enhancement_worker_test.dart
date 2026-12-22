import 'dart:async';
import 'dart:typed_data';

import 'package:cc_domain/features/meetings/domain/services/speech_enhancer.dart';
import 'package:cc_natives/cc_natives.dart';
import 'package:test/test.dart';

/// Hands every chunk back one chunk late with each byte incremented, the way
/// a real enhancer holds audio back and changes it. [finish] returns what it
/// was still holding, so the output is as long as the input.
class _DelayingEnhancer implements SpeechEnhancer {
  Uint8List _held = Uint8List(0);

  @override
  Uint8List process(Uint8List pcm16) {
    final out = _held;
    _held = Uint8List.fromList([for (final b in pcm16) (b + 1) & 0xff]);
    return out;
  }

  @override
  Uint8List finish() {
    final out = _held;
    _held = Uint8List(0);
    return out;
  }

  @override
  void dispose() {}
}

/// Works for two chunks, then throws.
class _BreakingEnhancer implements SpeechEnhancer {
  int _seen = 0;

  @override
  Uint8List process(Uint8List pcm16) {
    if (++_seen > 2) {
      throw StateError('the model fell over');
    }
    return Uint8List.fromList([for (final b in pcm16) (b + 1) & 0xff]);
  }

  @override
  Uint8List finish() => Uint8List(0);

  @override
  void dispose() {}
}

SpeechEnhancer _delaying(SpeechEnhancerSpec spec, String? libPath) =>
    _DelayingEnhancer();
SpeechEnhancer _breaking(SpeechEnhancerSpec spec, String? libPath) =>
    _BreakingEnhancer();
SpeechEnhancer _unloadable(SpeechEnhancerSpec spec, String? libPath) =>
    throw StateError('no such model');

const _spec = SpeechEnhancerSpec(
  modelPath: '/models/enhancer.onnx',
  kind: SpeechEnhancerModelKind.dpdfnet,
);

List<Uint8List> _chunks(int count) => [
  for (var i = 0; i < count; i++) Uint8List.fromList([i, i, i, i]),
];

List<int> _flat(List<Uint8List> chunks) => [for (final c in chunks) ...c];

void main() {
  test('without a model the stream is handed back untouched', () {
    final enhancement = IsolateSpeechEnhancement(resolveModel: () => null);
    final pcm = Stream.value(Uint8List(4));
    expect(enhancement.enhance(pcm), same(pcm));
  });

  test(
    'the cleaned audio comes back in order and as long as what went in',
    () async {
      final enhancement = IsolateSpeechEnhancement(
        resolveModel: () => _spec,
        builder: _delaying,
      );
      final input = _chunks(20);
      final out = await enhancement
          .enhance(Stream.fromIterable(input))
          .toList();

      expect(_flat(out), [for (final b in _flat(input)) b + 1]);
    },
  );

  test('audio sent while the worker is still starting is not lost', () async {
    final enhancement = IsolateSpeechEnhancement(
      resolveModel: () => _spec,
      builder: _delaying,
    );
    // A synchronous controller delivers every chunk and the close before the
    // isolate has spawned.
    final source = StreamController<Uint8List>(sync: true);
    final out = enhancement.enhance(source.stream).toList();
    final input = _chunks(5);
    input.forEach(source.add);
    await source.close();

    expect(_flat(await out), [for (final b in _flat(input)) b + 1]);
  });

  test('an enhancer that cannot load leaves the audio as captured', () async {
    final warnings = <String>[];
    final enhancement = IsolateSpeechEnhancement(
      resolveModel: () => _spec,
      builder: _unloadable,
      onWarning: warnings.add,
    );
    final input = _chunks(6);
    final out = await enhancement.enhance(Stream.fromIterable(input)).toList();

    expect(_flat(out), _flat(input));
    expect(warnings.single, contains('no such model'));
  });

  test('an enhancer that breaks mid-stream hands the rest through, losing '
      'nothing', () async {
    final warnings = <String>[];
    final enhancement = IsolateSpeechEnhancement(
      resolveModel: () => _spec,
      builder: _breaking,
      onWarning: warnings.add,
    );
    final source = StreamController<Uint8List>();
    final out = <Uint8List>[];
    final done = enhancement
        .enhance(source.stream)
        .listen(out.add)
        .asFuture<void>();
    final input = _chunks(8);
    for (final chunk in input) {
      source.add(chunk);
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    await source.close();
    await done;

    // Two chunks were cleaned before the failure; every later one arrives
    // exactly as it was sent.
    expect(out.length, input.length);
    expect(_flat(out.sublist(0, 2)), [
      for (final b in _flat(input.sublist(0, 2))) b + 1,
    ]);
    expect(_flat(out.sublist(2)), _flat(input.sublist(2)));
    expect(warnings, hasLength(1));
  });

  test('cancelling the cleaned stream stops listening to the source', () async {
    final enhancement = IsolateSpeechEnhancement(
      resolveModel: () => _spec,
      builder: _delaying,
    );
    var cancelled = false;
    final source = StreamController<Uint8List>(
      onCancel: () => cancelled = true,
    );
    final sub = enhancement.enhance(source.stream).listen((_) {});
    source.add(Uint8List(4));
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await sub.cancel();

    expect(cancelled, isTrue);
  });
}
