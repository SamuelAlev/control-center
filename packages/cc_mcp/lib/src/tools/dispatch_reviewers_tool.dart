import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/pipelines/domain/ports/dispatch_reviewers_port.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/mcp_scoped_tool.dart';

/// Fans out a list of review roles to reviewer runs in parallel.
///
/// Thin adapter over [DispatchReviewersPort], which owns the dispatch logic
/// (each role's brief, its skills and model, concurrency). An attested
/// run's call passes that run as the reviewers' starter
/// (`DispatchReviewersPort.dispatch`'s `startedByRunId`), so their runs stay
/// in the calling run's chain of wakes; a caller that proved no run passes
/// none.
class DispatchReviewersTool extends McpScopedTool {
  /// Creates a new [DispatchReviewersTool].
  DispatchReviewersTool({required this._service});

  final DispatchReviewersPort _service;

  /// The in-process harness's call carries its run's attested scope.
  @override
  Future<CallResult> callForRun(
    Map<String, dynamic> arguments,
    McpCallScope scope, {
    Future<void>? abandoned,
  }) =>
      callScoped(arguments, McpCallContext(scope: scope), abandoned: abandoned);

  @override
  String get name => 'dispatch_reviewers';

  /// Not for scripts: it starts reviewer agent runs (see
  /// [McpTool.scriptCallable]).
  @override
  bool get scriptCallable => false;
  @override
  Set<ActionClass> get actionClasses => const {ActionClass.processSpawn};

  @override
  String get description =>
      'Start reviewer runs in parallel for a review space. Each spec '
      '`{role, scope?, prompt_override?}` names a review role; the role gets '
      'its brief and runs on its own (up to `concurrency` at once, default '
      'from the workspace). Returns dispatched + unmatched lists immediately; '
      'reviewer output lands as `review_node` messages.';

  @override
  Map<String, dynamic> get inputSchema => {
    'type': 'object',
    'properties': {
      'space_id': {'type': 'string', 'description': 'The review space ID.'},
      'workspace_id': {
        'type': 'string',
        'description': 'The workspace the review space belongs to.',
      },
      'reviewers': {
        'type': 'array',
        'description': 'Specialist reviewer specs.',
        'items': {
          'type': 'object',
          'properties': {
            'role': {
              'type': 'string',
              'description':
                  'Review role (e.g. "security", "frontend"). A role with a '
                  'built-in brief uses it; any other gets a general review '
                  'brief focused on the role.',
            },
            'scope': {
              'type': 'string',
              'description':
                  'Optional glob restricting the reviewer to specific files.',
            },
            'prompt_override': {
              'type': 'string',
              'description':
                  'Optional prompt override; replaces the default brief.',
            },
          },
          'required': ['role'],
        },
      },
      'concurrency': {
        'type': 'integer',
        'description':
            'Optional override. When omitted, uses the workspace\'s '
            'review_concurrency setting (default 3).',
        'minimum': 1,
        'maximum': 8,
      },
    },
    'required': ['space_id', 'workspace_id', 'reviewers'],
  };

  @override
  Future<CallResult> runScoped(
    Map<String, dynamic> arguments,
    McpCallContext context, {
    Future<void>? abandoned,
  }) async {
    final spaceId = arguments['space_id'];
    if (spaceId is! String) {
      return CallResult.error(
        'Missing or invalid argument: space_id (expected string)',
      );
    }
    final workspaceId = arguments['workspace_id'];
    if (workspaceId is! String) {
      return CallResult.error('Missing or invalid argument: workspace_id');
    }
    final reviewers = arguments['reviewers'];
    if (reviewers is! List) {
      return CallResult.error(
        'Missing or invalid argument: reviewers (expected array)',
      );
    }
    final concurrency = arguments['concurrency'];
    if (concurrency != null && concurrency is! int) {
      return CallResult.error(
        'Invalid argument: concurrency (expected integer)',
      );
    }

    final scope = context.scope;
    final result = await _service.dispatch(
      spaceId: spaceId,
      workspaceId: workspaceId,
      startedByRunId: scope != null && scope.attested ? scope.runLogId : null,
      reviewers: reviewers
          .whereType<Map<Object?, Object?>>()
          .map((m) => m.cast<String, dynamic>())
          .toList(),
      concurrency: concurrency as int?,
    );

    final unmatched = result['unmatched'] as List;
    return CallResult.success(
      jsonEncode({
        ...result,
        'next_step': unmatched.isEmpty
            ? 'reviewers_ready'
            : 'report each unmatched role so the user can decide how to '
                  'cover it',
      }),
    );
  }
}
