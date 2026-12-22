import 'package:cc_domain/core/domain/value_objects/principal.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/features/mcp/domain/ports/mcp_tool_port.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_mcp/src/tools/hidden_spaces_for_caller.dart';

/// The agent calling a tool, as its run's attested scope proves it: the
/// conversation the run belongs to and the run's role there (the
/// conversation's agent, or a checker of its claim).
typedef CallerAgent = ({String conversationId, RunRole role});

/// The conversation whose agent calls a tool, as the forced argument
/// [McpCallScope.callerConversationKey] names it.
typedef CallerConversation = ({String conversationId});

/// The schema properties of a tool that acts as the agent calling it: the
/// calling run's conversation, forced from the run's attested scope and
/// hidden from the model wherever the run supplies it.
const Map<String, dynamic> callerAgentProperties = {
  McpCallScope.callerConversationKey: callerConversationProperty,
};

/// The scope keys ([McpTool.requiredScopeKeys]) of a tool that acts as the
/// agent calling it: a caller that is not an agent run has neither.
const Set<String> callerAgentScopeKeys = {
  'conversation_id',
  McpCallScope.runRoleKey,
};

/// The conversation whose agent calls, from [arguments] after the scope was
/// applied, or null when the call came from no attested agent run.
CallerConversation? callerAgentOf(Map<String, dynamic> arguments) {
  final conversationId = callerConversationOf(arguments);
  if (conversationId == null) {
    return null;
  }
  return (conversationId: conversationId);
}

/// The agent [scope] proves, or null when it is no attested agent run.
CallerAgent? callerAgentOfScope(McpCallScope? scope) {
  if (scope == null || !scope.attested) {
    return null;
  }
  final conversationId = scope.conversationId;
  final role = scope.runRole;
  if (conversationId == null || conversationId.isEmpty || role == null) {
    return null;
  }
  return (conversationId: conversationId, role: role);
}

/// The principal id that records the agent of [conversationId] as the
/// author or actor of something it wrote: the conversation id.
String callerPrincipalId(String conversationId) =>
    AgentPrincipal(conversationId: conversationId).id;

/// What a tool that acts as its calling agent answers a caller that is not
/// an agent run.
CallResult callerAgentRefusal(String tool) => CallResult.error(
  '$tool acts as the agent calling it and can only be called by a Control '
  'Center agent run.',
);
