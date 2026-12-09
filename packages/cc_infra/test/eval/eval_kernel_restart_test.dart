// The fake interpreters are `/bin/sh` scripts, which Windows cannot exec.
@TestOn('!windows')
library;

import 'dart:io';

import 'package:cc_infra/src/eval/eval_kernel.dart';
import 'package:test/test.dart';

/// Launches a scripted `/bin/sh` per start, in order, instead of a real
/// interpreter: each script speaks the kernel's NDJSON on its own stdio.
class _ScriptedLauncher implements KernelLauncher {
  _ScriptedLauncher(this.scripts);

  final List<String> scripts;
  int starts = 0;

  @override
  Future<void> writeFile(String relativePath, String contents) async {}

  @override
  Future<Process> start(KernelLanguage language, String runnerPath) =>
      Process.start('/bin/sh', ['-c', scripts[starts++]]);
}

/// Announces itself, then answers every request with [output] and `done`.
String _answering(String output) =>
    "echo '{\"type\":\"ready\",\"version\":\"fake\"}'\n"
    'while read -r line; do\n'
    "  echo '$output'\n"
    "  echo '{\"type\":\"done\"}'\n"
    'done\n';

String _textOf(KernelRunOutcome outcome) =>
    outcome.outputs.whereType<KernelText>().map((o) => o.text).join();

void main() {
  test('an interpreter that died before it was ready does not poison the '
      'next start', () async {
    final launcher = _ScriptedLauncher([
      'exit 3',
      _answering('{"type":"stdout","text":"second"}'),
    ]);
    final kernel = EvalKernel(
      language: KernelLanguage.python,
      launcher: launcher,
    );
    addTearDown(kernel.dispose);

    await expectLater(kernel.run('x = 1'), throwsStateError);

    final outcome = await kernel.run('print("second")');
    expect(launcher.starts, 2);
    expect(outcome.isError, isFalse);
    expect(_textOf(outcome), 'second');
  });

  test('a reset reports the version of the interpreter it started', () async {
    final kernel = EvalKernel(
      language: KernelLanguage.python,
      launcher: _ScriptedLauncher([
        _answering('{"type":"stdout","text":"first"}'),
        _answering(
          '{"type":"stdout","text":"second"}',
        ).replaceFirst('"fake"', '"fake-2"'),
      ]),
    );
    addTearDown(kernel.dispose);

    expect(_textOf(await kernel.run('a')), 'first');
    expect(await kernel.version, 'fake');
    await kernel.dispose();
    expect(_textOf(await kernel.run('b')), 'second');
    expect(await kernel.version, 'fake-2');
  });

  test('a line that parses as JSON but is no frame is still output', () async {
    final kernel = EvalKernel(
      language: KernelLanguage.python,
      launcher: _ScriptedLauncher([_answering('42')]),
    );
    addTearDown(kernel.dispose);

    final outcome = await kernel.run('import os; os.write(1, b"42\\n")');
    expect(_textOf(outcome), '42');
  });
}
