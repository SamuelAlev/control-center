import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

bool _hasPython() {
  try {
    return Process.runSync('python3', ['--version']).exitCode == 0;
  } on ProcessException {
    return false;
  }
}

/// The GitHub Release body is the version's blog post, not a second text:
/// `scripts/release/gen_release_notes.py` turns the post into the notes
/// `make_release.sh` publishes. Runs the generator on the committed posts.
void main() {
  final root = Directory.current.path;
  const script = 'scripts/release/gen_release_notes.py';
  const ref = '0123456789abcdef0123456789abcdef01234567';

  final skip = _hasPython() ? null : 'python3 is not available';

  ProcessResult generate(String version, [List<String> extra = const []]) =>
      Process.runSync('python3', [
        script,
        version,
        '--ref',
        ref,
        ...extra,
      ], workingDirectory: root);

  test('the notes open with the logo and carry the post', () {
    final result = generate('0.0.16');
    expect(result.exitCode, 0, reason: '${result.stderr}');
    final notes = result.stdout as String;

    final logo = RegExp(
      'raw\\.githubusercontent\\.com/SamuelAlev/control-center/$ref/([^"]+)"',
    ).firstMatch(notes);
    expect(logo, isNotNull, reason: 'no logo pinned to the released commit');
    expect(
      File('$root/${logo!.group(1)}').existsSync(),
      isTrue,
      reason: 'the header points at a file the repository does not have',
    );
    expect(notes.indexOf('<img'), lessThan(notes.indexOf('## New')));

    expect(notes, contains('a mode for each conversation'));
    expect(notes, contains('https://usectrl.dev/blog/v0-0-16/'));
    for (final heading in ['New', 'Improved', 'Fixed', 'Platform notes']) {
      expect(notes, contains('\n## $heading\n'));
    }
    expect(notes, contains('- **Documents.** A new **Documents** entry'));
    // Frontmatter stays in the post.
    expect(notes, isNot(contains('title:')));
    expect(notes, isNot(contains('\n---\n')));
  }, skip: skip);

  test('site-only MDX and GitHub autolinks do not reach the notes', () {
    // v0.0.1 embeds a component, v0.0.12 says "@mention" and v0.0.14 names
    // "#12–#15": on GitHub those would be a stray tag, a ping and two links
    // to unrelated issues.
    final first = generate('0.0.1').stdout as String;
    expect(first, isNot(contains('PipelineViz')));
    expect(first, contains('\n## New\n'));

    expect(generate('0.0.12').stdout as String, isNot(contains(' @mention')));
    final ranges = generate('0.0.14').stdout as String;
    expect(ranges, isNot(contains('#12')));
    // Code keeps its characters.
    expect(first, contains('`computer_use`'));
  }, skip: skip);

  test('the install text is folded under the notes', () {
    final dir = Directory.systemTemp.createTempSync('release_notes_test');
    addTearDown(() => dir.deleteSync(recursive: true));
    final install = File('${dir.path}/install.md')
      ..writeAsStringSync('### Desktop downloads\n- **macOS**\n');
    final result = generate('0.0.16', ['--install', install.path]);
    expect(result.exitCode, 0, reason: '${result.stderr}');
    final notes = result.stdout as String;
    expect(
      notes.indexOf('<details>'),
      greaterThan(notes.indexOf('## Platform notes')),
    );
    expect(notes, contains('</summary>\n\n### Desktop downloads'));
    expect(notes.trimRight(), endsWith('</details>'));
  }, skip: skip);

  test('a version without a post is refused', () {
    final result = generate('9.9.9');
    expect(result.exitCode, isNot(0));
    expect(result.stderr, contains('docs/src/content/blog/v9-9-9.mdx'));
    expect(result.stdout, isEmpty);
  }, skip: skip);

  test('make_release.sh publishes the generated notes', () {
    final source = File(
      '$root/scripts/release/make_release.sh',
    ).readAsStringSync();
    expect(source, contains('scripts/release/gen_release_notes.py'));
    expect(source, contains('--notes-file notes.md'));
    expect(
      source,
      isNot(contains('--generate-notes')),
      reason: 'the notes are the blog post, not a commit list',
    );
  });
}
