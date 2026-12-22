import 'package:cc_domain/features/messaging/domain/value_objects/autonomy_level.dart';
import 'package:cc_remote/l10n/app_localizations.dart';
import 'package:cc_remote/widgets/space_management/space_controls.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:flutter/widgets.dart';

/// The space's autonomy dial: one level for every run in the space, or the
/// server's default when unset. Workspace admins change it.
class SpaceAutonomy extends StatelessWidget {
  const SpaceAutonomy({
    required this.level,
    required this.enabled,
    required this.onSet,
    super.key,
  });

  final AutonomyLevel? level;
  final bool enabled;
  final ValueChanged<AutonomyLevel?> onSet;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SpaceHeading(l10n.mobileSpacesAutonomy),
        Text(
          l10n.mobileSpacesAutonomyNotice,
          style: TextStyle(fontSize: 12, color: tokens.textSecondary),
        ),
        for (final (label, choice) in [
          (l10n.mobileSpacesAutonomyInherited, null),
          (l10n.mobileSpacesAutonomyPropose, AutonomyLevel.proposeOnly),
          (l10n.mobileSpacesAutonomyApproval, AutonomyLevel.actWithApproval),
          (l10n.mobileSpacesAutonomyFreely, AutonomyLevel.actFreely),
        ])
          SpacePick(
            label,
            level == choice,
            enabled ? () => onSet(choice) : null,
          ),
      ],
    );
  }
}
