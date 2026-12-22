import 'package:cc_domain/core/domain/value_objects/transcript_segment.dart';
import 'package:cc_ui/cc_ui.dart';
import 'package:control_center/features/observability/presentation/tool_render/agent_tool_renderers.dart';
import 'package:control_center/features/observability/presentation/tool_render/script_renderer.dart';
import 'package:control_center/features/observability/presentation/tool_render/tool_render_parts.dart';
import 'package:control_center/features/observability/presentation/widgets/obs_widgets.dart';
import 'package:flutter/widgets.dart';

/// A per-tool renderer: a one-line [summary] always shown in the card header and
/// an optional expandable [body] with the full detail.
///
/// Renderers turn an opaque [ToolSegment] (tool name + JSON args + raw output)
/// into a readable, auditable card — a bash command/output split, an edit's
/// diff, a subagent task's outcome — instead of dumped JSON. Look one up with
/// [resolveToolRenderer]; render with a `ToolCallCard`.
abstract class ToolRenderer {
  /// Const base constructor.
  const ToolRenderer();

  /// The always-visible one-line summary (right of the tool name).
  Widget summary(BuildContext context, ToolSegment s);

  /// The expandable detail body, or null when the summary says it all.
  Widget? body(BuildContext context, ToolSegment s) => null;

  /// The body of a call that ran a script, with [calls] (the calls the
  /// script made) placed where this kind of call shows them: after its own
  /// body unless a renderer knows better.
  Widget bodyWithCalls(BuildContext context, ToolSegment s, Widget calls) {
    final own = body(context, s);
    return own == null
        ? calls
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [own, calls],
          );
  }
}

/// Normalizes a wire tool name for registry lookup: strips a leading
/// `mcp__<server>__` prefix and lowercases (`mcp__cc__create_ticket` →
/// `create_ticket`, `Read` → `read`).
String normalizeToolName(String raw) {
  var name = raw.trim();
  final mcp = RegExp(r'^mcp__[^_]+(?:_[^_]+)*__(.+)$').firstMatch(name);
  if (mcp != null) {
    name = mcp.group(1)!;
  } else if (name.startsWith('mcp__')) {
    name = name.substring(name.lastIndexOf('__') + 2);
  }
  return name.toLowerCase();
}

const _bash = BashRenderer();
const _edit = EditRenderer();
const _read = ReadRenderer();
const _search = SearchRenderer();
const _subAgent = SubAgentRenderer();
const _spawnAgent = SpawnAgentRenderer();
const _agentSend = AgentSendRenderer();
const _agentWait = AgentWaitRenderer();
const _agentList = AgentListRenderer();
const _agentStop = AgentStopRenderer();
const _github = GithubRenderer();
const _lsp = LspRenderer();
const _debug = DebugRenderer();
const _memory = MemoryRenderer();
const _browser = BrowserRenderer();
const _job = JobRenderer();
const _todo = TodoRenderer();
const _generic = GenericToolRenderer();
const _script = ScriptRenderer();

const Map<String, ToolRenderer> _registry = {
  'bash': _bash,
  'shell': _bash,
  'run_command': _bash,
  'terminal': _bash,
  'edit': _edit,
  'apply_patch': _edit,
  'str_replace': _edit,
  'str_replace_editor': _edit,
  'write': _edit,
  'create_file': _edit,
  'read': _read,
  'view': _read,
  'cat': _read,
  'search': _search,
  'grep': _search,
  'glob': _search,
  'find': _search,
  'ripgrep': _search,
  'spawn_agent': _spawnAgent,
  'agent_send': _agentSend,
  'agent_wait': _agentWait,
  'agent_list': _agentList,
  'agent_stop': _agentStop,
  'dispatch_reviewers': _subAgent,
  // Claude Code's own sub-agent tool.
  'agent': _subAgent,
  'github': _github,
  'gh': _github,
  'create_pr': _github,
  'pr': _github,
  'lsp': _lsp,
  'diagnostics': _lsp,
  'references': _lsp,
  'rename': _lsp,
  'debug': _debug,
  'debugger': _debug,
  'memory': _memory,
  'recall': _memory,
  'recall_facts': _memory,
  'manage_memory': _memory,
  'retain': _memory,
  'reflect': _memory,
  'remember': _memory,
  'browser': _browser,
  'puppeteer': _browser,
  'navigate': _browser,
  'fetch': _browser,
  'web_search': _browser,
  'job': _job,
  'poll': _job,
  'cancel_job': _job,
  'await': _job,
  'todo': _todo,
  'todowrite': _todo,
  // Our own MCP checklist tools. `normalizeToolName` strips the
  // `mcp__<server>__` prefix but not underscores, so `todo_write` never matched
  // the `todowrite` alias and every checklist call fell through to the generic
  // card — the transitions the agent is asked to make were invisible.
  'todo_write': _todo,
  'todo_read': _todo,
  'update_plan': _todo,
  'repl': _script,
};

