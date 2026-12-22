import 'dart:math' as math;

import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/settings/domain/entities/run_model_option.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:control_center/shared/providers/run_model_options_provider.dart';
import 'package:control_center/shared/widgets/effort_slider.dart';
import 'package:control_center/shared/widgets/run_settings/run_model_lanes_note.dart';
import 'package:control_center/shared/widgets/run_settings/run_model_list.dart';
import 'package:control_center/shared/widgets/run_settings/run_settings_choice.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Opens the run settings dialog of [workspaceId] and resolves to the choice,
/// or null when it was dismissed.
///
/// [current] is the value of its own (null: the fallback applies). With
/// [offerDefault] the list starts with a row that clears it: "Use workspace
/// default" describing [fallback], unless [defaultRow] names it otherwise.
Future<RunSettingsChoice?> showRunSettingsDialog({
  required BuildContext context,
  required String workspaceId,
  required RunSettings? current,
  RunSettings? fallback,
  bool offerDefault = true,
  RunSettingsDefaultRow? defaultRow,
}) => showCcDialog<RunSettingsChoice>(
  context: context,
  presentation: CcDialogPresentation.immediate,
  builder: (_) => RunSettingsDialog(
    workspaceId: workspaceId,
    current: current,
    fallback: fallback,
    offerDefault: offerDefault,
    defaultRow: defaultRow,
  ),
);

/// The model selector (grouped by lane, searchable) and the effort slider of
/// the chosen model, with the fallback as the first row.
///
/// The highlight is the choice: arrow keys move it through the list while the
/// search field keeps focus, the effort slider follows the highlighted model,
/// and Enter (or Apply) commits.
class RunSettingsDialog extends ConsumerStatefulWidget {
  /// Creates a [RunSettingsDialog].
  const RunSettingsDialog({
    super.key,
    required this.workspaceId,
    required this.current,
    this.fallback,
    this.offerDefault = true,
    this.defaultRow,
  });

  /// The workspace whose models are listed.
  final String workspaceId;

  /// The settings of its own, or null when the fallback applies.
  final RunSettings? current;

  /// What applies without settings of its own.
  final RunSettings? fallback;

  /// Whether the list offers the fallback row.
  final bool offerDefault;

  /// How the fallback row reads; "Use workspace default" when null.
  final RunSettingsDefaultRow? defaultRow;

  @override
  ConsumerState<RunSettingsDialog> createState() => _RunSettingsDialogState();
}

class _RunSettingsDialogState extends ConsumerState<RunSettingsDialog> {
  final TextEditingController _search = TextEditingController();
  final ScrollController _scroll = ScrollController();

  /// Index into the selectable entries, or null before the list loads.
  int? _highlight;

  /// The effort staged for the highlighted model.
  String? _effort;

  /// The list last shown, to keep the highlight on its row when the list is
  /// read again while the dialog is open ([rehomeRunModelHighlight]).
  (List<RunModelOption>, List<RunModelListEntry>)? _shown;

  @override
  void dispose() {
    _search.dispose();
    _scroll.dispose();
    super.dispose();
  }

  List<RunModelListEntry> _entries(List<RunModelOption> options) =>
      runModelListEntries(
        options: options,
        query: _search.text,
        offerDefault: widget.offerDefault,
      );

  RunModelOption? _optionAt(List<RunModelListEntry> entries) {
    final i = _highlight;
    final selectable = selectableRunModelEntries(entries);
    if (i == null || i >= selectable.length) {
      return null;
    }
    return switch (selectable[i]) {
      RunModelEntryModel(:final option) => option,
      _ => null,
    };
  }

  void _rehome(List<RunModelOption> options, List<RunModelListEntry> entries) {
    final shown = _shown;
    if (shown != null && !identical(shown.$1, options)) {
      _highlight = rehomeRunModelHighlight(shown.$2, _highlight, entries);
    }
    _shown = (options, entries);
  }

  /// Puts the highlight on the current choice the first time the list is
  /// seen (or when a list read again lost its row), and stages that choice's
  /// effort.
  void _seed(List<RunModelListEntry> entries) {
    if (_highlight != null) {
      return;
    }
    final selectable = selectableRunModelEntries(entries);
    final current = widget.current;
    var index = current == null
        ? selectable.indexWhere((e) => e is RunModelEntryDefault)
        : selectable.indexWhere(
            (e) => e is RunModelEntryModel && e.option.matches(current),
          );
    if (index < 0) {
      index = 0;
    }
    _highlight = index;
    _effort = current?.effort;
  }

