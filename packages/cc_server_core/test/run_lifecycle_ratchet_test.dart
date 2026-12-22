import 'dart:io';

import 'package:test/test.dart';

/// CI ratchet for how the server starts runs and reacts to their end
/// (CLAUDE.md, "Boundaries"):
///
/// 1. Every run the server starts without a person typing is an `agent_wakes`
///    row: a listener inserts a wake, it never calls `dispatchAgentRun`. Only
///    the files below name `dispatchAgentRun`.
/// 2. A run's end is observed through `AgentRunSettled`, never by
///    subscribing to `AgentRunCompleted` and reading the status. Only the
///    subscribers below exist.
///
/// Scans the server-side libraries (`packages/*/lib`, `apps/*/lib`,
/// `apps/*/bin`), comments and string literals excluded. Both allowlists
/// are shrink-only: an entry that no longer matches fails.
void main() {
  final root = _repoRoot();
  final sources = _sources(root);

  test('the scan covers the server packages', () {
    expect(sources, isNotEmpty);
    expect(
      sources.keys,
      contains('packages/cc_infra/lib/src/messaging/messaging_service.dart'),
    );
  });

  _ratchet(
    sources: () => sources,
    what: 'dispatchAgentRun',
    detector: _dispatch,
    allowlist: _dispatchAllowlist,
    advice:
        'Start a run the server begins on its own by inserting a wake '
        '(WakeQueueService.enqueue, with a dedup key), not by calling '
        'dispatchAgentRun.',
  );

  _ratchet(
    sources: () => sources,
    what: 'AgentRunCompleted subscription',
    detector: _completedSubscription,
    allowlist: _completedSubscriberAllowlist,
    advice:
        "React to a run's end through AgentRunSettled (published once, after "
        'the terminal write, with a RunEndReason).',
  );

  test('the detectors', () {
    expect(_dispatch.hasMatch('service.dispatchAgentRun('), isTrue);
    expect(_dispatch.hasMatch('x.compactThrough(s.dispatchAgentRun);'), isTrue);
    expect(_dispatch.hasMatch('dispatchAgentRunLater('), isFalse);
    expect(
      _completedSubscription.hasMatch('bus.on<AgentRunCompleted>()'),
      isTrue,
    );
    expect(
      _completedSubscription.hasMatch('s.whereType<AgentRunCompleted>()'),
      isTrue,
    );
    expect(_completedSubscription.hasMatch('on<AgentRunSettled>()'), isFalse);
  });

  group('the AgentRunCompleted detector', () {
    bool flags(String source) =>
        _completedSubscription.hasMatch(_codeOnly(source));

    test('flags a type test or pattern on a general event stream', () {
      for (final source in const [
        'if (event is AgentRunCompleted) {',
        'if (event is! AgentRunCompleted) return;',
        'case AgentRunCompleted():',
        'case AgentRunCompleted(:final runId):',
        'case final AgentRunCompleted e:',
        'if (event case AgentRunCompleted(runId: final id)) {}',
        'AgentRunCompleted(:final runId) => runId,',
        'AgentRunCompleted() when ready => 1,',
        'final AgentRunCompleted e => e.runId,',
        'bus.on<AgentRunCompleted>()',
      ]) {
        expect(flags(source), isTrue, reason: source);
      }
    });

    test('ignores comments, strings and the publisher', () {
      for (final source in const [
        '// if (event is AgentRunCompleted) {',
        '/// case AgentRunCompleted():',
        'x(); // event is AgentRunCompleted',
        '/* case AgentRunCompleted(): /* nested */ */',
        "log('event is AgentRunCompleted');",
        'log("case AgentRunCompleted():");',
        "log(r'is AgentRunCompleted');",
        "log('''\ncase AgentRunCompleted():\n''');",
        r"log('${id} is AgentRunCompleted');",
        r"log('${'x'} is AgentRunCompleted');",
        "log('it\\'s on<AgentRunCompleted>');",
        'bus.publish(AgentRunCompleted(runId: id));',
        'if (event is AgentRunCompletedLater) {',
        'case AgentRunSettled():',
      ]) {
        expect(flags(source), isFalse, reason: source);
      }
    });

    test('scans the code after a string or comment', () {
      expect(flags("log('x'); if (e is AgentRunCompleted) {}"), isTrue);
      expect(flags('/* x */ case AgentRunCompleted():'), isTrue);
      expect(flags(r"log('${a}'); if (e is AgentRunCompleted) {}"), isTrue);
    });
  });
}

void _ratchet({
  required Map<String, String> Function() sources,
  required String what,
  required RegExp detector,
  required Map<String, String> allowlist,
  required String advice,
}) {
  group(what, () {
    test('appears only in the allowlisted files', () {
      final offenders = [
        for (final MapEntry(key: path, value: text) in sources().entries)
          if (!allowlist.containsKey(path) && detector.hasMatch(text)) path,
      ];
      expect(offenders, isEmpty, reason: '$advice\n${offenders.join('\n')}');
    });

    test('every allowlist entry still matches (shrink-only)', () {
      final stale = [
        for (final path in allowlist.keys)
          if (!detector.hasMatch(sources()[path] ?? '')) path,
      ];
      expect(
        stale,
        isEmpty,
        reason:
            'These allowlisted files no longer match; remove them from the '
            'allowlist:\n${stale.join('\n')}',
      );
    });
  });
}

