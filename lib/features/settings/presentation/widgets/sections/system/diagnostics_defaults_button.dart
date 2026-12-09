import 'package:control_center/core/constants/app_log_level.dart';
import 'package:control_center/core/providers/app_log_provider.dart';
import 'package:control_center/features/agents/providers/agent_awake_providers.dart';
import 'package:control_center/features/sandboxing/providers/sandboxing_providers.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_restore_defaults_button.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// "Restore device defaults" for the diagnostics subject of Server →
/// Maintenance.
///
/// Covers the values stored on this device only: the sandbox switch and its
/// pinned backend, keeping the computer awake, and the log level. It leaves
/// crash reporting and diff sharing alone. Those are consent, not tuning, and
/// "defaults" must not switch reporting back on for someone who turned it
/// off. Semantic search is the server's and is not touched either.
class DiagnosticsDefaultsButton extends ConsumerWidget {
  /// Creates a [DiagnosticsDefaultsButton].
  const DiagnosticsDefaultsButton({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sandbox = ref.watch(sandboxPreferencesProvider);
    final modified =
        !sandbox.isEnabled ||
        sandbox.backend != null ||
        !ref.watch(keepComputerAwakeProvider) ||
        ref.watch(appLogLevelProvider) != AppLogLevel.none;
    return SettingsRestoreDefaultsButton(
      modified: modified,
      message: AppLocalizations.of(context).settingsDiagnosticsRestoreMessage,
      onRestore: () async {
        final sandbox = ref.read(sandboxPreferencesProvider);
        final keepAwake = ref.read(keepComputerAwakeProvider.notifier);
        final logs = ref.read(appLogPreferencesProvider);
        await sandbox.setEnabled(true);
        await sandbox.setBackend(null);
        if (context.mounted) {
          ref.invalidate(sandboxPreferencesProvider);
        }
        await keepAwake.setEnabled(value: true);
        await logs.setLogLevel(AppLogLevel.none);
        if (context.mounted) {
          ref.invalidate(appLogPreferencesProvider);
        }
      },
    );
  }
}
