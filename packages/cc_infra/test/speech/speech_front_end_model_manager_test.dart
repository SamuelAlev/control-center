import 'dart:io';
import 'dart:typed_data';

import 'package:cc_domain/features/meetings/domain/services/speech_activity_detector.dart';
import 'package:cc_infra/src/speech/speech_front_end.dart';
import 'package:cc_infra/src/speech/speech_front_end_model_manager.dart';
import 'package:cc_infra/src/util/cc_paths.dart';
import 'package:cc_infra/testing/http_client.dart';
import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;
import 'package:rhttp/rhttp.dart';
import 'package:test/test.dart';

final _gate = Uint8List.fromList(List.generate(64, (i) => i));
final _enhancer = Uint8List.fromList(List.generate(200, (i) => 255 - i));

SpeechFrontEndModelInfo _model({List<int>? gate, List<int>? enhancer}) =>
    SpeechFrontEndModelInfo(
      id: 'front-end-test',
      displayName: 'test models',
      voiceActivity: SpeechFrontEndModelFile(
        url: 'https://models.test/gate.onnx',
        fileName: 'gate.onnx',
        bytes: _gate.length,
        sha256: sha256.convert(gate ?? _gate).toString(),
      ),
      enhancer: SpeechFrontEndModelFile(
        url: 'https://models.test/enhancer.onnx',
        fileName: 'enhancer.onnx',
        bytes: _enhancer.length,
        sha256: sha256.convert(enhancer ?? _enhancer).toString(),
      ),
    );

/// Serves the two model files and counts the requests for each.
TestHttpClient _client(Map<String, int> requests) => TestHttpClient(
  handler: (request) {
    final name = request.url.split('/').last;
    requests[name] = (requests[name] ?? 0) + 1;
    final body = name == 'gate.onnx' ? _gate : _enhancer;
    return HttpStreamResponse(
      remoteIp: null,
      request: request,
      version: HttpVersion.http1_1,
      statusCode: 200,
      headers: [('content-length', '${body.length}')],
      body: Stream.value(body),
    );
  },
);

void main() {
  late Directory tmp;
  late Map<String, int> requests;

  setUp(() {
    tmp = Directory.systemTemp.createTempSync('cc_speech_front_end');
    requests = {};
  });

  tearDown(() => tmp.deleteSync(recursive: true));

  SpeechFrontEndModelManager manager(SpeechFrontEndModelInfo model) =>
      SpeechFrontEndModelManager(
        paths: CcPaths(tmp.path),
        httpClient: _client(requests),
        model: model,
      );

  String installed(String name) =>
      p.join(tmp.path, 'models', 'front-end-test', name);

  test('nothing is resolved before an install', () async {
    final paths = await manager(_model()).resolve();
    expect(paths.voiceActivity, isNull);
    expect(paths.enhancer, isNull);
    expect(paths.isComplete, isFalse);
  });

  test('install downloads both files and reports progress to 1', () async {
    final progress = <double>[];
    final paths = await manager(
      _model(),
    ).install(onProgress: (value, _) => progress.add(value));

    expect(File(paths.voiceActivity!).readAsBytesSync(), _gate);
    expect(File(paths.enhancer!).readAsBytesSync(), _enhancer);
    expect(progress.last, 1);
    for (var i = 1; i < progress.length; i++) {
      expect(progress[i], greaterThanOrEqualTo(progress[i - 1]));
    }
    expect(File('${installed('gate.onnx')}.part').existsSync(), isFalse);
  });

  test('a second install downloads nothing', () async {
    await manager(_model()).install();
    requests.clear();
    final paths = await manager(_model()).install();
    expect(paths.isComplete, isTrue);
    expect(requests, isEmpty);
  });

  test('only the missing file is fetched', () async {
    await manager(_model()).install();
    File(installed('enhancer.onnx')).deleteSync();
    requests.clear();

    final paths = await manager(_model()).install();
    expect(paths.isComplete, isTrue);
    expect(requests, {'enhancer.onnx': 1});
  });

  test('a download that does not match its checksum is discarded, and the '
      'file that did match stays', () async {
    final tampered = manager(_model(enhancer: [1, 2, 3]));
    await expectLater(
      tampered.install(),
      throwsA(
        isA<SpeechFrontEndModelInstallException>().having(
          (e) => e.message,
          'message',
          contains('enhancer.onnx'),
        ),
      ),
    );

    expect(File(installed('enhancer.onnx')).existsSync(), isFalse);
    expect(File('${installed('enhancer.onnx')}.part').existsSync(), isFalse);
    final paths = await tampered.resolve();
    expect(paths.voiceActivity, isNotNull);
    expect(paths.enhancer, isNull);
  });

  test('uninstall removes the files', () async {
    final models = manager(_model());
    await models.install();
    await models.uninstall();
    expect((await models.resolve()).isComplete, isFalse);
  });

  group('ModelSpeechFrontEnd', () {
    test('with no model on disk it is the loudness gate and the audio as '
        'captured', () async {
      final frontEnd = ModelSpeechFrontEnd(models: manager(_model()));
      const energy = RmsSpeechActivityDetector();
      expect(frontEnd.gate(energy), same(energy));

      final pcm = Stream.value(Uint8List(4));
      expect(frontEnd.microphone(pcm, noiseSuppression: true), same(pcm));
      expect(frontEnd.microphone(pcm, noiseSuppression: false), same(pcm));
    });

    test('ensureInstalled swallows a failed download', () async {
      final frontEnd = ModelSpeechFrontEnd(models: manager(_model(gate: [9])));
      await frontEnd.ensureInstalled();
      const energy = RmsSpeechActivityDetector();
      expect(frontEnd.gate(energy), same(energy));
    });

    test('a gate model that does not load falls back to the loudness '
        'gate', () async {
      // The files here are not ONNX models (or the native is absent): either
      // way creating the detector fails, and the stream must still get a gate.
      final frontEnd = ModelSpeechFrontEnd(models: manager(_model()));
      await frontEnd.ensureInstalled();
      const energy = RmsSpeechActivityDetector();
      expect(frontEnd.gate(energy), same(energy));
    });
  });

  test('EnergyOnlySpeechFrontEnd changes nothing', () {
    const frontEnd = EnergyOnlySpeechFrontEnd();
    const energy = RmsSpeechActivityDetector();
    final pcm = Stream.value(Uint8List(4));
    expect(frontEnd.gate(energy), same(energy));
    expect(frontEnd.microphone(pcm, noiseSuppression: true), same(pcm));
  });
}
