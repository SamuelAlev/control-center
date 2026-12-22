import 'dart:async';
import 'dart:io';

import 'package:cc_infra/src/network/app_network.dart';
import 'package:cc_infra/src/util/cc_paths.dart';
import 'package:cc_infra/src/util/http_file_download.dart';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:rhttp/rhttp.dart';

/// One downloadable model file of the speech front end.
class SpeechFrontEndModelFile {
  /// Creates a [SpeechFrontEndModelFile].
  const SpeechFrontEndModelFile({
    required this.url,
    required this.fileName,
    required this.bytes,
    required this.sha256,
  });

  /// Where the bare `.onnx` file is published.
  final String url;

  /// File name under the model directory.
  final String fileName;

  /// Exact size in bytes (also the progress fallback).
  final int bytes;

  /// Lowercase hex SHA-256 of the file. A download that does not match is
  /// discarded: the file is executed by the inference runtime.
  final String sha256;
}

/// The two small models that sit in front of the recognizer: the learned
/// speech gate (which stretches of audio hold speech at all) and the speech
/// enhancer (the voice with what is under it turned down).
///
/// Both come from the sherpa-onnx GitHub releases and run on the ONNX Runtime
/// the server already links for the recognizer.
class SpeechFrontEndModelInfo {
  /// Creates a [SpeechFrontEndModelInfo].
  const SpeechFrontEndModelInfo({
    required this.id,
    required this.displayName,
    required this.voiceActivity,
    required this.enhancer,
  });

  /// Stable id used as the storage subdirectory name.
  final String id;

  /// Human-readable label for logs.
  final String displayName;

  /// The Silero voice-activity model.
  final SpeechFrontEndModelFile voiceActivity;

  /// The speech-enhancement (DPDFNet) model.
  final SpeechFrontEndModelFile enhancer;

  /// Total download size in bytes.
  int get totalBytes => voiceActivity.bytes + enhancer.bytes;

  /// Silero VAD + the DPDFNet baseline enhancer.
  ///
  /// The enhancer was picked by measurement (2026-12-20, bundled Parakeet,
  /// synthesized speech over music and over a second talker, one run per
  /// case): of the models the engine can stream it most often turned a second
  /// voice down far enough to keep it out of the transcript, at about 40 ms
  /// of CPU per second of audio. It does nothing about a voice that is the
  /// only one in the room.
  static const sileroDpdfnet = SpeechFrontEndModelInfo(
    id: 'sherpa-onnx-speech-front-end',
    displayName: 'Speech gate and noise suppression (Silero VAD + DPDFNet)',
    voiceActivity: SpeechFrontEndModelFile(
      url:
          'https://github.com/k2-fsa/sherpa-onnx/releases/download/asr-models/silero_vad.onnx',
      fileName: 'silero_vad.onnx',
      bytes: 643854,
      sha256:
          '9e2449e1087496d8d4caba907f23e0bd3f78d91fa552479bb9c23ac09cbb1fd6',
    ),
    enhancer: SpeechFrontEndModelFile(
      url:
          'https://github.com/k2-fsa/sherpa-onnx/releases/download/speech-enhancement-models/dpdfnet_baseline.onnx',
      fileName: 'dpdfnet_baseline.onnx',
      bytes: 8791035,
      sha256:
          'debaf0e8893479fca91b8b4c1eae8db195aa8980ccc9012f5809fde2b738151a',
    ),
  );
}

/// Resolved on-disk locations of the speech front-end models. Each is null
/// while its file is not installed: the two are independent, and a host with
/// only the gate still gates.
class SpeechFrontEndModelPaths {
  /// Creates a [SpeechFrontEndModelPaths].
  const SpeechFrontEndModelPaths({this.voiceActivity, this.enhancer});

  /// Absolute path to the Silero voice-activity model, when installed.
  final String? voiceActivity;

  /// Absolute path to the speech-enhancement model, when installed.
  final String? enhancer;

  /// Whether both models are installed.
  bool get isComplete => voiceActivity != null && enhancer != null;
}

/// Thrown when a speech front-end model install attempt fails.
class SpeechFrontEndModelInstallException implements Exception {
  /// Creates a [SpeechFrontEndModelInstallException].
  SpeechFrontEndModelInstallException(this.message);

