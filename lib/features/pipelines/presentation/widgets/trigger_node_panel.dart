import 'dart:async' show unawaited;

import 'package:cc_domain/features/pipelines/domain/entities/pipeline_trigger.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:collection/collection.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_config_section.dart';
import 'package:control_center/features/pipelines/presentation/widgets/node_field_label.dart';
import 'package:control_center/features/pipelines/presentation/widgets/trigger_labels.dart';
import 'package:control_center/features/pipelines/presentation/widgets/trigger_panel_header.dart';
import 'package:control_center/features/pipelines/presentation/widgets/trigger_webhook_path_copy.dart';
import 'package:control_center/features/pipelines/providers/pipeline_providers.dart';
import 'package:control_center/l10n/app_localizations.dart';
import 'package:flutter/services.dart' show TextInputAction;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const _prStatuses = ['merged', 'closed', 'approved', 'opened', 'reopened'];

/// Right-hand inspector for one selected start-trigger on the canvas.
///
/// Hidden until a trigger proxy is selected. Kind-specific fields (schedule
/// expression, webhook path, PR status chips) live here so they can be edited
/// after the node is dropped, not only at insert time. Those persist at once;
/// the pipeline's run settings under them ([runSettings]) go to the draft.
class TriggerNodePanel extends ConsumerWidget {
  /// Creates a [TriggerNodePanel] for [triggerId].
  const TriggerNodePanel({
    super.key,
    required this.workspaceId,
    required this.pipelineId,
    required this.triggerId,
    this.onDelete,
    required this.runSettings,
  });

  /// Builds the pipeline's run settings shown under the trigger's own
  /// fields; `showInputs` is true for the manual trigger.
  final Widget Function({required bool showInputs}) runSettings;

  /// Workspace the pipeline belongs to.
  final String workspaceId;

  /// Pipeline whose trigger is shown.
  final String pipelineId;

  /// The canvas-selected trigger row.
  final String triggerId;

  /// Removes this trigger (parent also clears the selection).
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final triggersAsync = ref.watch(
      pipelineTriggersForWorkspaceProvider(workspaceId),
    );
    final trigger = triggersAsync.value?.firstWhereOrNull(
      (t) => t.id == triggerId && t.pipelineId == pipelineId,
    );
    if (trigger == null) {
      return const SizedBox.shrink();
    }
    return _TriggerInspector(
      key: ValueKey(trigger.id),
      trigger: trigger,
      onDelete: onDelete,
      runSettings: runSettings(
        showInputs: trigger.eventType == PipelineTrigger.manualEventType,
      ),
    );
  }
}

class _TriggerInspector extends ConsumerStatefulWidget {
  const _TriggerInspector({
    super.key,
    required this.trigger,
    this.onDelete,
    required this.runSettings,
  });

  final PipelineTrigger trigger;
  final VoidCallback? onDelete;
  final Widget runSettings;

  @override
  ConsumerState<_TriggerInspector> createState() => _TriggerInspectorState();
}

class _TriggerInspectorState extends ConsumerState<_TriggerInspector> {
  late final TextEditingController _scheduleCtrl;
  late final TextEditingController _timezoneCtrl;
  late CronCatchUpPolicy _catchUp;
  final _sectionOpen = <String, bool>{};

  @override
  void initState() {
    super.initState();
    _scheduleCtrl = TextEditingController(
      text: widget.trigger.cronExpression ?? 'every:86400',
    );
    _timezoneCtrl = TextEditingController(text: widget.trigger.timezone ?? '');
    _catchUp = widget.trigger.catchUpPolicy;
  }

