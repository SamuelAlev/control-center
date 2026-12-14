import 'dart:convert';
import 'dart:io';

import 'package:cc_domain/features/pr_review/domain/evals/review_eval.dart';
import 'package:path/path.dart' as p;

/// The `cc_eval` commands that measure pull request reviews.
///
///   * `review-case`  — turn a review trace into a case file to label;
///   * `review-score` — score recorded review traces against labelled cases.
///
/// Neither calls a model. A trace is what the server records when a review
/// is finalized (`<data dir>/review-traces`); a case is what a person knows
/// about the change. Cases made from real pull requests hold their code and
/// belong outside the repository.
const Set<String> reviewEvalCommands = {'review-case', 'review-score'};

/// Usage text for the review commands.
const String reviewEvalUsage = '''
cc_eval review-case --trace <file> --id <case id> [--out <file>]
    Write a case to label from one review trace. Every finding becomes an
    expectation marked "valid"; set each to must, valid or invalid and add
    what the review missed.

cc_eval review-score --case <file|dir> (--trace <file> | --traces <dir>)
                     [--split tune|check] [--json]
    Score traces against cases. With --traces, each case is scored against
    the newest trace of its pull request (same repo and pr_number, and
    head_sha when the case names one). Exit code 1 when a "must" problem
    was missed or a case has no trace.
''';

/// Runs a review eval [command] with its [args] (the command excluded).
Future<int> runReviewEvalCli(
  String command,
  List<String> args, {
  required IOSink out,
  required IOSink err,
}) async {
  final options = _parse(args);
  try {
    return switch (command) {
      'review-case' => await _makeCase(options, out, err),
      _ => await _score(options, out, err),
    };
  } on FormatException catch (e) {
    err.writeln('cc_eval: ${e.message}');
    return 2;
  } on FileSystemException catch (e) {
    err.writeln('cc_eval: ${e.message}: ${e.path}');
    return 2;
  }
}

({Map<String, String> values, Set<String> flags}) _parse(List<String> args) {
  final values = <String, String>{};
  final flags = <String>{};
  for (var i = 0; i < args.length; i++) {
    final token = args[i];
    if (!token.startsWith('--')) {
      continue;
    }
    final next = i + 1 < args.length ? args[i + 1] : null;
    if (next != null && !next.startsWith('--')) {
      values[token.substring(2)] = next;
      i++;
    } else {
      flags.add(token.substring(2));
    }
  }
  return (values: values, flags: flags);
}

Future<Map<String, dynamic>> _readJson(String path) async {
  final decoded = jsonDecode(await File(path).readAsString());
  if (decoded is! Map<String, dynamic>) {
    throw FormatException('$path is not a JSON object');
  }
  return decoded;
}

Future<int> _makeCase(
  ({Map<String, String> values, Set<String> flags}) options,
  IOSink out,
  IOSink err,
) async {
  final tracePath = options.values['trace'];
  final id = options.values['id'];
  if (tracePath == null || id == null) {
    err.writeln(reviewEvalUsage);
    return 2;
  }
  final trace = ReviewTrace.fromJson(await _readJson(tracePath));
  final text = const JsonEncoder.withIndent(
    '  ',
  ).convert(reviewCaseFromTrace(trace, id: id).toJson());
  final outPath = options.values['out'];
  if (outPath == null) {
    out.writeln(text);
  } else {
    await File(outPath).writeAsString('$text\n');
    out.writeln('wrote $outPath');
  }
  return 0;
}

