import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_chrome.dart';
import 'package:control_center/features/documents/presentation/editor/canvas/canvas_uploads.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/utils/human_bytes.dart';
import 'package:flutter/widgets.dart';

/// The files on their way to the workspace, each with how far it is and the
/// means to hold it, take it up again, try it again or give it up.
///
/// Nothing is shown while nothing is worth showing: a file stored at once
/// never appears here.
class CanvasUploadList extends StatelessWidget {
  /// Creates a [CanvasUploadList] of [uploads].
  const CanvasUploadList({super.key, required this.uploads});

  /// The board's uploads.
  final CanvasUploads uploads;

  /// The list's width.
  static const width = 300.0;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: uploads,
    builder: (context, _) {
      final listed = uploads.listed;
      if (listed.isEmpty) {
        return const SizedBox.shrink();
      }
      final t = context.ds;
      final l10n = AppLocalizations.of(context);
      final unfinished = uploads.unfinished;
      return SizedBox(
        width: width,
        child: CanvasChromeSurface(
          padding: EdgeInsets.zero,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(
                  start: AppSpacing.md,
                  end: AppSpacing.xs,
                  top: AppSpacing.xs,
                  bottom: AppSpacing.xs,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        unfinished > 0
                            ? l10n.documentCanvasUploadsTitle(unfinished)
                            : l10n.documentCanvasUploadsDoneTitle(
                                listed.length,
                              ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: t.fg,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    // Space kept so the title does not move when the last
                    // file lands.
                    Visibility.maintain(
                      visible: unfinished == 0,
                      child: CcIconButton(
                        icon: AppIcons.x,
                        size: CcButtonSize.sm,
                        tooltip: l10n.close,
                        onPressed: uploads.clearDone,
                      ),
                    ),
                  ],
                ),
              ),
              ConstrainedBox(
                constraints: const BoxConstraints(maxHeight: 232),
                child: ListView(
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  children: [
                    for (final upload in listed)
                      _UploadRow(
                        key: ValueKey(upload.id),
                        uploads: uploads,
                        upload: upload,
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}

class _UploadRow extends StatelessWidget {
  const _UploadRow({super.key, required this.uploads, required this.upload});

  final CanvasUploads uploads;
  final CanvasUpload upload;

  @override
  Widget build(BuildContext context) {
    final t = context.ds;
    final l10n = AppLocalizations.of(context);
    final state = upload.state;
    final failed = state == CanvasUploadState.failed;
    final done = state == CanvasUploadState.done;
    final sending = state == CanvasUploadState.sending;
    final status = switch (state) {
      CanvasUploadState.waiting => l10n.documentCanvasUploadWaiting,
      CanvasUploadState.paused => l10n.documentCanvasUploadPaused,
      CanvasUploadState.failed => l10n.composerAttachmentUploadFailed,
      CanvasUploadState.done => humanBytes(upload.total),
      CanvasUploadState.sending =>
        upload.inPieces
            ? l10n.documentCanvasUploadProgress(
                humanBytes(upload.confirmed),
                humanBytes(upload.total),
              )
            : l10n.composerAttachmentUploading,
    };
    return DecoratedBox(
      decoration: BoxDecoration(
        border: BorderDirectional(top: BorderSide(color: t.borderSecondary)),
      ),
      child: Padding(
        padding: const EdgeInsetsDirectional.only(
          start: AppSpacing.md,
          end: AppSpacing.xs,
          top: AppSpacing.sm,
          bottom: AppSpacing.sm,
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    upload.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: t.fg),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    status,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: failed ? t.danger : t.muted,
                      fontSize: 12,
                      fontFeatures: const [FontFeature.tabularFigures()],
                    ),
                  ),
                  if (!done && !failed) ...[
                    const SizedBox(height: AppSpacing.xs),
                    CcProgressBar(
                      height: 3,
                      // A file sent whole says nothing until it is stored.
                      value: sending && !upload.inPieces
                          ? null
                          : upload.confirmed / upload.total,
                      color: state == CanvasUploadState.paused ? t.muted : null,
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xs),
            if (done)
              Padding(
                padding: const EdgeInsetsDirectional.only(end: AppSpacing.sm),
                child: Icon(AppIcons.check, size: 16, color: t.success),
              )
            else ...[
              if (failed)
                CcIconButton(
                  icon: AppIcons.refreshCw,
                  size: CcButtonSize.sm,
                  tooltip: l10n.retryUploadNamed(upload.name),
                  onPressed: () => uploads.resume(upload),
                )
              else if (state == CanvasUploadState.paused)
                CcIconButton(
                  icon: AppIcons.play,
                  size: CcButtonSize.sm,
                  tooltip: l10n.documentCanvasUploadResume,
                  onPressed: () => uploads.resume(upload),
                )
              else if (upload.canPause)
                CcIconButton(
                  icon: AppIcons.pause,
                  size: CcButtonSize.sm,
                  tooltip: l10n.documentCanvasUploadPause,
                  onPressed: () => uploads.pause(upload),
                ),
              CcIconButton(
                icon: AppIcons.x,
                size: CcButtonSize.sm,
                tooltip: l10n.documentCanvasUploadCancel,
                onPressed: () => uploads.cancel(upload),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
