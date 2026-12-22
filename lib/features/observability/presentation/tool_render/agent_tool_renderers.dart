import 'dart:convert';

import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/observability/presentation/obs_format.dart';
import 'package:control_center/features/observability/presentation/tool_render/agent_tool_chips.dart';
import 'package:control_center/features/observability/presentation/tool_render/tool_render_parts.dart';
import 'package:control_center/features/observability/presentation/tool_render/tool_renderers.dart';
import 'package:control_center/features/observability/presentation/widgets/obs_widgets.dart';
import 'package:flutter/widgets.dart';

/// The tool's JSON result object, or null (still running, or not JSON).
Map<String, dynamic>? _result(ToolSegment s) {
  if (s.outputs.isEmpty) {
    return null;
  }
  try {
    final decoded = jsonDecode(s.outputs);
    return decoded is Map<String, dynamic> ? decoded : null;
  } on FormatException {
    return null;
  }
}

String _field(Map<String, dynamic>? json, String key) =>
    json?[key] == null ? '' : '${json![key]}';

/// The card body the agent tools share: chips, arguments, then result.
Widget _argsAndResult(ToolSegment s, {List<Widget> chips = const []}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      if (chips.isNotEmpty) ...[
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.xs,
          children: chips,
        ),
        const SizedBox(height: AppSpacing.sm),
      ],
      ToolKvGrid(entries: toolArgMap(s.inputs)),
      if (s.outputs.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.sm),
        OutputBlock(text: s.outputs, error: s.isError, title: 'result'),
      ],
    ],
  );
}

Widget? _output(ToolSegment s) =>
    s.outputs.isEmpty ? null : OutputBlock(text: s.outputs, error: s.isError);

ToolChip _outcomeChip(ToolSegment s) => ToolChip(
  label: switch (s.status) {
    ToolSegmentStatus.ok => 'done',
    ToolSegmentStatus.error => 'failed',
    ToolSegmentStatus.interrupted => 'aborted',
    ToolSegmentStatus.running => 'running',
  },
  tone: toolStatusTone(s.status),
);

/// `spawn_agent`: the new child conversation's title (a button into its
/// tab), task, model and effort.
class SpawnAgentRenderer extends ToolRenderer {
  /// Creates a [SpawnAgentRenderer].
  const SpawnAgentRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final result = _result(s);
    final title = _field(result, 'title').isNotEmpty
        ? _field(result, 'title')
        : toolArg(s.inputs, ['title']);
    final task = toolArg(s.inputs, ['task']);
    return Row(
      children: [
        ChildConversationChip(label: title.isEmpty ? 'agent' : title),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: toolSummaryText(
            context,
            ellipsize(task, 72),
            error: s.isError,
            code: false,
          ),
        ),
      ],
    );
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) {
    final result = _result(s);
    final model = _field(result, 'model');
    final effort = _field(result, 'effort');
    return _argsAndResult(
      s,
      chips: [
        _outcomeChip(s),
        if (model.isNotEmpty) ToolChip(label: model),
        if (effort.isNotEmpty) ToolChip(label: effort),
        if (result?['read_only'] == true) const ToolChip(label: 'read only'),
      ],
    );
  }
}

/// `agent_send`: `→ to` and the message.
class AgentSendRenderer extends ToolRenderer {
  /// Creates an [AgentSendRenderer].
  const AgentSendRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final to = toolArg(s.inputs, ['to']);
    return Row(
      children: [
        ToolChip(label: '→ ${to.isEmpty ? '?' : to}', tone: ObsTone.brand),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: toolSummaryText(
            context,
            ellipsize(toolArg(s.inputs, ['text']), 72),
            error: s.isError,
            code: false,
          ),
        ),
      ],
    );
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) {
    final kind = _field(_result(s), 'kind');
    return _argsAndResult(
      s,
      chips: [
        _outcomeChip(s),
        if (kind.isNotEmpty) ToolChip(label: kind),
      ],
    );
  }
}

/// `agent_wait`: whom it waited for and how the wait ended.
class AgentWaitRenderer extends ToolRenderer {
  /// Creates an [AgentWaitRenderer].
  const AgentWaitRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final titles = s.inputs?['titles'];
    final on = titles is List && titles.isNotEmpty ? titles.join(', ') : '*';
    final result = _result(s);
    final end = _field(result, 'end');
    final messages = result?['messages'];
    final settled = result?['settled'];
    final held = result?['held'];
    return toolSummaryText(
      context,
      [
        on,
        if (end.isNotEmpty) end,
        if (messages is List && messages.isNotEmpty) '✉ ${messages.length}',
        if (settled is List && settled.isNotEmpty) '✓ ${settled.length}',
        // Waited conversations a person stopped.
        if (held is List && held.isNotEmpty) '⏸ ${held.length}',
      ].join(' · '),
      error: s.isError,
    );
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) =>
      _argsAndResult(s, chips: [_outcomeChip(s)]);
}

/// `agent_list`: the titles of the conversation's children.
class AgentListRenderer extends ToolRenderer {
  /// Creates an [AgentListRenderer].
  const AgentListRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final children = _result(s)?['children'];
    final titles = children is List
        ? [
            for (final c in children)
              if (c is Map && c['title'] is String) c['title'] as String,
          ]
        : const <String>[];
    return toolSummaryText(
      context,
      ellipsize(titles.join(', '), 80),
      error: s.isError,
    );
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) => _output(s);
}

/// `agent_stop`: the title of the child it stopped.
class AgentStopRenderer extends ToolRenderer {
  /// Creates an [AgentStopRenderer].
  const AgentStopRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) => Row(
    children: [
      ToolChip(
        label: toolArg(s.inputs, ['title']),
        tone: s.isError ? ObsTone.danger : ObsTone.warning,
      ),
    ],
  );

  @override
  Widget? body(BuildContext context, ToolSegment s) => _output(s);
}

/// A sub-agent another harness starts (Claude Code's own `Agent` tool,
/// `dispatch_reviewers`): its assignment and outcome.
class SubAgentRenderer extends ToolRenderer {
  /// Creates a [SubAgentRenderer].
  const SubAgentRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final assignment = toolArg(s.inputs, [
      'description',
      'assignment',
      'prompt',
      'task',
      'objective',
    ]);
    return Row(
      children: [
        SubAgentChip(segment: s, label: 'subagent'),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: toolSummaryText(
            context,
            ellipsize(assignment, 72),
            error: s.isError,
            code: false,
          ),
        ),
      ],
    );
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) => _argsAndResult(
    s,
    chips: [
      _outcomeChip(s),
      if (s.durationMs != null) ToolChip(label: fmtDuration(s.durationMs!)),
    ],
  );
}
