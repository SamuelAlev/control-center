import 'package:cc_domain/features/pr_review/domain/ports/review_anchor_port.dart';

/// An anchor port for a space with no checkout: every anchor is kept as
/// given.
class UncheckedAnchors implements ReviewAnchorPort {
  /// Creates an [UncheckedAnchors].
  const UncheckedAnchors();

  @override
  Future<ReviewAnchorResolution> resolve({
    required String workspaceId,
    required String spaceId,
    required String filePath,
    required int? lineNumber,
    required int? lineEnd,
  }) async => const ReviewAnchorUnchecked();
}

/// An anchor port that answers with [resolution] and records what it was
/// asked.
class ScriptedAnchors implements ReviewAnchorPort {
  /// Creates a [ScriptedAnchors].
  ScriptedAnchors(this.resolution);

  /// What every call resolves to.
  final ReviewAnchorResolution resolution;

  /// The `(workspace, space, path, line, end)` of each call.
  final asked = <(String, String, String, int?, int?)>[];

  @override
  Future<ReviewAnchorResolution> resolve({
    required String workspaceId,
    required String spaceId,
    required String filePath,
    required int? lineNumber,
    required int? lineEnd,
  }) async {
    asked.add((workspaceId, spaceId, filePath, lineNumber, lineEnd));
    return resolution;
  }
}
