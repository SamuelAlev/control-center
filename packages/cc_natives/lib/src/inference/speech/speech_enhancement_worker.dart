import 'dart:async';
import 'dart:collection';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:cc_domain/features/meetings/domain/services/speech_enhancer.dart';
import 'package:cc_natives/src/inference/speech/sherpa_speech_enhancer.dart';

/// What a worker needs to build its [SpeechEnhancer]: an installed model.
class SpeechEnhancerSpec {
  /// Creates a [SpeechEnhancerSpec].
  const SpeechEnhancerSpec({required this.modelPath, required this.kind});

  /// Absolute path of the model file.
  final String modelPath;

  /// The model's family.
  final SpeechEnhancerModelKind kind;
}

/// Builds the enhancer inside the worker isolate. A top-level or static
/// function: it crosses the isolate boundary.
typedef SpeechEnhancerBuilder =
    SpeechEnhancer Function(SpeechEnhancerSpec spec, String? libPath);

SpeechEnhancer _buildSherpaEnhancer(SpeechEnhancerSpec spec, String? libPath) =>
    SherpaSpeechEnhancer.create(
      modelPath: spec.modelPath,
      kind: spec.kind,
      libPath: libPath,
    );

/// A [SpeechEnhancementPort] that gives every stream its own worker isolate.
///
/// The enhancer is a synchronous native call costing tens of milliseconds of
/// CPU per second of audio: on the host's main isolate that is time taken
/// from every request it serves, so the model is loaded and run on a worker
/// that lives exactly as long as the stream.
class IsolateSpeechEnhancement implements SpeechEnhancementPort {
  /// Creates an [IsolateSpeechEnhancement].
  ///
  /// [_resolveModel] answers, per stream, with the installed model or null
  /// while there is none (the stream then passes through untouched). [_libPath]
  /// is the `cc_inference` library for the worker, which cannot see the
  /// host's preferred path. [_onWarning] hears why a stream fell back to its
  /// raw audio.
  IsolateSpeechEnhancement({
    required this._resolveModel,
    this._libPath,
    this._onWarning,
    this._builder = _buildSherpaEnhancer,
  });

  final SpeechEnhancerSpec? Function() _resolveModel;
  final String? _libPath;
  final void Function(String message)? _onWarning;
  final SpeechEnhancerBuilder _builder;

  @override
  Stream<Uint8List> enhance(Stream<Uint8List> pcm) {
    final spec = _resolveModel();
    if (spec == null) {
      return pcm;
    }
    return _EnhancedStream(
      pcm,
      spec: spec,
      libPath: _libPath,
      builder: _builder,
      onWarning: _onWarning,
    ).stream;
  }
}

/// One stream's trip through its worker.
///
/// The worker answers every chunk it is sent, in order, with the cleaned
/// audio that became ready (possibly none). Chunks stay queued here until
/// their answer arrives, so when the worker fails nothing is lost: what it
/// had not answered is emitted as it came, and so is everything after.
class _EnhancedStream {
  _EnhancedStream(
    this._source, {
    required this.spec,
    required this.libPath,
    required this.builder,
    required this.onWarning,
  }) {
    _out
      ..onListen = _start
      ..onCancel = _cancel;
  }

  final Stream<Uint8List> _source;
  final SpeechEnhancerSpec spec;
  final String? libPath;
  final SpeechEnhancerBuilder builder;
  final void Function(String message)? onWarning;

  final StreamController<Uint8List> _out = StreamController<Uint8List>();

  Stream<Uint8List> get stream => _out.stream;

  StreamSubscription<Uint8List>? _sourceSub;
  ReceivePort? _fromWorker;
  Isolate? _isolate;
  SendPort? _toWorker;

  /// Chunks sent (or waiting to be sent) and not yet answered, oldest first.
  final Queue<Uint8List> _unanswered = Queue<Uint8List>();

  /// How many of [_unanswered] are still waiting for the worker to come up.
  int _unsent = 0;
  bool _sourceDone = false;
  bool _finishSent = false;
  bool _failed = false;
  bool _closed = false;

