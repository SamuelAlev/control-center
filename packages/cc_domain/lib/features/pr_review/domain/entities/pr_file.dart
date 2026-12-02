/// Pr file status.
enum PrFileStatus {
  /// Added.
  added,

  /// Modified.
  modified,

  /// Removed.
  removed,

  /// Renamed.
  renamed,

  /// Unchanged.
  unchanged,
}

/// PrFileStatusExtension helpers.
extension PrFileStatusExtension on PrFileStatus {
  /// Name.
  String get name {
    switch (this) {
      case PrFileStatus.added:
        return 'added';
      case PrFileStatus.modified:
        return 'modified';
      case PrFileStatus.removed:
        return 'removed';
      case PrFileStatus.renamed:
        return 'renamed';
      case PrFileStatus.unchanged:
        return 'unchanged';
    }
  }

  /// From string.
  static PrFileStatus fromString(String value) {
    switch (value) {
      case 'added':
        return PrFileStatus.added;
      case 'modified':
        return PrFileStatus.modified;
      case 'removed':
        return PrFileStatus.removed;
      case 'renamed':
        return PrFileStatus.renamed;
      case 'unchanged':
        return PrFileStatus.unchanged;
      default:
        return PrFileStatus.modified;
    }
  }
}

/// Viewer-viewed state for a PR file, mirroring GitHub's GraphQL
/// `FileViewedState` enum.
enum PrFileViewedState {
  /// The viewer has not marked the file as viewed.
  unviewed,

  /// The viewer has marked the file as viewed.
  viewed,

  /// The file was marked viewed but has since changed (`DISMISSED`).
  dismissed,
}

/// PrFileViewedStateExtension helpers.
extension PrFileViewedStateExtension on PrFileViewedState {
  /// Whether the file should render as "viewed" in the UI. GitHub treats
  /// `DISMISSED` as no longer viewed (file changed since last viewing).
  bool get isViewed => this == PrFileViewedState.viewed;

  /// Wire name matching GitHub's GraphQL enum values.
  String get wireName {
    switch (this) {
      case PrFileViewedState.unviewed:
        return 'UNVIEWED';
      case PrFileViewedState.viewed:
        return 'VIEWED';
      case PrFileViewedState.dismissed:
        return 'DISMISSED';
    }
  }

  /// Parses the GraphQL enum value.
  static PrFileViewedState fromWireName(String? value) {
    switch (value) {
      case 'VIEWED':
        return PrFileViewedState.viewed;
      case 'DISMISSED':
        return PrFileViewedState.dismissed;
      case 'UNVIEWED':
      default:
        return PrFileViewedState.unviewed;
    }
  }
}

/// Pr file.
class PrFile {
  /// Creates a new [PrFile].
  PrFile({
    required this.filename,
    required this.status,
    required this.additions,
    required this.deletions,
    required this.patch,
    this.previousFilename,
    this.viewerViewedState = PrFileViewedState.unviewed,
  }) {
    if (filename.isEmpty) {
      throw ArgumentError('PrFile filename must not be empty');
    }
  }

  /// filename.
  final String filename;

  /// Status.
  final PrFileStatus status;

  /// Additions.
  final int additions;

  /// Deletions.
  final int deletions;

  /// patch.
  final String patch;

  /// Previous filename if renamed.
  final String? previousFilename;

  /// The viewer's "viewed" state for this file on GitHub.
  final PrFileViewedState viewerViewedState;

  /// Extension.
  String get extension {
    final dot = filename.lastIndexOf('.');
    if (dot == -1 || dot == filename.length - 1) {
      return '';
    }

    return filename.substring(dot + 1).toLowerCase();
  }

  /// Whether this file is a Markdown document (eligible for a rendered preview
  /// toggle in the diff). `.mdx` is deliberately excluded.
  bool get isMarkdown {
    final e = extension;
    return e == 'md' || e == 'markdown';
  }

  /// Raster or SVG image, eligible for a before/after slot in the Diff tab.
  /// Empty patch plus this flag is the detector — do not treat a withheld
  /// text patch (`additions + deletions > 0`) as an image.
  bool get isImage {
    const exts = {'png', 'jpg', 'jpeg', 'gif', 'webp', 'svg', 'bmp', 'ico'};
    return exts.contains(extension);
  }

  /// SVG source that can toggle between pictures and XML hunks.
  bool get isSvg => extension == 'svg';

  /// MIME type of [filename] when [isImage], else `application/octet-stream`.
  String get imageMediaType {
    return switch (extension) {
      'png' => 'image/png',
      'jpg' || 'jpeg' => 'image/jpeg',
      'gif' => 'image/gif',
      'webp' => 'image/webp',
      'svg' => 'image/svg+xml',
      'bmp' => 'image/bmp',
      'ico' => 'image/x-icon',
      _ => 'application/octet-stream',
    };
  }

  /// Returns a copy of this [PrFile] with the given fields replaced.
  PrFile copyWith({
    int? additions,
    int? deletions,
    String? patch,
    PrFileViewedState? viewerViewedState,
  }) {
    return PrFile(
      filename: filename,
      status: status,
      additions: additions ?? this.additions,
      deletions: deletions ?? this.deletions,
      patch: patch ?? this.patch,
      previousFilename: previousFilename,
      viewerViewedState: viewerViewedState ?? this.viewerViewedState,
    );
  }

  /// Equality comparison.

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is PrFile &&
          runtimeType == other.runtimeType &&
          filename == other.filename;

  /// Hash code.
  @override
  int get hashCode => filename.hashCode;
}
