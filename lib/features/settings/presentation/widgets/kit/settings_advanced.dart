import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_disclosure.dart';
import 'package:control_center/features/settings/presentation/widgets/kit/settings_group.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';

/// The last row of a card: the controls most people never change, closed
/// until asked for.
///
/// A card reads top to bottom as "what you will probably set", then this. It
/// always sits last, under a rule, so the everyday rows are never pushed down
/// by the rare ones.
///
/// [changed] is required because a closed row must never hide a value that is
/// not the default: the header carries a badge while anything inside differs.
/// A caller that cannot tell (the default is not known on the client) should
/// leave the row out in the open instead.
class SettingsAdvanced extends StatefulWidget {
  /// Creates a [SettingsAdvanced].
  const SettingsAdvanced({
    super.key,
    required this.changed,
    required this.children,
    this.reveal = false,
    this.gap = AppSpacing.lg,
  });

  /// How many of the values inside differ from their default.
  final int changed;

  /// The rows, in display order.
  final List<Widget> children;

  /// Opens the row, for a value inside that needs attention now (a
  /// validation error on save). It stays open once the problem is gone,
  /// so the field is not folded away under the person fixing it; they
  /// close it themselves.
  final bool reveal;

  /// Gap between the rows.
  final double gap;

  @override
  State<SettingsAdvanced> createState() => _SettingsAdvancedState();
}

class _SettingsAdvancedState extends State<SettingsAdvanced> {
  late bool _open = widget.reveal;

  @override
  void didUpdateWidget(SettingsAdvanced oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.reveal && !oldWidget.reveal) {
      _open = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const CcDivider(),
        const SizedBox(height: AppSpacing.xs),
        SettingsDisclosure(
          title: l10n.advanced,
          expanded: _open,
          onExpandedChanged: (open) => setState(() => _open = open),
          badge: widget.changed > 0
              ? SettingsModifiedBadge(
                  label: widget.changed == 1
                      ? l10n.settingsChangedBadge
                      : l10n.settingsChangedCount(widget.changed),
                )
              : null,
          childPadding: const EdgeInsetsDirectional.only(top: AppSpacing.md),
          child: SettingsGroup(gap: widget.gap, children: widget.children),
        ),
      ],
    );
  }
}
