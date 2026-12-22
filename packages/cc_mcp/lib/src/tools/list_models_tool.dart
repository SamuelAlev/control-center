import 'dart:convert';

import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/core/domain/value_objects/workspace_run_settings.dart'
    show modelRefOf;
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_mcp/src/mcp_scoped_tool.dart';

/// One model a run of a workspace can be started on: its lane
/// ([adapterId]) and the lane's own model entry, with its effort levels.
class RunModelChoice {
  /// Creates a [RunModelChoice].
  const RunModelChoice({required this.adapterId, required this.model});

  /// The lane (adapter) the model runs on.
  final String adapterId;

  /// The model as the lane lists it: id, name and effort levels.
  final AcpModel model;

  /// `adapter/model`, the form `spawn_agent` takes.
  String get ref => '$adapterId/${model.id}';
}

/// What a workspace's runs may use: every usable model, and the workspace's
/// default run settings.
class RunModelList {
  /// Creates a [RunModelList].
  const RunModelList({required this.models, required this.workspaceDefault});

  /// The usable models, in the order the server lists them.
  final List<RunModelChoice> models;

  /// The workspace default (`default_run_settings`), or null when unset.
  final RunSettings? workspaceDefault;
}

/// The models a run may start a sub-agent on, as the server sees them: the
/// lanes it can start and the models each lists.
abstract interface class RunModelListPort {
  /// The models runs of [workspaceId] can use, for the person
  /// [actingUserId] the calling run acts for (null for a run nobody asked
  /// for).
  Future<RunModelList> list({
    required String workspaceId,
    required String? actingUserId,
  });
}

/// `list_models`: the `adapter/model` ids a sub-agent can be spawned on, with
/// their effort levels.
///
/// The list is the one the person the calling run acts for would see: a lane
/// that needs their own sign-in lists only when they have one.
class ListModelsTool extends McpScopedTool {
  /// Creates a [ListModelsTool].
  ListModelsTool({required this._models});

  final RunModelListPort _models;

  /// The in-process harness's call carries its run's attested scope.
  @override
  Future<CallResult> callForRun(
    Map<String, dynamic> arguments,
    McpCallScope scope, {
    Future<void>? abandoned,
  }) =>
      callScoped(arguments, McpCallContext(scope: scope), abandoned: abandoned);

  @override
  String get name => 'list_models';

  @override
  String get description =>
      'List the models this workspace can run agents on, each as '
      '`adapter/model` (the exact form spawn_agent\'s `model` takes) with its '
      'effort levels and default, and the workspace default model.';

  @override
  String get resultNote =>
      'JSON {default: "adapter/model" | null, default_effort, models: '
      '[{model, name, efforts: [id], default_effort}]}; efforts is empty for '
      'a model without effort levels.';

  @override
  Map<String, dynamic> get inputSchema => const {
    'type': 'object',
    'properties': {
      'workspace_id': {
        'type': 'string',
        'description':
            'The workspace this run works in. Filled in automatically.',
      },
    },
    'required': ['workspace_id'],
  };

  @override
  Future<CallResult> runScoped(
    Map<String, dynamic> arguments,
    McpCallContext context, {
    Future<void>? abandoned,
  }) async {
    final (workspaceId, missing) = McpTool.requireString(
      arguments,
      'workspace_id',
    );
    if (missing != null) {
      return missing;
    }
    final scope = context.scope;
    final list = await _models.list(
      workspaceId: workspaceId!,
      actingUserId: (scope?.attested ?? false) ? scope?.actingUserId : null,
    );
    return _result(list);
  }

  /// The answer for [list].
  static CallResult _result(RunModelList list) {
    final fallback = list.workspaceDefault;
    final payload = <String, dynamic>{
      'default': fallback == null ? null : modelRefOf(fallback),
      'default_effort': fallback?.effort,
      'models': [
        for (final choice in list.models)
          {
            'model': choice.ref,
            'name': choice.model.name,
            'efforts': [
              for (final level
                  in choice.model.thinkingLevels ?? const <ThinkingLevel>[])
                level.id,
            ],
            'default_effort': choice.model.defaultThinkingLevel,
          },
      ],
    };
    return CallResult.success(jsonEncode(payload), structured: payload);
  }
}
