import 'dart:io';

import 'package:cc_harness/cancellation.dart';
import 'package:cc_harness/tools.dart';
import 'package:cc_harness_runtime/src/tools/background_command_tools.dart';
import 'package:cc_harness_runtime/src/tools/bash_tool.dart';
import 'package:cc_harness_runtime/src/tools/file_search_tool.dart';
import 'package:cc_harness_runtime/src/tools/find_tool.dart';
import 'package:cc_harness_runtime/src/tools/read_tool.dart';
import 'package:cc_harness_runtime/src/tools/search_tool.dart';
import 'package:cc_harness_runtime/src/tools/task_tool.dart';
import 'package:test/test.dart';

/// A model that sends an argument with the wrong JSON type gets the tool's
/// own refusal naming that argument, never a `TypeError` out of a cast.
void main() {
  late Directory dir;
  late HarnessToolContext ctx;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('arg_types_');
    File('${dir.path}/a.txt').writeAsStringSync('one\ntwo\n');
    ctx = HarnessToolContext(workingDirectory: dir.path);
  });

  tearDown(() => dir.deleteSync(recursive: true));

  Future<void> expectRefused(
    HarnessTool tool,
    Map<String, dynamic> args,
    String argument,
  ) async {
    final result = await tool.execute(args, ctx);
    expect(result.isError, isTrue, reason: '${tool.name} $args');
    expect(result.content, 'Missing or invalid argument: $argument');
  }

  test('read', () async {
    await expectRefused(ReadTool(), {'path': 'a.txt', 'offset': '2'}, 'offset');
    await expectRefused(ReadTool(), {'path': 'a.txt', 'limit': true}, 'limit');
  });

  test('find', () async {
    await expectRefused(FindTool(), {'pattern': '*', 'path': 1}, 'path');
  });

  test('search', () async {
    await expectRefused(SearchTool(), {'pattern': 'x', 'path': 1}, 'path');
    await expectRefused(SearchTool(), {'pattern': 'x', 'glob': 2}, 'glob');
  });

  test('file_search', () async {
    await expectRefused(FileSearchTool(fileSearch: _NoFiles()), {
      'query': 'a',
      'limit': '5',
    }, 'limit');
  });

  test('task', () async {
    final task = TaskTool(_NeverSpawns());
    const base = {'description': 'd', 'label': 'l'};
    await expectRefused(task, {'description': 1, 'label': 'l'}, 'description');
    await expectRefused(task, {...base, 'subagent_type': 3}, 'subagent_type');
    await expectRefused(task, {...base, 'model': 1}, 'model');
    await expectRefused(task, {...base, 'effort': true}, 'effort');
  });

  test('bash', () async {
    final bash = BashTool(
      _NeverRuns(),
      backgroundCommands: BackgroundCommandRegistry(),
    );
    const base = {'command': 'true', 'description': 'Do nothing'};
    await expectRefused(bash, {...base, 'timeout': '5'}, 'timeout');
    await expectRefused(bash, {...base, 'cwd': 1}, 'cwd');
    await expectRefused(bash, {
      ...base,
      'run_in_background': true,
      'timeout_seconds': '5',
    }, 'timeout_seconds');
  });

  test('bash_output and bash_kill', () async {
    final registry = BackgroundCommandRegistry();
    await expectRefused(BashOutputTool(registry), {'handle': 1}, 'handle');
    await expectRefused(BashKillTool(registry), {'handle': 1}, 'handle');
  });
}

class _NoFiles implements FileSearchPort {
  @override
  Future<List<FileSearchMatch>> search(
    String query, {
    required String root,
    int limit = 25,
  }) async => const [];
}

class _NeverSpawns implements SubagentSpawner {
  @override
  Future<SubagentResult> spawn(SubagentSpawnRequest request) =>
      throw StateError('must not spawn');
}

class _NeverRuns implements HarnessCommandRunner {
  @override
  Future<HarnessCommandResult> run(
    String command, {
    String? workdir,
    int timeoutSeconds = 120,
    Map<String, String>? env,
    CancellationToken? cancel,
    PersonWaitListener? personWait,
    String? parentToolCallId,
    HarnessCommandObserver? observer,
  }) => throw StateError('must not run');
}
