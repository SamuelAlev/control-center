import 'dart:typed_data';

import 'package:cc_domain/features/meetings/domain/services/speech_activity_detector.dart';
import 'package:cc_domain/features/meetings/domain/services/speech_enhancer.dart';
import 'package:cc_infra/src/log/cc_infra_log.dart';
import 'package:cc_infra/src/speech/speech_front_end_model_manager.dart';
import 'package:cc_natives/cc_natives.dart';

/// What stands between captured audio and the recognizer: the gate that
/// decides which stretches hold speech, and the cleaning of a microphone.
///
/// The recognizer writes down whatever it is handed. Music and a television
/// under a voice reach it as words unless something earlier says "this is not
/// the speaker", and both halves here do that: the learned gate keeps
/// non-speech out of the windows altogether, and the enhancer turns down
/// what plays under the voice inside them.
abstract interface class SpeechFrontEnd {
  /// The gate for one audio stream: [energy] alone, or [energy] and the
  /// learned detector together where its model is installed. Both have to
  /// agree, so the learned detector only ever removes audio a loudness gate
  /// would have let through.
  SpeechActivityDetector gate(SpeechActivityDetector energy);

  /// A microphone stream ready for the recognizer: cleaned when
  /// [noiseSuppression] is asked for and the enhancer is available, and
  /// [pcm] itself otherwise.
  Stream<Uint8List> microphone(
    Stream<Uint8List> pcm, {
    required bool noiseSuppression,
  });
}

/// The front end of a host with no learned models: the loudness gate and the
/// audio as captured.
class EnergyOnlySpeechFrontEnd implements SpeechFrontEnd {
  /// Creates an [EnergyOnlySpeechFrontEnd].
  const EnergyOnlySpeechFrontEnd();

  @override
  SpeechActivityDetector gate(SpeechActivityDetector energy) => energy;

  @override
  Stream<Uint8List> microphone(
    Stream<Uint8List> pcm, {
    required bool noiseSuppression,
  }) => pcm;
}

/// The front end built on the downloaded models (see
/// [SpeechFrontEndModelManager]): Silero for the gate, DPDFNet for the
/// microphone.
///
/// The models arrive in the background after the first boot, so every stream
/// asks again: one that starts before they are on disk gets the loudness gate
/// and its audio as captured, and the next one gets the models.
class ModelSpeechFrontEnd implements SpeechFrontEnd {
  /// Creates a [ModelSpeechFrontEnd] over [_models]. [_libPath] is the
  /// `cc_inference` library, handed on to the enhancer's worker isolate.
  ModelSpeechFrontEnd({required this._models, this._libPath}) {
    _enhancement = IsolateSpeechEnhancement(
      resolveModel: () => switch (_paths.enhancer) {
        final path? => SpeechEnhancerSpec(
          modelPath: path,
          kind: SpeechEnhancerModelKind.dpdfnet,
        ),
        null => null,
      },
      libPath: _libPath,
      onWarning: CcInfraLog.warning,
    );
  }

  final SpeechFrontEndModelManager _models;
  final String? _libPath;
  late final SpeechEnhancementPort _enhancement;

  SpeechFrontEndModelPaths _paths = const SpeechFrontEndModelPaths();
  bool _gateFailureLogged = false;

  /// Looks for the models on disk and downloads whichever is missing. Never
  /// throws: a host that cannot fetch them keeps the loudness gate, and the
  /// next boot tries again.
  Future<void> ensureInstalled() async {
    try {
      _paths = await _models.resolve();
      if (!_paths.isComplete) {
        _paths = await _models.install();
        CcInfraLog.info(
          'speech front end: ${_models.model.displayName} installed',
        );
      }
    } on Object catch (e) {
      CcInfraLog.warning(
        'speech front end: models unavailable ($e); recordings use the '
        'loudness gate and unprocessed microphone audio until they install',
      );
    }
  }

  @override
  SpeechActivityDetector gate(SpeechActivityDetector energy) {
    final path = _paths.voiceActivity;
    if (path == null) {
      return energy;
    }
    try {
      return AndSpeechActivityDetector([
        SileroVadDetector.create(modelPath: path, libPath: _libPath),
        energy,
      ]);
    } on Object catch (e) {
      if (!_gateFailureLogged) {
        _gateFailureLogged = true;
        CcInfraLog.warning(
          'speech front end: the speech gate model did not load ($e); '
          'falling back to the loudness gate',
        );
      }
      return energy;
    }
  }

  @override
  Stream<Uint8List> microphone(
    Stream<Uint8List> pcm, {
    required bool noiseSuppression,
  }) => noiseSuppression ? _enhancement.enhance(pcm) : pcm;
}
