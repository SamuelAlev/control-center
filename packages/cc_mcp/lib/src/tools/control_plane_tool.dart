import 'package:cc_domain/cc_domain.dart'
    show AppException, NotFoundException, WorkspaceMismatchException;
import 'package:cc_domain/features/guardrails/domain/services/action_guard_service.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_mcp/src/mcp_scoped_tool.dart';

/// One call of a [ControlPlaneTool]: the workspace and who it is made for.
class ControlPlaneCall {
  /// Creates a call.
  const ControlPlaneCall({
    required this.workspaceId,
    required this.person,
    required this.scope,
    required this.arguments,
  });

  /// The workspace, forced from the run's scope.
  final String workspaceId;

  /// The member the calling run acts for. Null only for a tool that
  /// [ControlPlaneTool.needsPerson] is false for.
  final String? person;

  /// The run's attested scope.
  final McpCallScope? scope;

  /// The call's arguments, after the scope was applied.
  final Map<String, dynamic> arguments;

  /// A required non-empty string argument, or null.
  String? string(String key) {
    final value = arguments[key];
    return value is String && value.trim().isNotEmpty ? value.trim() : null;
  }
}

/// A tool through which an agent changes or reads Control Center itself: a
/// space, a conversation, a pipeline, a schedule.
///
/// It acts as the person its run acts for (`McpCallScope.actingUserId`,
/// never an argument), so an agent does nothing that person could not, and a
/// run that acts for nobody is refused every write. Only an attested run
/// calls it. What it targets and may not reach answers as a missing thing.
abstract class ControlPlaneTool extends McpScopedTool {
  /// Whether the call needs a person to act for. True for anything that
  /// changes state; a read may serve a run nobody is accountable for through
  /// what its agent may see, and says so by returning false.
  bool get needsPerson => true;

  @override
  bool get requiresRunGrant => true;

  /// The in-process harness's call carries its run's attested scope.
  @override
  Future<CallResult> callForRun(
    Map<String, dynamic> arguments,
    McpCallScope scope, {
    Future<void>? abandoned,
  }) =>
      callScoped(arguments, McpCallContext(scope: scope), abandoned: abandoned);

  /// The `workspace_id` property every control-plane tool declares.
  static const Map<String, dynamic> workspaceProperty = {
    'type': 'string',
    'description':
        'The workspace this run works in. Filled in automatically; any value '
        'you pass is replaced.',
  };

  /// What a target the caller may not reach answers: the words of a missing
  /// one, so the difference confirms nothing.
  static String unknown(String kind, String id) =>
      'No $kind "$id" in this workspace.';

  @override
  Future<CallResult> runScoped(
    Map<String, dynamic> arguments,
    McpCallContext context, {
    Future<void>? abandoned,
  }) async {
    final workspaceId = arguments['workspace_id'];
    if (workspaceId is! String || workspaceId.isEmpty) {
      return CallResult.error(McpTool.missingArgument('workspace_id'));
    }
    final scope = context.scope;
    final person = (scope?.attested ?? false) ? scope?.actingUserId : null;
    if (needsPerson && (person == null || person.isEmpty)) {
      return CallResult.error(ActionGuardService.kRequesterRequiredReason);
    }
    try {
      return await runFor(
        ControlPlaneCall(
          workspaceId: workspaceId,
          person: person,
          scope: scope,
          arguments: arguments,
        ),
      );
    } on AppException catch (error) {
      return CallResult.error(error.message);
    }
  }

  /// Runs the call. An [AppException] thrown here becomes the error result.
  Future<CallResult> runFor(ControlPlaneCall call);

  /// Runs [body], answering [unknown] for a target that is another
  /// workspace's or not there: the two read the same to the model.
  Future<CallResult> orUnknown(
    String kind,
    String id,
    Future<CallResult> Function() body,
  ) async {
    try {
      return await body();
    } on WorkspaceMismatchException {
      return CallResult.error(unknown(kind, id));
    } on NotFoundException {
      return CallResult.error(unknown(kind, id));
    }
  }
}
