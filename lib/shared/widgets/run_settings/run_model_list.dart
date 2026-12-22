import 'package:cc_data/cc_data.dart' show RunModelListFailedException;
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/icons/app_icons.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/utils/failure_message.dart';
import 'package:control_center/shared/widgets/run_settings/run_model_rows.dart';
import 'package:flutter/widgets.dart';

/// One line of the run settings list.
sealed class RunModelListEntry {
  const RunModelListEntry();
}

/// The row that clears the settings of their own (the fallback applies).
///
/// A caller whose fallback is not the workspace default names the row
/// itself: [RunSettingsDefaultRow].
final class RunModelEntryDefault extends RunModelListEntry {
  /// Creates a [RunModelEntryDefault].
  const RunModelEntryDefault();
}

/// A lane's header.
final class RunModelEntryLane extends RunModelListEntry {
  /// Creates a [RunModelEntryLane].
  const RunModelEntryLane(this.name);

  /// The lane's display name.
  final String name;
}

/// A model.
final class RunModelEntryModel extends RunModelListEntry {
  /// Creates a [RunModelEntryModel].
  const RunModelEntryModel(this.option);

  /// The model.
  final RunModelOption option;
}

/// The lines of the list for [query]: the default row (only while nothing is
/// searched), then each lane that has a matching model, in the order the
/// server lists them, under its header.
List<RunModelListEntry> runModelListEntries({
  required List<RunModelOption> options,
  required String query,
  required bool offerDefault,
}) {
  final q = query.trim().toLowerCase();
  bool matches(RunModelOption o) =>
      q.isEmpty ||
      o.name.toLowerCase().contains(q) ||
      o.modelId.toLowerCase().contains(q) ||
      o.adapterName.toLowerCase().contains(q);
  final lanes = <String, List<RunModelOption>>{};
  final laneNames = <String, String>{};
  for (final option in options.where(matches)) {
    lanes.putIfAbsent(option.adapterId, () => []).add(option);
    laneNames.putIfAbsent(option.adapterId, () => option.adapterName);
  }
  return [
    if (offerDefault && q.isEmpty) const RunModelEntryDefault(),
    for (final MapEntry(:key, :value) in lanes.entries) ...[
      RunModelEntryLane(laneNames[key]!),
      for (final option in value) RunModelEntryModel(option),
    ],
  ];
}

/// The entries a highlight can rest on (no headers), in list order.
List<RunModelListEntry> selectableRunModelEntries(
  List<RunModelListEntry> entries,
) => [
  for (final e in entries)
    if (e is! RunModelEntryLane) e,
];

/// The selectable index in [next] of the row [highlight] rested on in
/// [previous] (the same model, or the default row), or null when [next] does
/// not have it: the list was read again while the picker was open, and an
/// index alone would now point at another model.
int? rehomeRunModelHighlight(
  List<RunModelListEntry> previous,
  int? highlight,
  List<RunModelListEntry> next,
) {
  final before = selectableRunModelEntries(previous);
  if (highlight == null || highlight >= before.length) {
    return null;
  }
  final row = before[highlight];
  final index = selectableRunModelEntries(next).indexWhere(
    (e) => switch ((row, e)) {
      (RunModelEntryDefault(), RunModelEntryDefault()) => true,
      (
        RunModelEntryModel(option: final a),
        RunModelEntryModel(option: final b),
      ) =>
        a.adapterId == b.adapterId && a.modelId == b.modelId,
      _ => false,
    },
  );
  return index < 0 ? null : index;
}

/// Scrolls [controller] so the selectable entry [selectableIndex] is inside
/// the viewport. Offsets come from the fixed row extents: rows are built
/// lazily, so there is no render object to ask.
void ensureRunModelEntryVisible(
  ScrollController controller,
  List<RunModelListEntry> entries,
  int selectableIndex,
) {
  if (!controller.hasClients) {
    return;
  }
  var top = 0.0;
  var seen = -1;
  for (final e in entries) {
    if (e is! RunModelEntryLane) {
      seen++;
      if (seen == selectableIndex) {
        break;
      }
    }
    top += e is RunModelEntryLane ? kRunModelHeaderExtent : kRunModelRowExtent;
  }
  final bottom = top + kRunModelRowExtent;
  final position = controller.position;
  if (top < position.pixels) {
    controller.jumpTo(top);
  } else if (bottom > position.pixels + position.viewportDimension) {
    controller.jumpTo(bottom - position.viewportDimension);
  }
}

