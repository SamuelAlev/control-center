import 'package:cc_domain/core/domain/value_objects/run_settings.dart';

/// What reviews every finished agent run in a space (the space's checker): a
/// read-only checker run (`RunRole.checker`) with fresh history in the
/// checked conversation, on these run settings.
///
/// A setting someone chose, so it stays until they change it: never a cache
/// row.
abstract interface class SpaceCheckerRepository {
  /// The checker's run settings in [spaceId], or null when the space has no
  /// checker.
  Future<RunSettings?> checkerOf(String workspaceId, String spaceId);

  /// Makes [settings] the checker of [spaceId], replacing any other.
  Future<void> setChecker(
    String workspaceId,
    String spaceId,
    RunSettings settings,
  );

  /// Removes the checker of [spaceId]. A no-op when it has none.
  Future<void> clearChecker(String workspaceId, String spaceId);
}
