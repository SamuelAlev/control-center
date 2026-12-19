import 'dart:async';

import 'package:cc_domain/features/documents/domain/canvas/canvas_geometry.dart';
import 'package:cc_domain/features/documents/domain/canvas/canvas_node.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_blob_images.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_board.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_uploads.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_io.dart';
import 'package:control_center/features/documents/presentation/editor/document_canvas_upload_transport.dart';
import 'package:control_center/features/documents/presentation/editor/document_markdown_io.dart'
    show DocumentImageUploadFn;
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/widgets/attachments/local_media.dart';
import 'package:control_center/shared/widgets/composer/attachments/composer_drop_target.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';

/// The largest file a board takes: what one upload to the workspace holds.
const int kCanvasMaxFileBytes = kMaxDroppedImageBytes;

/// The videos a board takes, by media type.
const Set<String> _videoTypes = {
  'video/mp4',
  'video/webm',
  'video/quicktime',
  'video/x-m4v',
};

/// What a dropped file is to the board, or null for one it does not take.
CanvasMediaKind? _kindOf(String? mimeType) => mimeType == null
    ? null
    : canvasImageTypes.containsValue(mimeType)
    ? CanvasMediaKind.image
    : _videoTypes.contains(mimeType)
    ? CanvasMediaKind.video
    : mimeType == 'application/pdf'
    ? CanvasMediaKind.pdf
    : null;

/// Puts a video or a PDF on [board], centred on [at]: stores it as a
/// workspace blob through [upload] and adds a file node naming the blob,
/// with the name and type it came with. The board shows it as a card until
/// someone asks to see it. False when the upload was refused.
Future<bool> placeCanvasMedia(
  CanvasBoard board,
  Uint8List bytes, {
  required String name,
  required String mimeType,
  required CanvasMediaKind kind,
  required DocumentImageUploadFn upload,
  required CanvasPoint at,
}) async {
  final ref = await upload(bytes, name, mimeType);
  if (ref == null || !isCanvasBlobRef(ref) || board.readOnly) {
    return false;
  }
  // A video's frame, or a page's worth of a document.
  final size = kind == CanvasMediaKind.video
      ? const CanvasPoint(480, 270)
      : const CanvasPoint(420, 540);
  final node = CanvasFileNode(
    id: board.newId(),
    rect: CanvasRect(at.x - size.x / 2, at.y - size.y / 2, size.x, size.y),
    file: ref,
    name: name,
    mime: mimeType,
  );
  await putCanvasFile(board, node);
  return true;
}

/// Places the pictures, videos and PDFs of [drop] on [board] where they
/// were let go, or in the middle of the view when the drop names no spot.
/// Anything else is left out. [onTooLarge] is told the name of each file
/// over [kCanvasMaxFileBytes], which is left out too.
Future<void> importDroppedCanvasFiles(
  CanvasBoard board,
  ComposerDrop drop, {
  required DocumentImageUploadFn upload,
  void Function(String name)? onTooLarge,
}) async {
  var at = board.view.toBoard(drop.position ?? board.size.center(Offset.zero));
  // Every file is read and handed over, in the order it was dropped, before
  // the first is stored: a drop of several is listed whole while it
  // uploads, and lands in that order.
  final placing = <Future<bool>>[];
  for (final attachment in drop.attachments) {
    final mimeType = attachment.mimeType;
    final kind = _kindOf(mimeType);
    if (mimeType == null || kind == null) {
      continue;
    }
    final path = attachment.path;
    final known =
        attachment.sizeBytes ??
        attachment.bytes?.length ??
        (path == null ? null : await localFileSize(path));
    if (known != null && known > kCanvasMaxFileBytes) {
      onTooLarge?.call(attachment.label);
      continue;
    }
    final read =
        attachment.bytes ??
        (path == null
            ? null
            : await readLocalBytes(path, maxBytes: kCanvasMaxFileBytes));
    if (read == null || read.isEmpty) {
      continue;
    }
    final bytes = read is Uint8List ? read : Uint8List.fromList(read);
    final handedOver = Completer<void>();
    void handOver() {
      if (!handedOver.isCompleted) {
        handedOver.complete();
      }
    }

    placing.add(
      kind == CanvasMediaKind.image
          ? placeCanvasImage(
              board,
              bytes,
              name: 'dropped.${mimeType.split('/').last}',
              mimeType: mimeType,
              upload: upload,
              at: at,
              onHandedOver: handOver,
            )
          : placeCanvasMedia(
              board,
              bytes,
              name: attachment.label,
              mimeType: mimeType,
              kind: kind,
              upload: upload,
              at: at,
            ),
    );
    if (kind == CanvasMediaKind.image) {
      // A picture that ends without having been handed over (it failed on
      // the way) does not hold up the files after it.
      unawaited(
        placing.last.then((_) => handOver(), onError: (_) => handOver()),
      );
      await handedOver.future;
    }
    // Several files dropped together fan out instead of hiding each other.
    at = CanvasPoint(at.x + 24, at.y + 24);
  }
  await Future.wait(placing);
}

/// Takes pictures, videos and PDFs dragged onto the board from the OS, and
/// owns the list of files on their way to the workspace.
///
/// Wraps the board's own box and nothing else, so a drop's position is
/// already in the board's screen coordinates.
class CanvasFileDropTarget extends StatefulWidget {
  /// Creates a [CanvasFileDropTarget].
  const CanvasFileDropTarget({
    super.key,
    required this.board,
    required this.upload,
    required this.transport,
    required this.builder,
  });

  /// The board the files land on.
  final CanvasBoard board;

  /// Stores a file as a workspace blob. Null for a reader, whose board
  /// takes no drops.
  final DocumentImageUploadFn? upload;

  /// How a file is sent so that it can be listed, held and tried again.
  /// Without it files go through [upload], unseen until they are stored.
  final CanvasUploadTransport? transport;

  /// Builds the board. `uploads` is the list of files on their way, when
  /// there is one; `importImages` picks pictures and places them.
  final Widget Function(
    BuildContext context,
    CanvasUploads? uploads,
    VoidCallback importImages,
  )
  builder;

  @override
  State<CanvasFileDropTarget> createState() => _CanvasFileDropTargetState();
}

class _CanvasFileDropTargetState extends State<CanvasFileDropTarget> {
  late final CanvasUploads? _uploads = switch (widget.transport) {
    final transport? => CanvasUploads(transport),
    null => null,
  };

  @override
  void dispose() {
    _uploads?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final uploads = _uploads;
    final upload = widget.upload == null
        ? null
        : (uploads?.send ?? widget.upload);
    final board = widget.board;
    final l10n = AppLocalizations.of(context);
    return ComposerDropTarget(
      enabled: upload != null,
      onDrop: (drop) {
        if (upload == null) {
          return Future<void>.value();
        }
        // Taken now: the drop is read and uploaded after this frame.
        final toasts = CcToastScope.maybeOf(context);
        return importDroppedCanvasFiles(
          board,
          drop,
          upload: upload,
          onTooLarge: (name) => toasts?.show(
            l10n.documentCanvasFileTooLarge(
              name,
              kCanvasMaxFileBytes ~/ (1024 * 1024),
            ),
            variant: CcToastVariant.danger,
          ),
        );
      },
      child: widget.builder(
        context,
        upload == null ? null : uploads,
        upload == null
            ? () {}
            : () => unawaited(
                importCanvasImages(
                  board,
                  typeLabel: l10n.documentImagesFileType,
                  upload: upload,
                ),
              ),
      ),
    );
  }
}
