import 'dart:convert';

import 'package:cc_domain/features/mcp/domain/value_objects/mcp_call_scope.dart';
import 'package:cc_domain/features/pipelines/domain/ports/dispatch_reviewers_port.dart';
import 'package:cc_mcp/src/mcp_scoped_tool.dart';
import 'package:cc_mcp/src/tools/dispatch_reviewers_tool.dart';
import 'package:test/test.dart';

class _FakeDispatchReviewersPort implements DispatchReviewersPort {
  final List<_DispatchCall> calls = [];
  Map<String, dynamic>? _nextResult;

  void stubResult(Map<String, dynamic> result) => _nextResult = result;

  @override
  Future<Map<String, dynamic>> dispatch({
    required String spaceId,
    required String workspaceId,
    required List<Map<String, dynamic>> reviewers,
    required String? startedByRunId,
    int? concurrency,
    String? cohortBrief,
  }) async {
    calls.add(
      _DispatchCall(
        spaceId: spaceId,
        workspaceId: workspaceId,
        reviewers: reviewers,
        startedByRunId: startedByRunId,
        concurrency: concurrency,
      ),
    );
    return _nextResult ?? {'dispatched': <Object?>[], 'unmatched': <Object?>[]};
  }
}

class _DispatchCall {
  const _DispatchCall({
    required this.spaceId,
    required this.workspaceId,
    required this.reviewers,
    required this.startedByRunId,
    this.concurrency,
  });
  final String spaceId;
  final String workspaceId;
  final List<Map<String, dynamic>> reviewers;
  final String? startedByRunId;
  final int? concurrency;
}

