import 'package:cc_domain/core/domain/value_objects/run_settings.dart';

/// What the person chose in the run settings dialog.
sealed class RunSettingsChoice {
  const RunSettingsChoice();
}

/// A model (and effort) of its own.
final class RunSettingsPicked extends RunSettingsChoice {
  /// Creates a [RunSettingsPicked].
  const RunSettingsPicked(this.settings);

  /// The chosen lane, model and effort.
  final RunSettings settings;
}

/// No settings of its own: whatever the fallback is.
final class RunSettingsUseDefault extends RunSettingsChoice {
  /// Creates a [RunSettingsUseDefault].
  const RunSettingsUseDefault();
}