/// Resolves the renderer for [toolName] (aliases included), or a generic
/// fallback that shows the args + output for any unknown tool.
ToolRenderer resolveToolRenderer(String toolName) =>
    _registry[normalizeToolName(toolName)] ?? _generic;

/// Fallback renderer: a compact arg preview + the full args grid and output.
class GenericToolRenderer extends ToolRenderer {
  /// Creates a [GenericToolRenderer].
  const GenericToolRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final first = s.inputs == null || s.inputs!.isEmpty
        ? ''
        : compactArg(s.inputs!.values.first);
    return toolSummaryText(context, ellipsize(first, 80), error: s.isError);
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ToolKvGrid(entries: toolArgMap(s.inputs)),
      if (s.outputs.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.sm),
        OutputBlock(text: s.outputs, error: s.isError),
      ],
    ],
  );
}

/// `bash` — command + output split into sections.
class BashRenderer extends ToolRenderer {
  /// Creates a [BashRenderer].
  const BashRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) => toolSummaryText(
    context,
    // The per-call description outranks the raw command — same rule as the
    // chat transcript row.
    ellipsize(
      toolArg(s.inputs, ['description', 'command', 'cmd', 'script']),
      88,
    ),
    error: s.isError,
  );

  @override
  Widget? body(BuildContext context, ToolSegment s) {
    final command = toolArg(s.inputs, ['command', 'cmd', 'script']);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (command.isNotEmpty)
          OutputBlock(text: '\$ $command', maxLines: 6, title: 'command'),
        if (s.outputs.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.sm),
          OutputBlock(text: s.outputs, error: s.isError, title: 'output'),
        ],
      ],
    );
  }
}

/// `edit` — file path + a minimal old/new diff.
class EditRenderer extends ToolRenderer {
  /// Creates an [EditRenderer].
  const EditRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final path = toolArg(s.inputs, ['file_path', 'path', 'filename']);
    final base = path.isEmpty ? path : path.split('/').last;
    return toolSummaryText(context, base, error: s.isError);
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) {
    final t = context.designSystem ?? DesignSystemTokens.light();
    final path = toolArg(s.inputs, ['file_path', 'path', 'filename']);
    final oldStr = toolArg(s.inputs, ['old_string', 'old_str', 'old']);
    final newStr = toolArg(s.inputs, [
      'new_string',
      'new_str',
      'new',
      'content',
    ]);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (path.isNotEmpty)
          Text(
            path,
            style: CcTypography.caption.copyWith(color: t.textTertiary),
          ),
        if (oldStr.isNotEmpty || newStr.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.xs),
          if (oldStr.isNotEmpty)
            OutputBlock(
              text: _prefixLines(oldStr, '- '),
              error: true,
              maxLines: 8,
            ),
          if (newStr.isNotEmpty)
            OutputBlock(text: _prefixLines(newStr, '+ '), maxLines: 8),
        ] else if (s.outputs.isNotEmpty)
          OutputBlock(text: s.outputs, error: s.isError),
      ],
    );
  }

  String _prefixLines(String text, String prefix) =>
      text.split('\n').map((l) => '$prefix$l').join('\n');
}

/// `read` — path with optional range.
class ReadRenderer extends ToolRenderer {
  /// Creates a [ReadRenderer].
  const ReadRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final path = toolArg(s.inputs, ['file_path', 'path', 'filename']);
    final offset = toolArg(s.inputs, ['offset', 'line']);
    final limit = toolArg(s.inputs, ['limit']);
    final suffix = offset.isEmpty
        ? ''
        : ':$offset${limit.isEmpty ? '' : '-$limit'}';
    return toolSummaryText(context, '$path$suffix', error: s.isError);
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) =>
      s.outputs.isEmpty ? null : OutputBlock(text: s.outputs, error: s.isError);
}

/// `search` / `grep` — pattern + paths.
class SearchRenderer extends ToolRenderer {
  /// Creates a [SearchRenderer].
  const SearchRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final pattern = toolArg(s.inputs, ['pattern', 'query', 'q', 'regex']);
    final path = toolArg(s.inputs, ['path', 'glob', 'include']);
    final label = pattern.isEmpty ? '' : '/$pattern/';
    return toolSummaryText(
      context,
      path.isEmpty ? label : '$label  $path',
      error: s.isError,
    );
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) =>
      s.outputs.isEmpty ? null : OutputBlock(text: s.outputs, error: s.isError);
}

/// `github` — operation + salient context.
class GithubRenderer extends ToolRenderer {
  /// Creates a [GithubRenderer].
  const GithubRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final op = toolArg(s.inputs, ['op', 'action', 'command']);
    final ctx = toolArg(s.inputs, [
      'query',
      'pr',
      'pr_number',
      'branch',
      'repo',
    ]);
    return Row(
      children: [
        if (op.isNotEmpty) ...[
          ToolChip(label: op, tone: ObsTone.brand),
          const SizedBox(width: AppSpacing.sm),
        ],
        Expanded(
          child: toolSummaryText(context, ellipsize(ctx, 72), error: s.isError),
        ),
      ],
    );
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ToolKvGrid(entries: toolArgMap(s.inputs)),
      if (s.outputs.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.sm),
        OutputBlock(text: s.outputs, error: s.isError),
      ],
    ],
  );
}

