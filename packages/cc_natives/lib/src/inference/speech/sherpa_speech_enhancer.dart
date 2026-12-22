import 'dart:ffi';
import 'dart:typed_data';

import 'package:cc_domain/features/meetings/domain/services/speech_enhancer.dart';
import 'package:cc_natives/src/inference/cc_inference_bindings.dart';
import 'package:cc_natives/src/inference/inference_library.dart';
import 'package:ffi/ffi.dart';

/// The model family a speech-enhancement file belongs to; it selects how the
/// native denoiser is configured (`CC_DENOISE_KIND_*` in `cc_inference.h`).
enum SpeechEnhancerModelKind {
  /// GTCRN (`gtcrn_simple.onnx`).
  gtcrn(0),

  /// DPDFNet (`dpdfnet*.onnx`).
  dpdfnet(1);

  const SpeechEnhancerModelKind(this.nativeKind);

  /// The value the native `cc_denoise_create` takes.
  final int nativeKind;
}

/// A [SpeechEnhancer] backed by the streaming denoiser of the `cc_inference`
/// native.
///
/// The call is synchronous and belongs to the isolate that created the
/// instance. The model is small next to a recognizer, yet a second of audio is
/// still milliseconds of solid CPU: hosts run it on a worker isolate rather
/// than on a loop that serves requests.
class SherpaSpeechEnhancer implements SpeechEnhancer {
  SherpaSpeechEnhancer._(this._bindings, this._handle);

  /// Builds an enhancer from the model at [modelPath].
  ///
  /// Binds the native for the isolate that constructs it; [libPath] is the
  /// absolute path of the `cc_inference` library for an isolate that cannot
  /// see the host's preferred path. Throws a [StateError] when the library or
  /// the model cannot be loaded, or the model does not work at 16 kHz.
  factory SherpaSpeechEnhancer.create({
    required String modelPath,
    required SpeechEnhancerModelKind kind,
    String? libPath,
  }) {
    final bindings = ensureInferenceBindings(explicitPath: libPath);
    if (bindings == null) {
      throw StateError(
        inferenceLibraryUnavailableMessage(searchedPath: libPath),
      );
    }
    final model = modelPath.toNativeUtf8(allocator: calloc);
    final Pointer<Void> handle;
    try {
      handle = bindings.denoiseCreate(model.cast<Uint8>(), kind.nativeKind, 1);
    } finally {
      calloc.free(model);
    }
    if (handle == nullptr) {
      throw StateError(
        readInferenceError(
          bindings,
          fallback: 'Failed to create the speech enhancer from $modelPath.',
        ),
      );
    }
    final rate = bindings.denoiseSampleRate(handle);
    if (rate != ccInferenceSampleRate) {
      bindings.denoiseDestroy(handle);
      throw StateError(
        'The speech enhancement model at $modelPath works at $rate Hz; '
        'capture is $ccInferenceSampleRate Hz.',
      );
    }
    return SherpaSpeechEnhancer._(bindings, handle);
  }

  /// Room for the samples a call gives back beyond the ones it was handed:
  /// the hops the model was holding (a tenth of a second is several of them).
  static const int _slackSamples = ccInferenceSampleRate ~/ 10;

  final CcInferenceBindings _bindings;
  Pointer<Void> _handle;

  @override
  Uint8List process(Uint8List pcm16) {
    final n = pcm16.lengthInBytes ~/ 2;
    if (_handle == nullptr || n == 0) {
      return Uint8List(0);
    }
    final input = calloc<Float>(n);
    try {
      final samples = input.asTypedList(n);
      final view = ByteData.sublistView(pcm16);
      for (var i = 0; i < n; i++) {
        samples[i] = view.getInt16(i * 2, Endian.little) / 32768.0;
      }
      return _collect(
        (out, capacity) => _bindings.denoiseRun(
          _handle,
          input,
          n,
          ccInferenceSampleRate,
          out,
          capacity,
        ),
        capacity: n + _slackSamples,
      );
    } finally {
      calloc.free(input);
    }
  }

  @override
  Uint8List finish() {
    if (_handle == nullptr) {
      return Uint8List(0);
    }
    return _collect(
      (out, capacity) =>
          _bindings.denoiseFlush(_handle, ccInferenceSampleRate, out, capacity),
      capacity: _slackSamples,
    );
  }

  /// Runs [first], then keeps collecting whatever the native still holds for
  /// want of room, and returns it all as PCM16.
  Uint8List _collect(
    int Function(Pointer<Float> out, int capacity) first, {
    required int capacity,
  }) {
    final out = calloc<Float>(capacity);
    try {
      final bytes = BytesBuilder(copy: false);
      var written = first(out, capacity);
      while (true) {
        if (written < 0) {
          throw StateError(
            readInferenceError(
              _bindings,
              fallback: 'The speech enhancer failed.',
            ),
          );
        }
        if (written > 0) {
          bytes.add(_toPcm16(out.asTypedList(written)));
        }
        if (written < capacity) {
          break;
        }
        // The buffer came back full: more may be queued in the handle.
        written = _bindings.denoiseRun(
          _handle,
          nullptr,
          0,
          ccInferenceSampleRate,
          out,
          capacity,
        );
      }
      return bytes.takeBytes();
    } finally {
      calloc.free(out);
    }
  }

  @override
  void dispose() {
    if (_handle != nullptr) {
      _bindings.denoiseDestroy(_handle);
      _handle = nullptr;
    }
  }

  static Uint8List _toPcm16(Float32List samples) {
    final out = Uint8List(samples.length * 2);
    final view = ByteData.sublistView(out);
    for (var i = 0; i < samples.length; i++) {
      final scaled = (samples[i] * 32768.0).round();
      view.setInt16(
        i * 2,
        scaled < -32768 ? -32768 : (scaled > 32767 ? 32767 : scaled),
        Endian.little,
      );
    }
    return out;
  }
}
