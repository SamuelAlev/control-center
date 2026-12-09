import 'dart:async';

import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:flutter/widgets.dart';

/// "Restore device defaults": puts the settings stored only on this device
/// back to what a fresh install has.
///
/// It belongs in the header of a page (or of a subject on one) whose values
/// never leave the device. A page whose values follow the person, the
/// workspace or the server does not get one: there, "defaults" would undo a
/// choice someone else relies on.
///
/// The button is disabled, with the reason, while nothing differs from the
/// defaults. It asks first, and [message] names what changes and what is left
/// alone.
class SettingsRestoreDefaultsButton extends StatelessWidget {
  /// Creates a [SettingsRestoreDefaultsButton].
  const SettingsRestoreDefaultsButton({
    super.key,
    required this.modified,
    required this.message,
    required this.onRestore,
  });

  /// Whether any value the button covers differs from its default.
  final bool modified;

  /// The confirmation body: what goes back to which value, and what stays.
  final String message;

  /// Writes the defaults. Called once the person confirms.
  final Future<void> Function() onRestore;

  Future<void> _confirm(BuildContext context) async {
    final l10n = AppLocalizations.of(context);
    final confirmed = await showCcConfirmDialog(
      context: context,
      title: l10n.settingsRestoreDeviceDefaultsTitle,
      message: message,
      confirmLabel: l10n.settingsRestoreDeviceDefaultsConfirm,
      cancelLabel: l10n.cancel,
    );
    if (confirmed) {
      await onRestore();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return CcTooltip(
      message: modified ? '' : l10n.settingsRestoreDeviceDefaultsNothing,
      child: CcButton(
        variant: CcButtonVariant.secondary,
        size: CcButtonSize.sm,
        icon: AppIcons.rotateCcw,
        onPressed: modified ? () => unawaited(_confirm(context)) : null,
        child: Text(l10n.settingsRestoreDeviceDefaults),
      ),
    );
  }
}
