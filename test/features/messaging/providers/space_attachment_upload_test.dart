import 'dart:async';
import 'dart:typed_data';

import 'package:control_center/features/messaging/providers/space_attachment_upload_provider.dart';
import 'package:control_center/shared/widgets/composer/attachment_upload_controller.dart';
import 'package:control_center/shared/widgets/composer/composer_models.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;

const _blobA =
    'blob:sha256:aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa';
const _blobB =
    'blob:sha256:bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb';

ComposerAttachment _attachment({int? size, List<int>? bytes}) =>
    ComposerAttachment(
      id: 'picker:1',
      kind: 'file',
      label: 'report #1.txt',
      bytes: bytes,
      sizeBytes: size,
      mimeType: 'text/plain',
    );

Future<void> _turn() => Future<void>.delayed(Duration.zero);

void main() {
  group('a file sent in pieces', () {
    const piece = SpaceAttachmentUploadService.pieceBytes;
    final bytes = Uint8List.fromList(
      List.generate(piece * 2 + 500, (i) => i % 251),
    );
    String receiptOf(int size) =>
        '{"file_id":"file-1","ref":"$_blobA","bytes":$size,'
        '"media_type":"video/mp4"}';
    final receipt = receiptOf(bytes.length);
    late List<String> discarded;
    setUp(() => discarded = []);

    SpaceAttachmentUploadService service(
      Future<http.Response> Function(Uri uri, List<int> body) answer,
    ) => SpaceAttachmentUploadService(
      workspaceId: 'ws-1',
      uploadUrl: 'https://host.test/blob?w=ws-1&d=dev&s=sig',
      discardFile: (_, fileId) async => discarded.add(fileId),
      post: (uri, {headers, body}) {
        expect(headers!['x-cc-file-name'], 'talk%201.mp4');
        return answer(uri, body! as List<int>);
      },
    );

    test('goes piece by piece, telling how much the server holds, and '
        'ends with the receipt', () async {
      final sent = <(String, int)>[];
      final confirmed = <int>[];
      final got =
          await service((uri, body) async {
            final q = uri.queryParameters;
            expect(q['w'], 'ws-1');
            expect(q['s'], 'sig');
            expect(q['u'], 'upload-1');
            expect(q['n'], '${bytes.length}');
            final offset = int.parse(q['o']!);
            expect(body, bytes.sublist(offset, offset + body.length));
            sent.add((q['o']!, body.length));
            final end = offset + body.length;
            return end == bytes.length
                ? http.Response(receipt, 200)
                : http.Response('{"offset":$end}', 202);
          }).uploadInPieces(
            bytes,
            uploadId: 'upload-1',
            name: 'talk 1.mp4',
            mediaType: 'video/mp4',
            from: 0,
            onConfirmed: confirmed.add,
            hold: () => false,
          );
      expect(got!.blobRef, _blobA);
      expect(sent, [('0', piece), ('$piece', piece), ('${piece * 2}', 500)]);
      expect(confirmed, [piece, piece * 2, bytes.length]);
    });

    test('stops between two pieces when held, and goes on from where the '
        'server says it stands', () async {
      var held = false;
      final offsets = <int>[];
      Future<http.Response> answer(Uri uri, List<int> body) async {
        final offset = int.parse(uri.queryParameters['o']!);
        offsets.add(offset);
        if (offset == piece * 2) {
          return http.Response(receipt, 200);
        }
        // Asked to go on from the start, the server corrects: it holds one
        // piece already.
        if (offset == 0 && offsets.length > 1) {
          return http.Response('{"offset":$piece}', 409);
        }
        held = offsets.length == 1;
        return http.Response('{"offset":${offset + body.length}}', 202);
      }

      final svc = service(answer);
      Future<Object?> go(int from) => svc.uploadInPieces(
        bytes,
        uploadId: 'upload-1',
        name: 'talk 1.mp4',
        mediaType: 'video/mp4',
        from: from,
        onConfirmed: (_) {},
        hold: () => held,
      );
      expect(await go(0), isNull);
      expect(offsets, [0]);
      held = false;
      expect(await go(0), isNotNull);
      expect(offsets, [0, 0, piece, piece * 2]);
    });

    test('fails on an answer that is no progress', () async {
      for (final answer in [
        http.Response('', 500),
        http.Response('{"offset":7}', 202),
        http.Response('{"offset":-1}', 409),
        http.Response('nonsense', 202),
        http.Response('{"offset":0}', 409),
      ]) {
        await expectLater(
          service((_, _) async => answer).uploadInPieces(
            bytes,
            uploadId: 'upload-1',
            name: 'talk 1.mp4',
            mediaType: 'video/mp4',
            from: 0,
            onConfirmed: (_) {},
            hold: () => false,
          ),
          throwsA(isA<AttachmentUploadException>()),
          reason: '${answer.statusCode} ${answer.body}',
        );
      }
    });

    test(
      'a receipt before the last piece is a server that took the piece '
      'for a whole file: nothing is placed and that file is discarded',
      () async {
        var posts = 0;
        await expectLater(
          service((_, body) async {
            posts++;
            return http.Response(receiptOf(body.length), 200);
          }).uploadInPieces(
            bytes,
            uploadId: 'upload-1',
            name: 'talk 1.mp4',
            mediaType: 'video/mp4',
            from: 0,
            onConfirmed: (_) => fail('nothing was confirmed'),
            hold: () => false,
          ),
          throwsA(isA<AttachmentUploadException>()),
        );
        expect(posts, 1);
        expect(discarded, ['file-1']);

        // The last piece answered with a receipt for less than the file.
        discarded.clear();
        await expectLater(
          service((uri, body) async {
            final end = int.parse(uri.queryParameters['o']!) + body.length;
            return end == bytes.length
                ? http.Response(receiptOf(body.length), 200)
                : http.Response('{"offset":$end}', 202);
          }).uploadInPieces(
            bytes,
            uploadId: 'upload-1',
            name: 'talk 1.mp4',
            mediaType: 'video/mp4',
            from: 0,
            onConfirmed: (_) {},
            hold: () => false,
          ),
          throwsA(isA<AttachmentUploadException>()),
        );
        expect(discarded, ['file-1']);
      },
    );

    test(
      'letting go tells the server, and a lost connection is no error',
      () async {
        Uri? asked;
        await service((uri, _) async {
          asked = uri;
          throw http.ClientException('gone');
        }).abandonPieces('upload-1', name: 'talk 1.mp4');
        expect(asked!.queryParameters['u'], 'upload-1');
        expect(asked!.queryParameters['x'], '1');
      },
    );
  });

  test('over-limit attachment fails before network I/O', () async {
    var calls = 0;
    final service = SpaceAttachmentUploadService(
      workspaceId: 'ws-1',
      uploadUrl: 'https://host.test/blob',
      discardFile: (_, _) async {},
      post: (uri, {headers, body}) async {
        calls++;
        return http.Response('{}', 200);
      },
    );
    await expectLater(
      service.upload(
        _attachment(size: SpaceAttachmentUploadService.maxBytes + 1),
      ),
      throwsA(
        isA<AttachmentUploadException>().having(
          (e) => e.reason,
          'reason',
          AttachmentUploadError.tooLarge,
        ),
      ),
    );
    expect(calls, 0);
  });

  test('missing catalog identity never reports ready', () async {
    final service = SpaceAttachmentUploadService(
      workspaceId: 'ws-1',
      uploadUrl: 'https://host.test/blob',
      discardFile: (_, _) async {},
      post: (uri, {headers, body}) async => http.Response(
        '{"ref":"$_blobA","bytes":3,"media_type":"text/plain"}',
        200,
      ),
    );
    await expectLater(
      service.upload(_attachment(bytes: [1, 2, 3])),
      throwsA(
        isA<AttachmentUploadException>().having(
          (e) => e.reason,
          'reason',
          AttachmentUploadError.transfer,
        ),
      ),
    );
  });

  test(
    'late completion after remove discards without reviving the draft',
    () async {
      final pending = Completer<UploadedAttachment>();
      final discarded = <String>[];
      final config = AttachmentUploadConfiguration(
        upload: (_) => pending.future,
        discard: (id) async {
          discarded.add(id);
        },
      );
      final container = ProviderContainer();
      final subscription = container.listen(
        attachmentUploadControllerProvider(config),
        (_, _) {},
      );
      addTearDown(() {
        subscription.close();
        container.dispose();
      });
      final controller = container.read(
        attachmentUploadControllerProvider(config).notifier,
      );
      controller.add(_attachment(bytes: [1]));
      expect(
        container
            .read(attachmentUploadControllerProvider(config))['picker:1']
            ?.uploadState,
        AttachmentUploadState.uploading,
      );
      controller.remove('picker:1');
      pending.complete(
        const UploadedAttachment(
          fileId: 'file-1',
          blobRef: _blobA,
          bytes: 1,
          mediaType: 'text/plain',
        ),
      );
      await _turn();
      expect(
        container.read(attachmentUploadControllerProvider(config)),
        isEmpty,
      );
      expect(discarded, ['file-1']);
    },
  );

  test(
    'failed upload retries, but release never discards successful file',
    () async {
      var attempts = 0;
      final discarded = <String>[];
      final config = AttachmentUploadConfiguration(
        upload: (_) async {
          attempts++;
          if (attempts == 1) {
            throw const AttachmentUploadException(
              AttachmentUploadError.transfer,
            );
          }
          return const UploadedAttachment(
            fileId: 'file-2',
            blobRef: _blobB,
            bytes: 1,
            mediaType: 'text/plain',
          );
        },
        discard: (id) async {
          discarded.add(id);
        },
      );
      final container = ProviderContainer();
      final subscription = container.listen(
        attachmentUploadControllerProvider(config),
        (_, _) {},
      );
      addTearDown(() {
        subscription.close();
        container.dispose();
      });
      final controller = container.read(
        attachmentUploadControllerProvider(config).notifier,
      );
      controller.add(_attachment(bytes: [1]));
      await _turn();
      expect(
        container
            .read(attachmentUploadControllerProvider(config))['picker:1']
            ?.uploadState,
        AttachmentUploadState.failed,
      );
      controller.retry('picker:1');
      await _turn();
      expect(
        container
            .read(attachmentUploadControllerProvider(config))['picker:1']
            ?.fileId,
        'file-2',
      );
      expect(
        container
            .read(attachmentUploadControllerProvider(config))['picker:1']
            ?.uploadState,
        AttachmentUploadState.ready,
      );
      controller.release('picker:1');
      expect(attempts, 2);
      expect(discarded, isEmpty);
    },
  );
}