/// How a caller names the row that clears the settings: its `title` and the
/// line under it (`detail`; null describes the fallback).
typedef RunSettingsDefaultRow = ({String title, String? detail});

/// The scrolling list of the run settings dialog.
class RunModelList extends StatelessWidget {
  /// Creates a [RunModelList].
  const RunModelList({
    super.key,
    required this.entries,
    required this.controller,
    required this.highlight,
    required this.current,
    required this.fallback,
    required this.options,
    required this.defaultLabel,
    required this.onSelected,
    this.defaultDetail,
  });

  /// The lines to render.
  final List<RunModelListEntry> entries;

  /// The list's scroll position.
  final ScrollController controller;

  /// The highlighted selectable index.
  final int? highlight;

  /// The settings of their own, marked in the list.
  final RunSettings? current;

  /// What the default row stands for.
  final RunSettings? fallback;

  /// Every listed model, for the default row's label.
  final List<RunModelOption> options;

  /// The default row's label.
  final String defaultLabel;

  /// The default row's second line; null describes [fallback].
  final String? defaultDetail;

  /// Highlights the selectable entry at the given index.
  final ValueChanged<int> onSelected;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    if (selectableRunModelEntries(entries).isEmpty) {
      return Center(
        child: Text(
          options.isEmpty ? l10n.runSettingsNoModels : l10n.noModelsMatchSearch,
          textAlign: TextAlign.center,
          style: CcTypography.bodySm.copyWith(color: t.textSecondary),
        ),
      );
    }
    final indexOf = <int, int>{};
    var n = 0;
    for (var i = 0; i < entries.length; i++) {
      if (entries[i] is! RunModelEntryLane) {
        indexOf[i] = n++;
      }
    }
    return CcScrollArea(
      fadeColor: t.panel,
      child: ListView.builder(
        controller: controller,
        itemCount: entries.length,
        itemBuilder: (context, i) => switch (entries[i]) {
          RunModelEntryLane(:final name) => RunModelLaneHeader(name: name),
          RunModelEntryDefault() => _defaultRow(context, indexOf[i]!),
          RunModelEntryModel(:final option) => RunModelRow(
            option: option,
            highlighted: indexOf[i] == highlight,
            selected: current != null && option.matches(current!),
            onPressed: () => onSelected(indexOf[i]!),
          ),
        },
      ),
    );
  }

  Widget _defaultRow(BuildContext context, int index) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final fallback = this.fallback;
    final detail =
        defaultDetail ??
        (fallback == null
            ? l10n.runSettingsNoDefault
            : _describe(runSettingsLabels(fallback, options)));
    return RunModelSelectableRow(
      highlighted: index == highlight,
      selected: current == null,
      semanticLabel: '$defaultLabel, $detail',
      onPressed: () => onSelected(index),
      leading: Icon(AppIcons.building2, size: 16, color: t.fgSecondary),
      title: defaultLabel,
      subtitle: detail,
    );
  }

  static String _describe(({String model, String? effort}) labels) =>
      labels.effort == null
      ? labels.model
      : '${labels.model} · ${labels.effort}';
}

/// The run settings list when the models could not be read: why, and a
/// retry. A list that is empty only because a lane failed says so rather
/// than "no models" (which would send the person to connect a provider).
class RunModelListError extends StatelessWidget {
  /// Creates a [RunModelListError].
  const RunModelListError({
    super.key,
    required this.error,
    required this.onRetry,
  });

  /// What reading the list failed with.
  final Object error;

  /// Reads the list again.
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            error is RunModelListFailedException
                ? l10n.runSettingsModelsUnreadable
                : failureMessage(l10n, error),
            textAlign: TextAlign.center,
            style: CcTypography.bodySm.copyWith(color: t.danger),
          ),
          AppSpacing.vGapSm,
          CcButton(
            size: CcButtonSize.sm,
            variant: CcButtonVariant.secondary,
            onPressed: onRetry,
            child: Text(l10n.retry),
          ),
        ],
      ),
    );
  }
}