/// `lsp` — action + file:line + symbol.
class LspRenderer extends ToolRenderer {
  /// Creates an [LspRenderer].
  const LspRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final action = toolArg(s.inputs, ['action', 'op']);
    final file = toolArg(s.inputs, ['file', 'file_path', 'path']);
    final symbol = toolArg(s.inputs, ['symbol', 'name', 'query']);
    final parts = [
      if (action.isNotEmpty) action,
      if (file.isNotEmpty) file.split('/').last,
      if (symbol.isNotEmpty) symbol,
    ];
    return toolSummaryText(context, parts.join(' · '), error: s.isError);
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ToolKvGrid(entries: toolArgMap(s.inputs)),
      if (s.outputs.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.sm),
        OutputBlock(text: s.outputs, error: s.isError),
      ],
    ],
  );
}

/// `debug` — the op, and where the debuggee is stopped.
///
/// A stopped frame is the single most useful thing on the card, so the summary
/// leads with the location rather than the op: "which line is it sitting on"
/// is what someone scanning a transcript wants, and the op is already implied
/// by the arguments beside it.
class DebugRenderer extends ToolRenderer {
  /// Creates a [DebugRenderer].
  const DebugRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final op = toolArg(s.inputs, ['op', 'action']);
    final file = toolArg(s.inputs, ['file', 'program']);
    final lines = s.inputs?['lines'];
    final where = lines is List && lines.isNotEmpty
        ? '${file.split('/').last}:${lines.join(',')}'
        : file.split('/').last;
    return Row(
      children: [
        const ToolChip(label: 'debug'),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: toolSummaryText(
            context,
            [
              op,
              if (where.isNotEmpty) where,
            ].where((p) => p.isNotEmpty).join(' · '),
            error: s.isError,
          ),
        ),
      ],
    );
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ToolKvGrid(entries: toolArgMap(s.inputs)),
      if (s.outputs.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.sm),
        OutputBlock(text: s.outputs, error: s.isError),
      ],
    ],
  );
}

/// `memory` — query/topic + a memory chip.
class MemoryRenderer extends ToolRenderer {
  /// Creates a [MemoryRenderer].
  const MemoryRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final query = toolArg(s.inputs, ['query', 'topic', 'content', 'fact', 'q']);
    return Row(
      children: [
        const ToolChip(label: 'memory'),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: toolSummaryText(
            context,
            ellipsize(query, 72),
            error: s.isError,
            code: false,
          ),
        ),
      ],
    );
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) =>
      s.outputs.isEmpty ? null : OutputBlock(text: s.outputs, error: s.isError);
}

/// `browser` / `fetch` — action + URL.
class BrowserRenderer extends ToolRenderer {
  /// Creates a [BrowserRenderer].
  const BrowserRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final action = toolArg(s.inputs, ['action', 'op']);
    final url = toolArg(s.inputs, ['url', 'href', 'target', 'query']);
    return toolSummaryText(
      context,
      [if (action.isNotEmpty) action, url].where((e) => e.isNotEmpty).join(' '),
      error: s.isError,
    );
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      ToolKvGrid(entries: toolArgMap(s.inputs)),
      if (s.outputs.isNotEmpty) ...[
        const SizedBox(height: AppSpacing.sm),
        OutputBlock(text: s.outputs, error: s.isError),
      ],
    ],
  );
}

/// `job` — poll/cancel/list rendered as the job's status text.
class JobRenderer extends ToolRenderer {
  /// Creates a [JobRenderer].
  const JobRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final ids = toolArg(s.inputs, ['id', 'ids', 'job_id', 'jobs']);
    final op = s.inputs?.containsKey('cancel') ?? false
        ? 'cancel'
        : s.inputs?.containsKey('list') ?? false
        ? 'list'
        : 'poll';
    return toolSummaryText(context, '$op ${ellipsize(ids, 60)}'.trim());
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) =>
      s.outputs.isEmpty ? null : OutputBlock(text: s.outputs, error: s.isError);
}

/// `todo` — item count.
class TodoRenderer extends ToolRenderer {
  /// Creates a [TodoRenderer].
  const TodoRenderer();

  @override
  Widget summary(BuildContext context, ToolSegment s) {
    final todos = s.inputs?['todos'] ?? s.inputs?['items'] ?? s.inputs?['plan'];
    final count = todos is List ? todos.length : null;
    return toolSummaryText(
      context,
      count == null ? 'plan' : '$count items',
      code: false,
    );
  }

  @override
  Widget? body(BuildContext context, ToolSegment s) =>
      s.outputs.isEmpty ? null : OutputBlock(text: s.outputs);
}
