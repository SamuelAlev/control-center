import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/features/pr_review/domain/evals/review_eval.dart';
import 'package:cc_infra/src/evaluation/evaluation_cli.dart';
import 'package:test/test.dart';

void main() {
  late Directory tmp;

  setUp(() => tmp = Directory.systemTemp.createTempSync('cc_review_eval_'));
  tearDown(() => tmp.deleteSync(recursive: true));

  Future<({int code, String out, String err})> cli(List<String> args) async {
    final outFile = File('${tmp.path}/out.txt');
    final errFile = File('${tmp.path}/err.txt');
    final out = outFile.openWrite();
    final err = errFile.openWrite();
    final code = await runEvaluationCli(args, out: out, err: err);
    await out.close();
    await err.close();
    return (
      code: code,
      out: outFile.readAsStringSync(),
      err: errFile.readAsStringSync(),
    );
  }

  String write(String name, Object json) {
    final file = File('${tmp.path}/$name')
      ..createSync(recursive: true)
      ..writeAsStringSync(jsonEncode(json));
    return file.path;
  }

  ReviewTrace trace({
    ReviewTraceOutcome outcome = ReviewTraceOutcome.reported,
    List<String> unread = const [],
    bool withFinding = true,
  }) => ReviewTrace(
    repo: 'acme/api-server',
    prNumber: 7,
    headSha: 'abcdef0',
    findings: [
      if (withFinding)
        ReviewTraceFinding(
          id: 'f1',
          text: '**Await the write.**\nThe write is not awaited.',
          outcome: outcome,
          severity: 'major',
          confidence: 0.9,
          filePath: 'lib/a.dart',
          line: 12,
        ),
    ],
    openedFiles: const [],
    unreadFiles: unread,
  );

  Map<String, dynamic> evalCase({String split = 'tune'}) => {
    'id': 'case-1',
    'repo': 'acme/api-server',
    'pr_number': 7,
    'split': split,
    'expectations': [
      {
        'id': 'e1',
        'label': 'must',
        'file': 'lib/a.dart',
        'line_start': 12,
        'description': 'The write is not awaited before the commit.',
      },
    ],
  };

  test('scores a trace that found the problem', () async {
    final r = await cli([
      'review-score',
      '--case',
      write('case.json', evalCase()),
      '--trace',
      write('trace.json', trace().toJson()),
    ]);
    expect(r.code, 0);
    expect(r.out, contains('case-1 [tune]: must 1/1'));
    expect(r.out, contains('total: must 1/1 (100%)'));
  });

  test('reports where a missed problem was lost, and exits 1', () async {
    final r = await cli([
      'review-score',
      '--case',
      write('case.json', evalCase()),
      '--trace',
      write(
        'trace.json',
        trace(outcome: ReviewTraceOutcome.dismissedByVerifier).toJson(),
      ),
    ]);
    expect(r.code, 1);
    expect(r.out, contains('missed e1 (lib/a.dart:12): dismissedByVerifier'));
    expect(r.out, contains('misses by stage: dismissedByVerifier 1'));
  });

  test('finds each case\'s trace in a directory, and can emit JSON', () async {
    write('cases/case.json', evalCase());
    write(
      'traces/ws/pr/1-abcdef0.json',
      trace(withFinding: false, unread: ['lib/a.dart']).toJson(),
    );
    final r = await cli([
      'review-score',
      '--case',
      '${tmp.path}/cases',
      '--traces',
      '${tmp.path}/traces',
      '--json',
    ]);
    expect(r.code, 1);
    final json = jsonDecode(r.out) as Map<String, dynamic>;
    expect(json['must_total'], 1);
    expect(json['must_found'], 0);
    expect(json['misses_by_stage'], {'notRead': 1});
  });

  test('a case with no trace is reported, not skipped silently', () async {
    write('cases/case.json', {...evalCase(), 'pr_number': 99});
    write('traces/ws/pr/1-abcdef0.json', trace().toJson());
    final r = await cli([
      'review-score',
      '--case',
      '${tmp.path}/cases',
      '--traces',
      '${tmp.path}/traces',
    ]);
    expect(r.code, 1);
    expect(r.out, contains('case-1: no trace for its pull request'));
  });

  test('--split keeps the held-back cases apart', () async {
    write('cases/a.json', evalCase());
    write('cases/b.json', {...evalCase(split: 'check'), 'id': 'case-2'});
    final r = await cli([
      'review-score',
      '--case',
      '${tmp.path}/cases',
      '--trace',
      write('trace.json', trace().toJson()),
      '--split',
      'check',
    ]);
    expect(r.out, contains('case-2 [check]'));
    expect(r.out, isNot(contains('case-1')));
  });

  test('review-case writes a case to label from a trace', () async {
    final outPath = '${tmp.path}/made.json';
    final r = await cli([
      'review-case',
      '--trace',
      write('trace.json', trace().toJson()),
      '--id',
      'case-9',
      '--out',
      outPath,
    ]);
    expect(r.code, 0);
    final made = ReviewEvalCase.fromJson(
      jsonDecode(File(outPath).readAsStringSync()) as Map<String, dynamic>,
    );
    expect(made.id, 'case-9');
    expect(made.prNumber, 7);
    expect(made.expectations.single.description, 'Await the write.');
    expect(made.expectations.single.label, ReviewEvalLabel.valid);
  });

  test('missing arguments print usage and exit 2', () async {
    final r = await cli(['review-score', '--case', 'x.json']);
    expect(r.code, 2);
    expect(r.err, contains('cc_eval review-score'));
  });
}
