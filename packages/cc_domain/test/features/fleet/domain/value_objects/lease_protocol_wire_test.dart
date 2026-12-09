import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_domain/features/dispatch/domain/entities/agent_process_event.dart';
import 'package:cc_domain/features/fleet/domain/value_objects/lease_protocol.dart';
import 'package:cc_domain/features/fleet/domain/value_objects/worker_capabilities.dart';
import 'package:test/test.dart';

/// What a remote worker sends is parsed on the server: a wrong shape takes
/// each parser's documented path (a default, a skipped entry, or a
/// [FormatException]), never a TypeError out of the op.
void main() {
  group('WorkerEventFrame.fromJson', () {
    test('a frame without an event map is a FormatException', () {
      expect(
        () => WorkerEventFrame.fromJson({'jobId': 'j', 'seq': 1}),
        throwsFormatException,
      );
      expect(
        () => WorkerEventFrame.fromJson({
          'jobId': 'j',
          'seq': 1,
          'event': 'text',
        }),
        throwsFormatException,
      );
    });

    test('wrong-typed ids default and a bad images list is skipped', () {
      final frame = WorkerEventFrame.fromJson({
        'jobId': 3,
        'seq': '4',
        'event': {
          'kind': 'toolResult',
          'toolCallId': 'c1',
          'outputs': 'ok',
          'images': 'not-a-list',
        },
      });
      expect(frame.jobId, '');
      expect(frame.seq, 0);
      final event = frame.event as ToolResultEvent;
      expect(event.toolCallId, 'c1');
      expect(event.images, isEmpty);
    });

    test('a malformed image entry is dropped, a good one kept', () {
      final frame = WorkerEventFrame.fromJson({
        'jobId': 'j',
        'seq': 1,
        'event': {
          'kind': 'toolResult',
          'toolCallId': 'c1',
          'outputs': 'ok',
          'images': [
            {'ref': 1},
            {'ref': 'blob:sha256:ab', 'bytes': '9', 'mediaType': 3},
          ],
        },
      });
      final event = frame.event as ToolResultEvent;
      expect(event.images, const [ToolImageRef(ref: 'blob:sha256:ab')]);
    });
  });

  group('ToolImageRef.fromJson', () {
    test('returns null for a non-string ref', () {
      expect(ToolImageRef.fromJson({'ref': 7}), isNull);
    });

    test('wrong-typed optional fields read as absent', () {
      expect(
        ToolImageRef.fromJson({
          'ref': 'blob:sha256:ab',
          'mediaType': false,
          'bytes': '10',
          'width': <Object?>[],
          'height': 4,
        }),
        const ToolImageRef(ref: 'blob:sha256:ab', height: 4),
      );
    });
  });

  test('JobCompletionReport.fromJson defaults wrong-typed fields', () {
    final report = JobCompletionReport.fromJson({
      'jobId': 'j',
      'success': 'yes',
      'resultJson': 1,
      'error': <Object?>[],
      'costMicros': '5',
      'eventsLost': 2,
      'lastSeq': null,
    });
    expect(report.jobId, 'j');
    expect(report.success, isFalse);
    expect(report.resultJson, isNull);
    expect(report.error, isNull);
    expect(report.costMicros, 0);
    expect(report.eventsLost, 2);
    expect(report.lastSeq, 0);
  });

  test('WorkerRegistration.fromJson defaults wrong-typed fields', () {
    final registration = WorkerRegistration.fromJson({
      'name': 1,
      'capsJson': <String, Object?>{},
      'protocolVersion': '1',
      'platform': true,
    });
    expect(registration.name, 'worker');
    expect(registration.capsJson, '{}');
    expect(registration.protocolVersion, 0);
    expect(registration.platform, 'unknown');
  });

  group('WorkerCapabilities', () {
    test('fromJson defaults wrong-typed fields and skips bad set entries', () {
      final caps = WorkerCapabilities.fromJson({
        'os': 1,
        'arch': 'arm64',
        'cores': '4',
        'ramMb': 2048,
        'hasFlutter': 'true',
        'sandboxBackends': [1, 'docker'],
        'extra': 'gpu',
      });
      expect(caps.os, 'unknown');
      expect(caps.arch, 'arm64');
      expect(caps.cores, 1);
      expect(caps.ramMb, 2048);
      expect(caps.hasFlutter, isFalse);
      expect(caps.sandboxBackends, {'docker'});
      expect(caps.extra, isEmpty);
    });

    test('fromJsonString refuses a non-object with a FormatException', () {
      expect(
        () => WorkerCapabilities.fromJsonString('[1]'),
        throwsFormatException,
      );
    });
  });
}
