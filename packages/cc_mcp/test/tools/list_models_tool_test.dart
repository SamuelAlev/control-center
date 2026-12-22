import 'dart:convert';

import 'package:cc_domain/core/domain/value_objects/run_role.dart';
import 'package:cc_domain/core/domain/value_objects/run_settings.dart';
import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/settings/domain/entities/acp_model.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_mcp/src/tools/list_models_tool.dart';
import 'package:test/test.dart';

class _Models implements RunModelListPort {
  final asked = <(String, String?)>[];

  @override
  Future<RunModelList> list({
    required String workspaceId,
    required String? actingUserId,
  }) async {
    asked.add((workspaceId, actingUserId));
    return RunModelList(
      models: const [
        RunModelChoice(
          adapterId: 'claude',
          model: AcpModel(
            id: 'sonnet',
            name: 'Sonnet',
            thinkingLevels: [
              ThinkingLevel(id: 'low', label: 'Low'),
              ThinkingLevel(id: 'high', label: 'High'),
            ],
            defaultThinkingLevel: 'high',
          ),
        ),
        RunModelChoice(
          adapterId: 'ollama',
          model: AcpModel(id: 'qwen3', name: 'Qwen 3'),
        ),
      ],
      workspaceDefault: RunSettings(
        adapterId: 'claude',
        modelId: 'sonnet',
        effort: 'low',
      ),
    );
  }
}

void main() {
  late _Models models;
  late ListModelsTool tool;
  setUp(() {
    models = _Models();
    tool = ListModelsTool(models: models);
  });

  test('is a script-callable read', () {
    expect(tool.name, 'list_models');
    expect(tool.actionClasses, <ActionClass>{});
    expect(tool.scriptCallable, isTrue);
    expect(tool.resultNote, isNotEmpty);
  });

  test('lists each model as adapter/model with its efforts', () async {
    final result = await tool.callForRun(
      {'workspace_id': 'ws1'},
      const McpCallScope(
        workspaceId: 'ws1',
        conversationId: 'c1',
        runRole: RunRole.agent,
        attested: true,
        actingUserId: 'alice',
      ),
    );
    expect(result.isError, isFalse);
    expect(jsonDecode(result.content.first.text), {
      'default': 'claude/sonnet',
      'default_effort': 'low',
      'models': [
        {
          'model': 'claude/sonnet',
          'name': 'Sonnet',
          'efforts': ['low', 'high'],
          'default_effort': 'high',
        },
        {
          'model': 'ollama/qwen3',
          'name': 'Qwen 3',
          'efforts': <String>[],
          'default_effort': null,
        },
      ],
    });
    expect(models.asked, [('ws1', 'alice')]);
  });

  test('names no person for a call that is not an attested run', () async {
    await tool.run({'workspace_id': 'ws1'});
    expect(models.asked, [('ws1', null)]);
    final missing = await tool.run({});
    expect(missing.isError, isTrue);
    expect(models.asked, hasLength(1));
  });
}