  void _moveTo(int index, List<RunModelListEntry> entries) {
    final selectable = selectableRunModelEntries(entries);
    if (selectable.isEmpty) {
      setState(() {
        _highlight = 0;
        _effort = null;
      });
      return;
    }
    final next = index.clamp(0, selectable.length - 1);
    setState(() {
      _highlight = next;
      _effort = switch (selectable[next]) {
        RunModelEntryModel(:final option) =>
          widget.current != null && option.matches(widget.current!)
              ? widget.current!.effort
              : option.defaultEffort,
        _ => null,
      };
    });
    ensureRunModelEntryVisible(_scroll, entries, next);
  }

  void _apply(List<RunModelListEntry> entries) {
    final selectable = selectableRunModelEntries(entries);
    final i = _highlight;
    if (i == null || i >= selectable.length) {
      return;
    }
    final choice = switch (selectable[i]) {
      RunModelEntryDefault() => const RunSettingsUseDefault(),
      RunModelEntryModel(:final option) => RunSettingsPicked(
        option.settingsWith(effort: _effort),
      ),
      RunModelEntryLane() => null,
    };
    if (choice != null) {
      Navigator.of(context).pop(choice);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final t = context.ds;
    final optionsAsync = ref.watch(runModelOptionsProvider(widget.workspaceId));
    // A list read again keeps the one shown until the new one is in.
    final options = optionsAsync.hasError ? null : optionsAsync.value;
    final entries = options == null ? null : _entries(options);
    if (entries != null) {
      _rehome(options!, entries);
      _seed(entries);
    }
    final chosen = entries == null ? null : _optionAt(entries);
    final listHeight = math.min(360.0, MediaQuery.sizeOf(context).height - 280);

    return CcDialog(
      title: l10n.runSettingsDialogTitle,
      maxWidth: 560,
      onClose: () => Navigator.of(context).pop(),
      content: CallbackShortcuts(
        bindings: {
          if (entries != null) ...{
            const SingleActivator(LogicalKeyboardKey.arrowDown): () =>
                _moveTo((_highlight ?? -1) + 1, entries),
            const SingleActivator(LogicalKeyboardKey.arrowUp): () =>
                _moveTo((_highlight ?? 1) - 1, entries),
          },
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            CcTextField(
              controller: _search,
              hintText: l10n.runSettingsSearchHint,
              autofocus: true,
              onChanged: (_) {
                if (options != null) {
                  _moveTo(0, _entries(options));
                }
              },
              onSubmitted: (_) {
                if (entries != null) {
                  _apply(entries);
                }
              },
            ),
            AppSpacing.vGapMd,
            SizedBox(
              height: math.max(120, listHeight),
              child: optionsAsync.when(
                skipLoadingOnReload: true,
                loading: () =>
                    Center(child: CcSpinner(semanticLabel: l10n.loadingModels)),
                error: (e, _) => RunModelListError(
                  error: e,
                  onRetry: () => refreshRunModels(ref, widget.workspaceId),
                ),
                data: (_) => RunModelList(
                  entries: entries!,
                  controller: _scroll,
                  highlight: _highlight,
                  current: widget.current,
                  fallback: widget.fallback,
                  options: options!,
                  defaultLabel:
                      widget.defaultRow?.title ?? l10n.runSettingsUseDefault,
                  defaultDetail: widget.defaultRow?.detail,
                  onSelected: (i) => _moveTo(i, entries),
                ),
              ),
            ),
            RunModelLanesNote(workspaceId: widget.workspaceId),
            if (chosen != null && chosen.effortLevels.isNotEmpty) ...[
              AppSpacing.vGapMd,
              Text(
                l10n.runSettingsEffort,
                style: CcTypography.label.copyWith(color: t.textSecondary),
              ),
              AppSpacing.vGapSm,
              EffortSlider(
                levels: chosen.effortLevels,
                value: _effort,
                defaultValue: chosen.defaultEffort,
                semanticLabel: l10n.runSettingsEffortSemantics(chosen.name),
                onChanged: (level) => setState(() => _effort = level),
              ),
            ],
          ],
        ),
      ),
      actions: [
        CcButton(
          variant: CcButtonVariant.ghost,
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        CcButton(
          onPressed: entries == null || _highlight == null
              ? null
              : () => _apply(entries),
          child: Text(l10n.apply),
        ),
      ],
    );
  }
}
