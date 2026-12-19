import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/documents/presentation/editor/canvas_library.dart'
    if (dart.library.io) 'package:control_center/features/documents/presentation/editor/canvas_library_io.dart'
    as canvas_lib;
import 'package:control_center/features/documents/presentation/editor/document_canvas_contract.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

export 'package:control_center/features/documents/presentation/editor/document_canvas_contract.dart';

/// Builds a Canvas widget from the loaded library's constructors.
typedef CanvasLibraryWidgetBuilder =
    Widget Function(
      BuildContext context,
      DocumentCanvasEditorBuilder editor,
      CanvasRevisionPreviewBuilder revisionPreview,
    );

/// Shows [builder] once the Canvas code is there.
///
/// On web the Canvas editor is a deferred library (see
/// `document_canvas_contract.dart`): the first board opened fetches it, behind
/// a spinner, and a failed fetch offers another try. Native builds have the
/// code linked in and build on the first frame.
class CanvasLibraryGate extends StatefulWidget {
  /// Creates a [CanvasLibraryGate].
  const CanvasLibraryGate({
    super.key,
    required this.builder,
    this.isLoaded,
    this.load,
  });

  /// Builds the Canvas widget. Called only with the library loaded.
  final CanvasLibraryWidgetBuilder builder;

  /// Stands in for the library's loaded flag in tests.
  @visibleForTesting
  final bool Function()? isLoaded;

  /// Stands in for the library's fetch in tests.
  @visibleForTesting
  final Future<void> Function()? load;

  @override
  State<CanvasLibraryGate> createState() => _CanvasLibraryGateState();
}

class _CanvasLibraryGateState extends State<CanvasLibraryGate> {
  late bool _ready =
      (widget.isLoaded ?? () => canvas_lib.canvasLibraryLoaded)();
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    if (!_ready) {
      unawaited(_load());
    }
  }

  Future<void> _load() async {
    try {
      await (widget.load ?? canvas_lib.loadCanvasLibrary)();
      if (mounted) {
        setState(() => _ready = true);
      }
    } on Object {
      // Offline, or a part file a newer deploy has replaced.
      if (mounted) {
        setState(() => _failed = true);
      }
    }
  }

  void _retry() {
    setState(() => _failed = false);
    unawaited(_load());
  }

  @override
  Widget build(BuildContext context) {
    if (_ready) {
      return widget.builder(
        context,
        canvas_lib.canvasEditorBuilder,
        canvas_lib.canvasRevisionPreviewBuilder,
      );
    }
    if (!_failed) {
      return const Center(child: CcSpinner());
    }
    final l10n = AppLocalizations.of(context);
    return CcEmptyState(
      icon: AppIcons.circleAlert,
      message: l10n.failedToLoad,
      action: CcButton(
        size: CcButtonSize.sm,
        onPressed: _retry,
        child: Text(l10n.retry),
      ),
    );
  }
}
