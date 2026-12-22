import 'package:cc_domain/features/messaging/domain/value_objects/autonomy_level.dart';
import 'package:control_center/di/providers.dart';
import 'package:control_center/features/messaging/providers/space_checker_provider.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

export 'package:cc_domain/features/messaging/domain/value_objects/autonomy_level.dart'
    show AutonomyLevel;

/// The autonomy level of a space's runs, live; null when unset (the server's
/// default applies).
final spaceAutonomyProvider = StreamProvider.autoDispose
    .family<AutonomyLevel?, SpaceKey>(
      (ref, key) => ref
          .watch(spaceAutonomyRepositoryProvider)
          .watch(workspaceId: key.workspaceId, spaceId: key.spaceId),
    );