Future<int> _score(
  ({Map<String, String> values, Set<String> flags}) options,
  IOSink out,
  IOSink err,
) async {
  final casePath = options.values['case'];
  final tracePath = options.values['trace'];
  final tracesDir = options.values['traces'];
  if (casePath == null || (tracePath == null) == (tracesDir == null)) {
    err.writeln(reviewEvalUsage);
    return 2;
  }
  final split = options.values['split'];
  final cases = <ReviewEvalCase>[];
  if (FileSystemEntity.isDirectorySync(casePath)) {
    final files =
        Directory(casePath)
            .listSync(followLinks: false)
            .whereType<File>()
            .where((f) => f.path.endsWith('.json'))
            .toList()
          ..sort((a, b) => a.path.compareTo(b.path));
    for (final f in files) {
      cases.add(ReviewEvalCase.fromJson(await _readJson(f.path)));
    }
  } else {
    cases.add(ReviewEvalCase.fromJson(await _readJson(casePath)));
  }
  final selected = [
    for (final c in cases)
      if (split == null || c.split.name == split) c,
  ];
  if (selected.isEmpty) {
    err.writeln('cc_eval: no case to score');
    return 2;
  }

  final traces = <({ReviewTrace trace, DateTime modified})>[];
  if (tracePath != null) {
    traces.add((
      trace: ReviewTrace.fromJson(await _readJson(tracePath)),
      modified: File(tracePath).statSync().modified,
    ));
  } else {
    for (final f in Directory(
      tracesDir!,
    ).listSync(recursive: true, followLinks: false).whereType<File>()) {
      if (p.extension(f.path) != '.json') {
        continue;
      }
      try {
        traces.add((
          trace: ReviewTrace.fromJson(await _readJson(f.path)),
          modified: f.statSync().modified,
        ));
      } on FormatException {
        continue;
      }
    }
    traces.sort((a, b) => b.modified.compareTo(a.modified));
  }

  final scores = <({ReviewEvalCase evalCase, ReviewEvalScore score})>[];
  final untraced = <String>[];
  for (final c in selected) {
    final trace = tracePath != null
        ? traces.first.trace
        : traces
              .where(
                (t) =>
                    t.trace.repo == c.repo &&
                    t.trace.prNumber == c.prNumber &&
                    (c.headSha == null || t.trace.headSha == c.headSha),
              )
              .firstOrNull
              ?.trace;
    if (trace == null) {
      untraced.add(c.id);
      continue;
    }
    scores.add((evalCase: c, score: scoreReview(evalCase: c, trace: trace)));
  }

  var mustTotal = 0;
  var mustFound = 0;
  var validFound = 0;
  var invalidReported = 0;
  var unlabeled = 0;
  final stages = <ReviewMissStage, int>{};
  for (final s in scores) {
    mustTotal += s.score.mustTotal;
    mustFound += s.score.mustFound;
    validFound += s.score.validFound;
    invalidReported += s.score.invalidReported;
    unlabeled += s.score.unlabeled.length;
    for (final m in s.score.misses) {
      final stage = m.missStage;
      if (stage != null) {
        stages[stage] = (stages[stage] ?? 0) + 1;
      }
    }
  }

  if (options.flags.contains('json')) {
    out.writeln(
      const JsonEncoder.withIndent('  ').convert({
        'cases': [for (final s in scores) s.score.toJson()],
        'untraced': untraced,
        'must_total': mustTotal,
        'must_found': mustFound,
        'valid_found': validFound,
        'invalid_reported': invalidReported,
        'unlabeled': unlabeled,
        'misses_by_stage': {
          for (final e in stages.entries) e.key.name: e.value,
        },
      }),
    );
  } else {
    for (final s in scores) {
      out.writeln(
        '${s.evalCase.id} [${s.evalCase.split.name}]: '
        'must ${s.score.mustFound}/${s.score.mustTotal}, '
        'valid ${s.score.validFound}, '
        'invalid reported ${s.score.invalidReported}, '
        'unlabeled ${s.score.unlabeled.length}',
      );
      for (final m in s.score.misses) {
        final where = m.expectation.filePath == null
            ? ''
            : ' (${m.expectation.filePath}'
                  '${m.expectation.lineStart == null ? '' : ':${m.expectation.lineStart}'})';
        out.writeln(
          '  missed ${m.expectation.id}$where: ${m.missStage?.name}'
          '${m.finding == null ? '' : ' (finding ${m.finding!.id})'}',
        );
      }
    }
    for (final id in untraced) {
      out.writeln('$id: no trace for its pull request');
    }
    out
      ..writeln()
      ..writeln(
        'total: must $mustFound/$mustTotal'
        '${mustTotal == 0 ? '' : ' (${(mustFound * 100 / mustTotal).round()}%)'}'
        ', valid $validFound, invalid reported $invalidReported, '
        'unlabeled $unlabeled',
      );
    if (stages.isNotEmpty) {
      out.writeln(
        'misses by stage: '
        '${stages.entries.map((e) => '${e.key.name} ${e.value}').join(', ')}',
      );
    }
  }
  return mustFound < mustTotal || untraced.isNotEmpty ? 1 : 0;
}
