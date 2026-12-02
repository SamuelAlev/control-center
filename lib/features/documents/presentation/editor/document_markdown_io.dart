import 'dart:async';

import 'package:control_center/core/infrastructure/clipboard/host_clipboard.dart';
import 'package:control_center/features/documents/presentation/editor/document_text_controller.dart';
import 'package:control_center/shared/widgets/attachments/local_media.dart';
import 'package:control_center/shared/widgets/composer/attachments/composer_drop_target.dart';
import 'package:file_selector/file_selector.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';

/// Callback uploading raw bytes to the workspace blob store and returning the
/// canonical `blob:sha256:...` ref, or null on failure.
typedef DocumentImageUploadFn =
    Future<String?> Function(Uint8List bytes, String filename, String mimeType);

/// A file name stem for a document titled [title]: letters and digits of any
/// script, with everything a file system or a save dialog could trip on (path
/// separators, colons, control characters) turned into a dash.
String documentFileSlug(String title, {required String fallback}) {
  final clean = title
      .trim()
      .toLowerCase()
      .replaceAll(RegExp(r'[^\p{L}\p{N}_-]+', unicode: true), '-')
      .replaceAll(RegExp(r'^-+|-+$'), '');
  return clean.isEmpty ? fallback : clean;
}

/// Picks an image file from disk/browser and uploads + inserts its Markdown ref.
Future<void> pickAndUploadDocumentImage(
  TextEditingController controller,
  DocumentImageUploadFn uploader, {
  required String typeLabel,
}) async {
  final file = await openFile(
    acceptedTypeGroups: [
      XTypeGroup(
        label: typeLabel,
        extensions: const ['png', 'jpg', 'jpeg', 'gif', 'webp', 'svg'],
      ),
    ],
  );
  if (file == null) {
    return;
  }
  final bytes = await file.readAsBytes();
  final name = file.name.isEmpty ? 'image.png' : file.name;
  final ext = name.split('.').last.toLowerCase();
  final mime = ext == 'png'
      ? 'image/png'
      : (ext == 'webp'
            ? 'image/webp'
            : (ext == 'gif' ? 'image/gif' : 'image/jpeg'));
  await uploadAndInsertDocumentImage(controller, uploader, bytes, name, mime);
}

/// Uploads [bytes] via [uploader] and inserts `![name](blobRef)` at caret.
Future<void> uploadAndInsertDocumentImage(
  TextEditingController controller,
  DocumentImageUploadFn uploader,
  Uint8List bytes,
  String name,
  String mimeType,
) async {
  if (bytes.isEmpty) {
    return;
  }
  final blobRef = await uploader(bytes, name, mimeType);
  if (blobRef != null) {
    insertMarkdownImageRef(controller, alt: name, url: blobRef);
  }
}

/// Processes drag-dropped images and text snippets into the Markdown editor.
Future<void> handleDocumentMarkdownDrop(
  ComposerDrop drop,
  TextEditingController controller,
  DocumentImageUploadFn? uploader,
) async {
  if (uploader != null) {
    for (final att in drop.attachments) {
      final rawBytes =
          att.bytes ??
          (att.path != null
              ? await readLocalBytes(att.path!, maxBytes: kMaxDroppedImageBytes)
              : null);
      if (rawBytes != null && att.isImage) {
        await uploadAndInsertDocumentImage(
          controller,
          uploader,
          Uint8List.fromList(rawBytes),
          att.label,
          att.mimeType ?? 'image/png',
        );
      }
    }
  }
  if (drop.text != null && drop.text!.isNotEmpty) {
    insertMarkdownSnippet(controller, drop.text!);
  }
}

/// Reads an image from the host clipboard on desktop paste (Cmd/Ctrl+V).
Future<void> tryPasteClipboardDocumentImage(
  TextEditingController controller,
  DocumentImageUploadFn uploader,
) async {
  final snap = await readHostClipboard();
  final bytes = snap.imageBytes;
  if (bytes != null && bytes.isNotEmpty) {
    await uploadAndInsertDocumentImage(
      controller,
      uploader,
      bytes,
      'pasted-image.png',
      snap.imageMediaType ?? 'image/png',
    );
  }
}

/// Handles formatting shortcuts (`Cmd/Ctrl+B/I/K`), clipboard image paste, and
/// `/` slash-menu keyboard navigation inside the Markdown editor.
KeyEventResult handleDocumentMarkdownKey({
  required KeyEvent event,
  required bool canEdit,
  required TextEditingController controller,
  required DocumentSlashQuery? slashQuery,
  required List<DocumentBlockItem> slashItems,
  required int slashIndex,
  required ValueChanged<int> onSlashIndexChanged,
  required VoidCallback onSlashClose,
  required DocumentImageUploadFn? uploader,
}) {
  if (!canEdit || event is! KeyDownEvent) {
    return KeyEventResult.ignored;
  }
  if (slashQuery != null && slashItems.isNotEmpty) {
    if (event.logicalKey == LogicalKeyboardKey.arrowDown) {
      onSlashIndexChanged((slashIndex + 1) % slashItems.length);
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.arrowUp) {
      onSlashIndexChanged(
        (slashIndex - 1 + slashItems.length) % slashItems.length,
      );
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.enter) {
      insertDocumentSlashBlock(
        controller,
        slashQuery,
        slashItems[slashIndex],
      );
      onSlashClose();
      return KeyEventResult.handled;
    }
    if (event.logicalKey == LogicalKeyboardKey.escape) {
      onSlashClose();
      return KeyEventResult.handled;
    }
  }
  final primary =
      HardwareKeyboard.instance.isMetaPressed ||
      HardwareKeyboard.instance.isControlPressed;
  if (primary && event.logicalKey == LogicalKeyboardKey.keyB) {
    applyDocumentFormat(controller, 'bold');
    return KeyEventResult.handled;
  }
  if (primary && event.logicalKey == LogicalKeyboardKey.keyI) {
    applyDocumentFormat(controller, 'italic');
    return KeyEventResult.handled;
  }
  if (primary && event.logicalKey == LogicalKeyboardKey.keyK) {
    applyDocumentFormat(controller, 'link');
    return KeyEventResult.handled;
  }
  if (primary &&
      event.logicalKey == LogicalKeyboardKey.keyV &&
      !kIsWeb &&
      uploader != null) {
    unawaited(tryPasteClipboardDocumentImage(controller, uploader));
  }
  return KeyEventResult.ignored;
}