final RegExp _dispatch = RegExp(r'\bdispatchAgentRun\b');

/// A subscription by type argument, a type test, a `case` pattern, or a
/// switch-expression arm (object or variable pattern) on `AgentRunCompleted`.
final RegExp _completedSubscription = RegExp(
  r'\b(?:on|whereType)\s*<\s*AgentRunCompleted\s*>'
  r'|\bis!?\s+AgentRunCompleted\b'
  r'|\bcase\s+(?:(?:final|var)\s+)?AgentRunCompleted\b'
  r'|\bAgentRunCompleted\s*\([^()]*\)\s*(?:=>|when\b)'
  r'|\bAgentRunCompleted\s+\w+\s*(?:=>|when\b)',
);

const Map<String, String> _dispatchAllowlist = {
  'packages/cc_infra/lib/src/messaging/messaging_service.dart':
      'The definition, and the conversation-send path a person starts.',
  'packages/cc_infra/lib/src/messaging/messaging_retry.dart':
      "A person's retry of a failed turn (a part of messaging_service.dart).",
  'packages/cc_infra/lib/src/messaging/messaging_plan_refinement.dart':
      "A person's feedback on a plan, run in the plan's conversation (a part "
      'of messaging_service.dart).',
  'packages/cc_server_core/lib/src/runtime/server_wake_queue_wiring.dart':
      'The wake drain: the one place a queued wake becomes a run.',
  'packages/cc_server_core/lib/src/cc_server_runtime.dart':
      'Hands the dispatcher to the Claude session compactor '
      '(claudeSessions.compactThrough).',
};

const Map<String, String> _completedSubscriberAllowlist = {};

Directory _repoRoot() {
  var dir = Directory.current.absolute;
  while (true) {
    if (File('${dir.path}/packages/cc_server_core/pubspec.yaml').existsSync()) {
      return dir;
    }
    final parent = dir.parent;
    if (parent.path == dir.path) {
      throw StateError('repo root not found from ${Directory.current.path}');
    }
    dir = parent;
  }
}

/// Repo-relative path → source with whole-line comments removed.
Map<String, String> _sources(Directory root) {
  final roots = <String>[];
  for (final parent in const ['apps', 'packages']) {
    final dir = Directory('${root.path}/$parent');
    for (final child in dir.listSync().whereType<Directory>()) {
      final name = child.uri.pathSegments.lastWhere((s) => s.isNotEmpty);
      roots.add('$parent/$name/lib');
      if (parent == 'apps') {
        roots.add('$parent/$name/bin');
      }
    }
  }
  final out = <String, String>{};
  for (final rel in roots) {
    final dir = Directory('${root.path}/$rel');
    if (!dir.existsSync()) {
      continue;
    }
    for (final entity in dir.listSync(recursive: true, followLinks: false)) {
      if (entity is! File || !entity.path.endsWith('.dart')) {
        continue;
      }
      final path = entity.path
          .substring(root.path.length + 1)
          .replaceAll(r'\', '/');
      if (path.endsWith('.g.dart') || path.endsWith('.freezed.dart')) {
        continue;
      }
      out[path] = _codeOnly(entity.readAsStringSync());
    }
  }
  return out;
}

/// [source] with every comment and string literal replaced by a space, so a
/// mention in documentation or text is not code. Interpolations stay code.
String _codeOnly(String source) {
  final out = StringBuffer();
  var i = 0;

  void skipComment() {
    if (source.startsWith('//', i)) {
      while (i < source.length && source[i] != '\n') {
        i++;
      }
      return;
    }
    var depth = 0;
    while (i < source.length) {
      if (source.startsWith('/*', i)) {
        depth++;
        i += 2;
      } else if (source.startsWith('*/', i)) {
        depth--;
        i += 2;
        if (depth == 0) {
          return;
        }
      } else {
        i++;
      }
    }
  }

  late final void Function({required bool interpolation}) code;

  void string() {
    final raw = source[i] == 'r';
    if (raw) {
      i++;
    }
    final quote = source[i];
    final end = source.startsWith(quote * 3, i) ? quote * 3 : quote;
    i += end.length;
    while (i < source.length && !source.startsWith(end, i)) {
      if (!raw && source[i] == r'\') {
        i += 2;
      } else if (!raw && source.startsWith(r'${', i)) {
        i += 2;
        code(interpolation: true);
      } else {
        i++;
      }
    }
    i += end.length;
  }

  code = ({required bool interpolation}) {
    var depth = 0;
    while (i < source.length) {
      final c = source[i];
      if (source.startsWith('//', i) || source.startsWith('/*', i)) {
        skipComment();
        out.write(' ');
      } else if (c == "'" ||
          c == '"' ||
          (c == 'r' &&
              i + 1 < source.length &&
              (source[i + 1] == "'" || source[i + 1] == '"') &&
              (i == 0 || !_identifierChar.hasMatch(source[i - 1])))) {
        string();
        out.write(' ');
      } else if (interpolation && c == '}' && depth == 0) {
        i++;
        return;
      } else {
        if (c == '{') {
          depth++;
        } else if (c == '}') {
          depth--;
        }
        out.write(c);
        i++;
      }
    }
  };

  code(interpolation: false);
  return out.toString();
}

final RegExp _identifierChar = RegExp(r'[A-Za-z0-9_$]');
