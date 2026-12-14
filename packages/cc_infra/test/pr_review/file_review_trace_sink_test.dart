import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/features/pr_review/domain/evals/review_eval.dart';
import 'package:cc_infra/src/pr_review/file_review_trace_sink.dart';
import 'package:test/test.dart';

void main() {
  late Directory root;

  setUp(() => root = Directory.systemTemp.createTempSync('cc_trace_'));
  tearDown(() => root.deleteSync(recursive: true));

  ReviewTrace trace(String head) => ReviewTrace(
    repo: 'acme/api-server',
    prNumber: 7,
    headSha: head,
    findings: const [],
    openedFiles: const ['lib/a.dart'],
    unreadFiles: const [],
  );

  List<File> files() => root
      .listSync(recursive: true, followLinks: false)
      .whereType<File>()
      .toList();

  test('writes a readable trace under hashed directory names', () async {
    final sink = FileReviewTraceSink(root: root.path);
    await sink.record(
      workspaceId: 'ws-1',
      prExternalId: '../../acme/api-server#7',
      trace: trace('abcdef0123456789'),
    );
    final file = files().single;
    // Ids become directory names, so neither may steer the path.
    expect(file.path, startsWith(root.path));
    expect(file.path, isNot(contains('acme')));
    expect(file.path, endsWith('-abcdef0.json'));
    final read = ReviewTrace.fromJson(
      jsonDecode(file.readAsStringSync()) as Map<String, dynamic>,
    );
    expect(read.repo, 'acme/api-server');
    expect(read.openedFiles, ['lib/a.dart']);
  });

  test('a head that is not a commit id does not reach the file name', () async {
    final sink = FileReviewTraceSink(root: root.path);
    await sink.record(
      workspaceId: 'ws-1',
      prExternalId: 'PR_7',
      trace: trace('../../evil'),
    );
    expect(files().single.path, endsWith('-nohead.json'));
  });

  test('keeps only the newest traces of a pull request', () async {
    final sink = FileReviewTraceSink(root: root.path, maxPerPullRequest: 2);
    for (var i = 0; i < 4; i++) {
      await sink.record(
        workspaceId: 'ws-1',
        prExternalId: 'PR_7',
        trace: trace('abcdef$i'),
      );
      await Future<void>.delayed(const Duration(milliseconds: 15));
    }
    expect(files(), hasLength(2));
  });

  test('keeps only the newest pull requests of a workspace', () async {
    final sink = FileReviewTraceSink(root: root.path, maxPullRequests: 2);
    for (var i = 0; i < 4; i++) {
      await sink.record(
        workspaceId: 'ws-1',
        prExternalId: 'PR_$i',
        trace: trace('abcdef0'),
      );
      await Future<void>.delayed(const Duration(milliseconds: 15));
    }
    expect(files(), hasLength(2));
  });

  test('workspaces do not share a directory', () async {
    final sink = FileReviewTraceSink(root: root.path);
    await sink.record(
      workspaceId: 'ws-1',
      prExternalId: 'PR_7',
      trace: trace('abcdef0'),
    );
    await sink.record(
      workspaceId: 'ws-2',
      prExternalId: 'PR_7',
      trace: trace('abcdef0'),
    );
    expect(root.listSync().whereType<Directory>(), hasLength(2));
  });
}
