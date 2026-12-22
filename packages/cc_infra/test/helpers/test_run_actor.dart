import 'package:cc_domain/core/domain/value_objects/run_actor.dart';
import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';

/// Who a test run is: [role] in [conversationId], on [adapterId]/[modelId].
RunActor testRunActor({
  String workspaceId = 'ws-1',
  String conversationId = 'conv-1',
  RunRole role = RunRole.agent,
  String adapterId = 'test-adapter',
  String modelId = 'test-model',
  String? effort,
  String? instructions,
  List<String>? skills,
  String? parentRunId,
  bool readOnly = false,
  String? task,
}) => RunActor(
  workspaceId: workspaceId,
  conversationId: conversationId,
  role: role,
  settings: RunSettings(adapterId: adapterId, modelId: modelId, effort: effort),
  instructions: instructions,
  skills: skills,
  parentRunId: parentRunId,
  readOnly: readOnly,
  task: task,
);