void main() {
  group('DispatchReviewersTool', () {
    late _FakeDispatchReviewersPort service;
    late DispatchReviewersTool tool;

    setUp(() {
      service = _FakeDispatchReviewersPort();
      tool = DispatchReviewersTool(service: service);
    });

    group('metadata', () {
      test('has correct name', () {
        expect(tool.name, 'dispatch_reviewers');
      });

      test('has non-empty description', () {
        expect(tool.description, isNotEmpty);
      });

      test('inputSchema declares required fields', () {
        final schema = tool.inputSchema;
        expect(schema['type'], 'object');
        expect(
          schema['required'],
          containsAll(['space_id', 'workspace_id', 'reviewers']),
        );
      });

      test('inputSchema properties have correct types', () {
        final props = tool.inputSchema['properties'] as Map<String, dynamic>;
        expect((props['space_id'] as Map<String, dynamic>)['type'], 'string');
        expect(
          (props['workspace_id'] as Map<String, dynamic>)['type'],
          'string',
        );
        expect((props['reviewers'] as Map<String, dynamic>)['type'], 'array');
        expect(
          (props['concurrency'] as Map<String, dynamic>)['type'],
          'integer',
        );
      });

      test('requiresApproval is false (dispatch is idempotent/read-only)', () {
        expect(tool.requiresApproval, isFalse);
      });
    });

    group('argument validation', () {
      test('rejects missing space_id', () async {
        final result = await tool.call({
          'workspace_id': 'ws-1',
          'reviewers': [
            {'role': 'security'},
          ],
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('space_id'));
        expect(service.calls, isEmpty);
      });

      test('rejects null space_id', () async {
        final result = await tool.call({
          'space_id': null,
          'workspace_id': 'ws-1',
          'reviewers': [
            {'role': 'security'},
          ],
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('space_id'));
      });

      test('rejects non-string space_id', () async {
        final result = await tool.call({
          'space_id': 42,
          'workspace_id': 'ws-1',
          'reviewers': [
            {'role': 'security'},
          ],
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('space_id'));
      });

      test('rejects missing workspace_id', () async {
        final result = await tool.call({
          'space_id': 'ch-1',
          'reviewers': [
            {'role': 'security'},
          ],
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('workspace_id'));
      });

      test('rejects null workspace_id', () async {
        final result = await tool.call({
          'space_id': 'ch-1',
          'workspace_id': null,
          'reviewers': [
            {'role': 'security'},
          ],
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('workspace_id'));
      });

      test('rejects non-string workspace_id', () async {
        final result = await tool.call({
          'space_id': 'ch-1',
          'workspace_id': <Object?>[],
          'reviewers': [
            {'role': 'security'},
          ],
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('workspace_id'));
      });

      test('rejects missing reviewers', () async {
        final result = await tool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('reviewers'));
      });

      test('rejects null reviewers', () async {
        final result = await tool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
          'reviewers': null,
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('reviewers'));
      });

      test('rejects non-list reviewers', () async {
        final result = await tool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
          'reviewers': 'not-a-list',
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('reviewers'));
      });

      test('rejects non-integer concurrency', () async {
        final result = await tool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
          'reviewers': [
            {'role': 'security'},
          ],
          'concurrency': 'fast',
        });
        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('concurrency'));
      });

      test('accepts integer concurrency', () async {
        service.stubResult({
          'dispatched': <Object?>[],
          'unmatched': <Object?>[],
        });
        final result = await tool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
          'reviewers': [
            {'role': 'security'},
          ],
          'concurrency': 4,
        });
        expect(result.isError, isFalse);
        expect(service.calls.single.concurrency, 4);
      });
    });

    group('success', () {
      test('forwards arguments to service with all fields', () async {
        service.stubResult({
          'dispatched': <Object?>[],
          'unmatched': <Object?>[],
        });
        final reviewers = [
          {'role': 'security', 'scope': 'lib/auth/**'},
          {'role': 'frontend', 'prompt_override': 'Check for a11y'},
        ];
        await tool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
          'reviewers': reviewers,
          'concurrency': 3,
        });

        expect(service.calls, hasLength(1));
        final call = service.calls.first;
        expect(call.spaceId, 'ch-1');
        expect(call.workspaceId, 'ws-1');
        expect(call.concurrency, 3);
        expect(call.reviewers, hasLength(2));
        expect(call.reviewers[0]['role'], 'security');
        expect(call.reviewers[0]['scope'], 'lib/auth/**');
        expect(call.reviewers[1]['role'], 'frontend');
        expect(call.reviewers[1]['prompt_override'], 'Check for a11y');
      });

      test('filters out non-Map entries from reviewers list', () async {
        service.stubResult({
          'dispatched': <Object?>[],
          'unmatched': <Object?>[],
        });
        await tool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
          'reviewers': [
            {'role': 'security'},
            'not-a-map',
            42,
            null,
            {'role': 'backend'},
          ],
        });

        final call = service.calls.first;
        expect(call.reviewers, hasLength(2));
        expect(call.reviewers[0]['role'], 'security');
        expect(call.reviewers[1]['role'], 'backend');
      });

      test('omits concurrency when not provided', () async {
        service.stubResult({
          'dispatched': <Object?>[],
          'unmatched': <Object?>[],
        });
        await tool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
          'reviewers': [
            {'role': 'security'},
          ],
        });

        expect(service.calls.first.concurrency, isNull);
      });

      test('returns dispatched and unmatched lists', () async {
        service.stubResult({
          'dispatched': [
            {'role': 'security', 'conversation_id': 'conv-security'},
          ],
          'unmatched': [
            {'role': 'rust-expert'},
          ],
        });
        final result = await tool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
          'reviewers': [
            {'role': 'security'},
            {'role': 'rust-expert'},
          ],
        });

        expect(result.isError, isFalse);
        final data =
            jsonDecode(result.content.first.text) as Map<String, dynamic>;
        expect(data['dispatched'] as List, hasLength(1));
        expect(
          (data['dispatched'] as List)[0],
          containsPair('role', 'security'),
        );
        expect(data['unmatched'] as List, hasLength(1));
        expect(
          (data['unmatched'] as List)[0],
          containsPair('role', 'rust-expert'),
        );
      });

      test('next_step is reviewers_ready when nothing unmatched', () async {
        service.stubResult({
          'dispatched': [
            {'role': 'security', 'conversation_id': 'conv-security'},
          ],
          'unmatched': <Map<String, dynamic>>[],
        });
        final result = await tool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
          'reviewers': [
            {'role': 'security'},
          ],
        });

        final data =
            jsonDecode(result.content.first.text) as Map<String, dynamic>;
        expect(data['next_step'], 'reviewers_ready');
      });

      test('next_step reports unmatched roles', () async {
        service.stubResult({
          'dispatched': <Object?>[],
          'unmatched': [
            {'role': 'rust-expert'},
          ],
        });
        final result = await tool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
          'reviewers': [
            {'role': 'rust-expert'},
          ],
        });

        final data =
            jsonDecode(result.content.first.text) as Map<String, dynamic>;
        expect(
          data['next_step'],
          'report each unmatched role so the user can decide how to cover it',
        );
      });
    });

    group('the starting run', () {
      final args = {
        'space_id': 'ch-1',
        'workspace_id': 'ws-1',
        'reviewers': [
          {'role': 'security'},
        ],
      };

      test("an attested run's call passes that run to the reviewers", () async {
        await tool.callScoped(
          args,
          const McpCallContext(
            scope: McpCallScope(
              workspaceId: 'ws-1',
              attested: true,
              runId: 'dispatch-7',
              runLogId: 'run-7',
            ),
          ),
        );
        expect(service.calls.single.startedByRunId, 'run-7');
      });

      test('a caller that proved no run passes none', () async {
        // Headers the caller wrote prove no run.
        await tool.callScoped(
          args,
          const McpCallContext(
            scope: McpCallScope(workspaceId: 'ws-1', runLogId: 'run-8'),
          ),
        );
        await tool.call(args);
        expect(service.calls.map((c) => c.startedByRunId), [null, null]);
      });
    });

    group('error propagation', () {
      test('wraps service exception into CallResult.error', () async {
        // Replace the fake with a throwing one.
        final throwingService = _ThrowingDispatchReviewersPort();
        final throwingTool = DispatchReviewersTool(service: throwingService);
        final result = await throwingTool.call({
          'space_id': 'ch-1',
          'workspace_id': 'ws-1',
          'reviewers': [
            {'role': 'security'},
          ],
        });

        expect(result.isError, isTrue);
        expect(result.content.first.text, contains('BOOM'));
      });
    });
  });
}

class _ThrowingDispatchReviewersPort implements DispatchReviewersPort {
  @override
  Future<Map<String, dynamic>> dispatch({
    required String spaceId,
    required String workspaceId,
    required List<Map<String, dynamic>> reviewers,
    required String? startedByRunId,
    int? concurrency,
    String? cohortBrief,
  }) async {
    throw Exception('BOOM');
  }
}
