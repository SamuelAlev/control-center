part of 'dispatch_session.dart';

/// Where a dispatch's directories are: the overlay's shared worktrees and
/// the space's attachments, derived from the directory layout the dispatch
/// creates (`<spaceRoot>/agents/<root conversation>`) — never from a
/// path or symlink the agent could change.
class _OverlayLayout {
  const _OverlayLayout({
    required this.isOverlay,
    this.reposDir,
    this.attachmentsDir,
  });

  /// Whether the cwd is an overlay in a space: `<spaceRoot>/agents/<name>`,
  /// with the space's shared directories two levels up.
  final bool isOverlay;

  /// `<convRoot>/repos`, when the overlay has one.
  final String? reposDir;

  /// `<spaceRoot>/attachments`, when the run is in a space.
  final String? attachmentsDir;

  static bool _overlay(String cwd) =>
      p.basename(p.dirname(cwd)) == kAgentOverlaysDirName;

  static String _repos(String cwd) =>
      p.join(p.dirname(p.dirname(cwd)), 'repos');

  static String _attachments(String cwd) =>
      p.join(p.dirname(p.dirname(cwd)), SpacePromptAttachments.dirName);

  static bool _isPathSegment(String? id) =>
      id != null &&
      id.isNotEmpty &&
      id != '.' &&
      id != '..' &&
      !id.contains('/') &&
      !id.contains(r'\');

  static String? _existing(String? dir) =>
      dir != null && Directory(dir).existsSync() ? dir : null;

  /// [dir], created when its parent (the space's directory) exists.
  ///
  /// The sandbox profile is fixed when the run starts and grants only
  /// directories that exist then, while a space's first attachment can be
  /// written later — a message steered into the live run. Without the
  /// directory up front, that file lands in a tree the run cannot read.
  /// A missing space directory is never conjured; falls back to [_existing]
  /// when the directory cannot be created.
  static String? _ensured(String? dir) {
    if (dir == null || !Directory(p.dirname(dir)).existsSync()) {
      return null;
    }
    try {
      Directory(dir).createSync();
    } on FileSystemException {
      return _existing(dir);
    }
    return dir;
  }

  static _OverlayLayout resolve({
    required String cwd,
    required String? spaceId,
  }) {
    if (!_overlay(cwd)) {
      return const _OverlayLayout(isOverlay: false);
    }
    final attachments = _attachments(cwd);
    return _OverlayLayout(
      isOverlay: true,
      reposDir: _existing(_repos(cwd)),
      // Created only for a run in a space: an overlay outside one has no
      // attachments to receive.
      attachmentsDir: _isPathSegment(spaceId)
          ? _ensured(attachments)
          : _existing(attachments),
    );
  }
}
