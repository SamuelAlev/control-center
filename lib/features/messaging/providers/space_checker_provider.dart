import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:control_center/di/providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Identifies a space for its checker and autonomy.
typedef SpaceKey = ({String workspaceId, String spaceId});

/// The model of the space's checker (PRD 16 §13: a second pair of eyes that
/// reviews completed runs), or null when the space has none. There is no
/// server subscription for it; callers invalidate after a change.
final spaceCheckerProvider = FutureProvider.autoDispose
    .family<RunSettings?, SpaceKey>(
      (ref, key) => ref
          .watch(spaceCheckerRepositoryProvider)
          .checkerOf(key.workspaceId, key.spaceId),
    );