  /// Human-readable error.
  final String message;

  @override
  String toString() => 'SpeechFrontEndModelInstallException: $message';
}

/// Owns the lifecycle of the on-disk speech front-end models (download →
/// verify → resolve). Mirrors `DiarizationModelManager` so all model families
/// coexist under `<root>/models/`.
class SpeechFrontEndModelManager {
  /// Creates a [SpeechFrontEndModelManager] rooted at [_paths] (the app/server
  /// on-disk layout that supplies the `models/` directory).
  SpeechFrontEndModelManager({
    required this._paths,
    RhttpClient? httpClient,
    this.model = SpeechFrontEndModelInfo.sileroDpdfnet,
  }) : _httpClient =
           httpClient ??
           createHttpClient(settings: modelDownloadClientSettings);

  final CcPaths _paths;
  final RhttpClient _httpClient;

  /// Model bundle to manage.
  final SpeechFrontEndModelInfo model;

  Future<Directory> _modelDir() async {
    final root = await _paths.modelsRoot();
    final dir = Directory(p.join(root.path, model.id));
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
    }
    return dir;
  }

  /// The paths of whichever models are installed.
  Future<SpeechFrontEndModelPaths> resolve() async {
    final dir = await _modelDir();
    String? installed(SpeechFrontEndModelFile file) {
      final path = p.join(dir.path, file.fileName);
      return File(path).existsSync() ? path : null;
    }

    return SpeechFrontEndModelPaths(
      voiceActivity: installed(model.voiceActivity),
      enhancer: installed(model.enhancer),
    );
  }

  /// Downloads whichever model is missing and verifies it. Safe to call when
  /// already installed — returns the existing paths.
  ///
  /// Progress within `[0, 1]` follows the bytes of the whole bundle.
  Future<SpeechFrontEndModelPaths> install({
    void Function(double progress, String phase)? onProgress,
    CancelToken? cancelToken,
  }) async {
    final existing = await resolve();
    if (existing.isComplete) {
      onProgress?.call(1, 'ready');
      return existing;
    }

    final dir = await _modelDir();
    onProgress?.call(0, 'downloading');
    var doneBytes = 0;
    for (final file in [model.voiceActivity, model.enhancer]) {
      final path = p.join(dir.path, file.fileName);
      if (!File(path).existsSync()) {
        await _fetch(
          file,
          path,
          cancelToken: cancelToken,
          onReceived: (received) => onProgress?.call(
            ((doneBytes + received) / model.totalBytes).clamp(0.0, 1.0),
            'downloading',
          ),
        );
      }
      doneBytes += file.bytes;
    }

    final resolved = await resolve();
    if (!resolved.isComplete) {
      throw SpeechFrontEndModelInstallException(
        'Speech front-end files are missing on disk after install.',
      );
    }
    onProgress?.call(1, 'ready');
    return resolved;
  }

  /// Transfers [file] into a `.part` sibling, verifies it and renames it into
  /// place: existence is what [resolve] checks, so a file must never sit at
  /// its final path half-written or unverified.
  Future<void> _fetch(
    SpeechFrontEndModelFile file,
    String path, {
    required void Function(int received) onReceived,
    CancelToken? cancelToken,
  }) async {
    final part = File('$path.part');
    try {
      await downloadToFile(
        _httpClient,
        file.url,
        part.path,
        cancelToken: cancelToken,
        onReceiveProgress: (received, _) => onReceived(received),
      );
      final digest = (await sha256.bind(part.openRead()).first).toString();
      if (digest != file.sha256) {
        throw SpeechFrontEndModelInstallException(
          '${file.fileName} does not match its pinned checksum '
          '(got $digest, expected ${file.sha256}); the download was discarded.',
        );
      }
      await part.rename(path);
    } catch (_) {
      if (part.existsSync()) {
        await part.delete();
      }
      rethrow;
    }
  }

  /// Removes the installed models.
  Future<void> uninstall() async {
    final dir = await _modelDir();
    if (dir.existsSync()) {
      await dir.delete(recursive: true);
    }
  }
}