  @override
  void dispose() {
    if (widget.trigger.eventType == PipelineTrigger.scheduleEventType) {
      final next = _withPendingSchedule(widget.trigger);
      if (next.cronExpression != widget.trigger.cronExpression ||
          (next.timezone ?? '') != (widget.trigger.timezone ?? '') ||
          next.catchUpPolicy != widget.trigger.catchUpPolicy) {
        unawaited(ref.read(pipelineTriggerRepositoryProvider).update(next));
      }
    }
    _scheduleCtrl.dispose();
    _timezoneCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final tokens = context.designSystem ?? DesignSystemTokens.light();
    final trigger = widget.trigger;
    final title = triggerEventLabel(l10n, trigger.eventType);
    final help = _helpFor(l10n, trigger.eventType);

    final isSchedule = trigger.eventType == PipelineTrigger.scheduleEventType;
    final isWebhook = trigger.eventType == PipelineTrigger.webhookEventType;
    final isPrStatus = trigger.eventType == 'PullRequestStatusChanged';

    return ColoredBox(
      color: tokens.bgPrimary,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          TriggerPanelHeader(
            title: title,
            typeName: title == trigger.eventType ? null : trigger.eventType,
            help: help,
            onDelete: widget.onDelete,
          ),
          _section('general', l10n.general, [
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.enabled,
                    style: CcTypography.bodySm.copyWith(
                      color: tokens.textPrimary,
                    ),
                  ),
                ),
                CcSwitch(
                  value: trigger.enabled,
                  onChanged: (enabled) {
                    unawaited(
                      _save(
                        _withPendingSchedule(
                          trigger.copyWith(enabled: enabled),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ]),
          if (isSchedule)
            _section('schedule', l10n.triggerSectionTiming, [
              NodeFieldLabel(
                label: l10n.triggerScheduleExprLabel,
                child: CcTextField(
                  controller: _scheduleCtrl,
                  hintText: '0 9 * * 1   ·   every:86400',
                  textInputAction: TextInputAction.done,
                  onEditingComplete: () => unawaited(_persistSchedule()),
                  onSubmitted: (_) => unawaited(_persistSchedule()),
                ),
              ),
              NodeFieldLabel(
                label: l10n.triggerTimezoneLabel,
                child: CcTextField(
                  controller: _timezoneCtrl,
                  hintText: 'UTC',
                  textInputAction: TextInputAction.done,
                  onEditingComplete: () => unawaited(_persistSchedule()),
                  onSubmitted: (_) => unawaited(_persistSchedule()),
                ),
              ),
              NodeFieldLabel(
                label: l10n.triggerCatchUpLabel,
                child: CcSelect<CronCatchUpPolicy>(
                  options: [
                    CcSelectOption(
                      value: CronCatchUpPolicy.catchUpLatestOnly,
                      label: l10n.triggerCatchUpRunOnce,
                    ),
                    CcSelectOption(
                      value: CronCatchUpPolicy.skip,
                      label: l10n.triggerCatchUpSkip,
                    ),
                  ],
                  value: _catchUp,
                  onChanged: (policy) {
                    setState(() => _catchUp = policy);
                    unawaited(_persistSchedule(policy: policy));
                  },
                ),
              ),
            ]),
          if (isWebhook)
            _section('webhook', l10n.triggerSectionEndpoint, [
              NodeFieldLabel(
                label: l10n.triggerWebhookPathLabel,
                description: l10n.triggerWebhookHelp,
                child: TriggerWebhookPathCopy(token: trigger.webhookToken),
              ),
            ]),
          if (isPrStatus)
            _section('filter', l10n.nodeSectionFilter, [
              NodeFieldLabel(
                label: l10n.triggerMatchStatusLabel,
                child: Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: [
                    for (final status in _prStatuses)
                      CcChip(
                        label: status,
                        selected: _statusesFrom(trigger).contains(status),
                        onPressed: () => unawaited(_toggleStatus(status)),
                      ),
                  ],
                ),
              ),
            ]),
          // The pipeline's run settings: sections of their own, which save
          // with the draft.
          widget.runSettings,
        ],
      ),
    );
  }

  Widget _section(String id, String title, List<Widget> children) {
    final open = _sectionOpen[id] ?? true;
    return NodeConfigSection(
      id: id,
      title: title,
      expanded: open,
      onToggle: () => setState(() => _sectionOpen[id] = !open),
      children: children,
    );
  }

  String? _helpFor(AppLocalizations l10n, String eventType) {
    if (eventType == PipelineTrigger.scheduleEventType ||
        eventType == PipelineTrigger.webhookEventType) {
      // Those inspectors already explain themselves with their own fields.
      return null;
    }
    final help = triggerEventHelp(l10n, eventType);
    return help == eventType ? null : help;
  }

  PipelineTrigger _withPendingSchedule(PipelineTrigger base) {
    if (base.eventType != PipelineTrigger.scheduleEventType) {
      return base;
    }
    final cron = _normalizeSchedule(_scheduleCtrl.text) ?? base.cronExpression;
    final tz = _timezoneCtrl.text.trim();
    final cronChanged = cron != base.cronExpression;
    final tzChanged = tz != (base.timezone ?? '');
    return base.copyWith(
      cronExpression: cron,
      timezone: tz,
      catchUpPolicy: _catchUp,
      clearNextRunAt: cronChanged || tzChanged,
    );
  }

  Future<void> _persistSchedule({CronCatchUpPolicy? policy}) async {
    if (policy != null) {
      _catchUp = policy;
    }
    await _save(_withPendingSchedule(widget.trigger));
  }

  Future<void> _toggleStatus(String status) async {
    final next = {..._statusesFrom(widget.trigger)};
    if (!next.add(status)) {
      next.remove(status);
    }
    final match = next.isEmpty
        ? const <String, dynamic>{}
        : <String, dynamic>{'status': next.toList()};
    await _save(widget.trigger.copyWith(match: match));
  }

  Future<void> _save(PipelineTrigger next) async {
    final current = widget.trigger;
    // [PipelineTrigger.==] is identity + enabled only; schedule/match edits
    // have to be compared field-by-field or they look unchanged.
    if (next.enabled == current.enabled &&
        next.cronExpression == current.cronExpression &&
        (next.timezone ?? '') == (current.timezone ?? '') &&
        next.catchUpPolicy == current.catchUpPolicy &&
        const DeepCollectionEquality().equals(next.match, current.match)) {
      return;
    }
    try {
      await ref.read(pipelineTriggerRepositoryProvider).update(next);
    } on Object catch (e) {
      if (!mounted) {
        return;
      }
      CcToastScope.maybeOf(context)?.show(
        AppLocalizations.of(context).errorWithDetail('$e'),
        variant: CcToastVariant.danger,
      );
    }
  }
}

String? _normalizeSchedule(String raw) {
  final trimmed = raw.trim();
  if (trimmed.isEmpty) {
    return null;
  }
  return int.tryParse(trimmed) != null ? 'every:$trimmed' : trimmed;
}

Set<String> _statusesFrom(PipelineTrigger trigger) {
  final raw = trigger.match['status'];
  if (raw is List) {
    return {
      for (final value in raw)
        if (value is String) value,
    };
  }
  if (raw is String && raw.isNotEmpty) {
    return {raw};
  }
  return {};
}