  void _start() {
    final fromWorker = _fromWorker = ReceivePort();
    fromWorker.listen(_onWorkerMessage);
    unawaited(
      Isolate.spawn(
            _workerMain,
            _WorkerInit(fromWorker.sendPort, spec, libPath, builder),
            onError: fromWorker.sendPort,
            onExit: fromWorker.sendPort,
            debugName: 'speech-enhancer',
          )
          .then((isolate) {
            if (_closed) {
              isolate.kill(priority: Isolate.immediate);
            } else {
              _isolate = isolate;
            }
          })
          .catchError((Object e) => _fail('could not start: $e')),
    );
    _sourceSub = _source.listen(
      (chunk) {
        if (_failed) {
          _out.add(chunk);
          return;
        }
        _unanswered.add(chunk);
        final to = _toWorker;
        if (to == null) {
          _unsent++;
        } else {
          to.send(chunk);
        }
      },
      onError: _out.addError,
      onDone: () {
        _sourceDone = true;
        if (_failed) {
          unawaited(_close());
        } else {
          _maybeFinish();
        }
      },
      cancelOnError: false,
    );
  }

  void _onWorkerMessage(Object? message) {
    if (_closed) {
      return;
    }
    switch (message) {
      case final SendPort port:
        // The worker is up: hand it what queued while it loaded the model.
        _toWorker = port;
        for (final chunk in _unanswered.skip(_unanswered.length - _unsent)) {
          port.send(chunk);
        }
        _unsent = 0;
        _maybeFinish();
      case final Uint8List cleaned:
        if (_failed) {
          return;
        }
        if (_unanswered.isNotEmpty) {
          _unanswered.removeFirst();
        }
        if (cleaned.isNotEmpty) {
          _out.add(cleaned);
        }
      case final _Finished finished:
        if (_failed) {
          return;
        }
        if (finished.tail.isNotEmpty) {
          _out.add(finished.tail);
        }
        unawaited(_close());
      case final _WorkerError error:
        _fail(error.message);
      case final List<Object?> uncaught:
        // `onError`: [error, stack trace] as strings.
        _fail('${uncaught.firstOrNull}');
      case null:
        // `onExit` before the stream was finished: the worker died.
        _fail('the worker exited');
    }
  }

  void _maybeFinish() {
    final to = _toWorker;
    if (_sourceDone && !_finishSent && to != null) {
      _finishSent = true;
      to.send(const _Finish());
    }
  }

  /// Gives up on the worker: what it never answered goes out as it came.
  void _fail(String reason) {
    if (_failed || _closed) {
      return;
    }
    _failed = true;
    onWarning?.call(
      'speech enhancement stopped ($reason); the audio continues as captured',
    );
    _stopWorker();
    while (_unanswered.isNotEmpty) {
      _out.add(_unanswered.removeFirst());
    }
    _unsent = 0;
    if (_sourceDone) {
      unawaited(_close());
    }
  }

  void _stopWorker() {
    _isolate?.kill(priority: Isolate.immediate);
    _isolate = null;
    _toWorker = null;
    _fromWorker?.close();
    _fromWorker = null;
  }

  Future<void> _close() async {
    if (_closed) {
      return;
    }
    _closed = true;
    _stopWorker();
    await _out.close();
  }

  Future<void> _cancel() async {
    _closed = true;
    _stopWorker();
    await _sourceSub?.cancel();
  }
}

class _WorkerInit {
  const _WorkerInit(this.replyTo, this.spec, this.libPath, this.builder);
  final SendPort replyTo;
  final SpeechEnhancerSpec spec;
  final String? libPath;
  final SpeechEnhancerBuilder builder;
}

class _Finish {
  const _Finish();
}

class _Finished {
  const _Finished(this.tail);
  final Uint8List tail;
}

class _WorkerError {
  const _WorkerError(this.message);
  final String message;
}

void _workerMain(_WorkerInit init) {
  final SpeechEnhancer enhancer;
  try {
    enhancer = init.builder(init.spec, init.libPath);
  } on Object catch (e) {
    init.replyTo.send(_WorkerError('$e'));
    return;
  }
  final commands = ReceivePort();
  commands.listen((Object? message) {
    try {
      switch (message) {
        case final Uint8List chunk:
          init.replyTo.send(enhancer.process(chunk));
        case _Finish():
          init.replyTo.send(_Finished(enhancer.finish()));
          enhancer.dispose();
          commands.close();
      }
    } on Object catch (e) {
      init.replyTo.send(_WorkerError('$e'));
      enhancer.dispose();
      commands.close();
    }
  });
  init.replyTo.send(commands.sendPort);
}
